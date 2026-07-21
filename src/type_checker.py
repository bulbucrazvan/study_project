from dataclasses import dataclass

from ast_1_python import *
from util.immutable_list import IList

from identifier import Id

# Error Type

@dataclass
class TypeError(Exception):
    msg: str

# Typing context

type TCtx = dict[Id, Type]

# Type Checking

def type_check(p: Program) -> None:
    match p:
        case Program(body):
            ctx: TCtx = dict()
            for d in body: 
                match d:
                    case DFun():
                        type_declare_def(ctx, d)
            for s in body:
                match s:
                    case SClass():
                        type_declare_class(ctx, s)
                    case DFun():
                        type_check_def(ctx, s)
                    case _:
                        type_check_stmt(ctx, s, None)

def type_declare_def(ctx: TCtx, d: Decl) -> None:
    match d:
        case DFun(funcvar, parameters, result_type, _):
            ftype = TCallable(IList([ty for (_, ty) in parameters]), result_type)
            if funcvar in ctx:
                raise TypeError(f"Function {funcvar} defined twice")
            ctx[funcvar] = ftype

def type_declare_class(ctx: TCtx, c: SClass) -> None:
    match c:
        case SClass(name, fields):
            if name in ctx:
                raise TypeError(f"Dataclass {name} defined twice")
            ctx[name] = TCallable(IList([t for _, t in fields]), TClass(name))
            ctx[Id(f"{name}@type")] = TClass(name, fields)

def type_check_def(ctx: TCtx, d: Decl) -> None:
    match d:
        case DFun(funcvar, parameters, result_type, body):
            type_well_formed(ctx, result_type)
            types_well_formed(ctx, IList([t for _, t in parameters]))
            is_generator = isinstance(result_type, TGenerator)

            gen_types = (result_type.in_ty, result_type.out_ty) if is_generator else None
            local_ctx = ctx.copy()
            local_ctx.update(parameters)
            local_ctx[Id('@ret')] = result_type.out_ty if is_generator else result_type
            if not type_check_stmts(local_ctx, body, gen_types):
                raise TypeError(f"Function {funcvar} does not return {result_type} on all paths")

def type_check_stmts(ctx: TCtx, ss: IList[Stmt], gen_types: tuple[Type, Type]) -> bool:
    for s in ss:
        if type_check_stmt(ctx, s, gen_types):
            return True
    return False

def type_check_stmt(ctx: TCtx, s: Stmt, gen_types: tuple[Type, Type]) -> bool:
    match s:
        case SExpr(e):
            _ = type_check_expr(ctx, e, gen_types)
            return False
        case SPrint(e):
            te = type_check_expr(ctx, e, gen_types)
            if not isinstance(te, (TInt, TList)):
                    raise TypeError(f"Calling print with expression of invalid type in: {s}")
            # check_type_equal(te, TInt(), e)
            s.ty = te
            return False
        case SAssign(LId(x), t, e):
            if t is None:
                te = type_check_expr(ctx, e, gen_types)
                if x in ctx:
                    check_type_equal(te, ctx[x], s)
                else:
                    ctx[x] = te
                return False
            else:
                type_well_formed(ctx, t)
                if x in ctx:
                    check_type_equal(t, ctx[x], s)
                else:
                    ctx[x] = t
                check_expr(ctx, e, t, gen_types)
                return False
        case SAssign(LSubscript(sub, offset), t, e):
            tsub = type_check_expr(ctx, sub, gen_types)
            toffset = type_check_expr(ctx, offset, gen_types)
            if not isinstance(toffset, TInt):
                raise TypeError(f"Attempted to index with a non-integer value in {e}; given offset: {offset} : {toffset}")
            match tsub:
                case TTuple(ts):
                    if not isinstance(offset, EConst):
                        raise TypeError(f"Attempted to index tuple with a non-constant integer in {e}")
                    if offset.value >= len(ts) or offset.value < 0:
                        raise TypeError("Attempted to index tuple out of range.")
                    te = type_check_expr(ctx, e, gen_types)
                    if t is None:
                        check_type_equal(te, ts[offset.value], s)
                    else:
                        check_type_equal(te, t, s)
                    return False
                case TList(t_els):
                    if isinstance(offset, EConst) and offset.value < 0:
                        raise TypeError("Attempted to index list out of range.")
                    te = type_check_expr(ctx, e, gen_types)
                    if t is None:
                        check_type_equal(te, t_els, s)
                    else:
                        check_type_equal(te, t, s)
                    return False
                case _:
                    raise TypeError("Attempted to index a non-tuple type.")
        case SIf(test, body, orelse):
            ttest = type_check_expr(ctx, test, gen_types)
            check_type_equal(ttest, TBool(), test)
            ctx_orelse = ctx.copy()
            rt_body = type_check_stmts(ctx, body, gen_types)
            rt_else = type_check_stmts(ctx_orelse, orelse, gen_types)
            check_ctx_equal(ctx, ctx_orelse, s)
            return rt_body and rt_else
        case SWhile(test, body):
            ttest = type_check_expr(ctx, test, gen_types)
            check_type_equal(ttest, TBool(), test)
            type_check_stmts(ctx, body, gen_types)
            return False
        case SReturn(e):
            if Id('@ret') not in ctx:
                raise TypeError(f"Unexpected return statement {s} on top-level of the program.")
            check_expr(ctx, e, ctx[Id('@ret')], gen_types)
            return True
        case SClass():
            # locally defined class are handled the same way as toplevel classes
            # no shadowing allowed (aligning with mypy and pylance)
            type_declare_class(ctx, s)
            return False

# infer type of an expression        
def type_check_expr(ctx: TCtx, e: Expr, gen_types: tuple[Type, Type]) -> Type:
    match e:
        case EConst(x):
            match x:
                case None:
                    return TNone()
                case bool(_):
                    return TBool()
                case int(_):
                    if x >= 2 ** 62 or x < -(2 ** 62):
                        raise TypeError(f"Integer constant {x} is too large for 63bit.")
                    else:
                        return TInt()
        case EVar(x):
            if x in ctx:
                return ctx[x]
            else:
                raise TypeError(f"Undefined variable {x}.")
        case EOp1(op, e):
            te = type_check_expr(ctx, e, gen_types)
            match op:
                case "-":
                    check_type_equal(te, TInt(), e)
                    return TInt()
                case "not":
                    check_type_equal(te, TBool(), e)
                    return TBool()
        case EOp2(e1, op, e2):
            t1 = type_check_expr(ctx, e1, gen_types)
            t2 = type_check_expr(ctx, e2, gen_types)
            if type(t1) is TTuple or type(t2) is TTuple:
                match op:
                    case "is":
                        check_type_equal(t1, t2, e)
                        return TBool()
                    case _:
                        raise TypeError(f"Operator '{op}' is not supported for tuples.")
            if type(t1) is TList or type(t2) is TList:
                match op:
                    case "+":
                        # print(e)
                        # print(t1)
                        # print(t2)
                        check_type_equal(t1, t2, e)
                        e.op = "list_add"
                        return TList(t1.ty)
                    case _:
                        raise TypeError(f"Operator '{op}' is not supported for lists.")
            match op:
                case "+" | "-":
                    check_type_equal(t1, TInt(), e1)
                    check_type_equal(t2, TInt(), e2)
                    return TInt()
                case "==" | "!=":
                    check_type_equal(t1, t2, e)
                    return TBool()
                case "<=" | "<" | ">" | ">=":
                    check_type_equal(t1, TInt(), e1)
                    check_type_equal(t2, TInt(), e2)
                    return TBool()
                case "and" | "or":
                    check_type_equal(t1, TBool(), e1)
                    check_type_equal(t2, TBool(), e2)
                    return TBool()
                case "is":
                    raise TypeError("Operator 'is' used on expression of non-tuple type.")
        case EInput():
            return TInt()
        case EIf(test, body, orelse):
            ttest = type_check_expr(ctx, test, gen_types)
            tbody = type_check_expr(ctx, body, gen_types)
            torelse = type_check_expr(ctx, orelse, gen_types)
            check_type_equal(ttest, TBool(), test)
            check_type_equal(tbody, torelse, e)
            return tbody
        case ETuple(es):
            return TTuple(IList([type_check_expr(ctx, e, gen_types) for e in es]))
        case EList(es):
            list_ty = None
            for el in es:
                t_el = type_check_expr(ctx, el, gen_types)
                if list_ty is not None and t_el != list_ty:
                    raise TypeError(f"Attempted to define a non-homogenous list in {e}")
                list_ty = t_el
            return TList(list_ty)
        case EObjectAccess(et, i_e, _):
            t = type_check_expr(ctx, et, gen_types)
            if not isinstance(type_check_expr(ctx, i_e, gen_types), TInt):
                raise TypeError(f"Index not integer type in {e}")
            match t:
                case TTuple(ts):
                    if not isinstance(i_e, EConst) or not isinstance(i_e.value, int):
                        raise TypeError(f"Attempted to index tuple with a non-literal in {e}")
                    if 0 <= i_e.value < len(ts):
                        return ts[i_e.value]
                    else:
                        raise TypeError(f"Index {i_e.value} is out of bounds for tuple of length {len(ts)}.")
                case TList(ty):
                    e.obj_ty = ObjectType.LIST
                    return ty
                case t, _:
                    raise TypeError(f"Tuple access on non-tuple type {t}.")
        case ETupleLen(e):
            t = type_check_expr(ctx, e, gen_types)
            match t:
                case TTuple(_) | TList(_):
                    return TInt()
                case t:
                    raise TypeError(f"Tuple length used on non-tuple type {t}.")
        case ECall(f, es, _):
            fty = type_check_expr(ctx, f, gen_types)
            match fty:
                case TCallable(arg_tys, res_ty):
                    if len(es) != len(arg_tys):
                        raise TypeError(f"Calling function with wrong number of arguments {e}.")
                    for (e, ty) in zip(es, arg_tys):
                        check_expr(ctx, e, ty, gen_types)
                    return res_ty
                case TCont(in_ty):
                    if len(es) != 1:
                        raise TypeError(f"Calling continuation with wrong number of arguments {e}.")
                    check_expr(ctx, es[0], in_ty, gen_types)
                    # e.call_type = CallType.CONTINUATION if isinstance(fty, TCont) else CallType.DELIMITED_CONTINUATION
                    return in_ty
                case TDelimCont(in_ty, out_ty):
                    if len(es) != 1:
                        raise TypeError(f"Calling continuation with wrong number of arguments {e}.")
                    check_expr(ctx, es[0], in_ty, gen_types)
                    # e.call_type = CallType.CONTINUATION if isinstance(fty, TCont) else CallType.DELIMITED_CONTINUATION
                    return in_ty
                case TGenerator(in_ty, out_ty):
                    if len(es) != 1:
                        raise TypeError(f"Calling generator with wrong number of arguments {e}.")
                    check_expr(ctx, es[0], in_ty, gen_types)
                    return out_ty
                case t:
                    raise TypeError(f"Calling non-function type {t}.")
        case ELambda():
            raise TypeError(f"Cannot synthesize type of {pretty_expr(e)}")
        case EField(f, field):
            ety = type_check_expr(ctx, f, gen_types)
            match ety:
                case TClass(name): 
                    ty = ctx[Id(f"{name}@type")]
                    match ty:
                        case TClass(name, fields):
                            assert fields is not None, "fields is always set for @type variable in context"
                            e.idx = [x for x, _ in fields].index(field)
                            for fld, ty in fields:
                                if fld == field:
                                    return ty
                            raise TypeError(f"Dataclass {name} does not have a field named {field}.")
                        case _:
                            # impossible?
                            raise TypeError(f"Dataclass {name} was not (yet) defined.")
                case _:
                    raise TypeError(f"Field access not allwed on non-dataclass {ety}.")
        case ECallCC(f):
            fty = type_check_expr(ctx, f, gen_types)
            match fty:
                case TCallable([TCont(in_ty)], ret_ty) | TCallable([TCallable([in_ty], _)], ret_ty):
                    check_type_equal(in_ty, ret_ty, e)
                    return ret_ty
                # case TCallable([TCallable([in_ty], _)], ret_ty):
                #     check_type_equal(in_ty, ret_ty, e)
                #     return ret_ty
                case t:
                    raise TypeError(f"Calling non-function type {t}.")
        case EYield(e):
            if gen_types is None:
                raise TypeError(f"Invoking yield in a non-generator function.")
            ety = type_check_expr(ctx, e, gen_types)
            check_type_equal(ety, gen_types[1], e)
            return gen_types[0]
        case EReset(f):
            fty = type_check_expr(ctx, f, gen_types)
            match fty:
                case TCallable([], res_ty):
                    return res_ty
                case t:
                    raise TypeError(f"Invoking reset with invalid argument {t}.")
        case EShift(e):
            ety = type_check_expr(ctx, e, gen_types)
            match ety:
                case TCallable([TDelimCont(in_ty, out_ty)], ret_ty):
                    # return ret_ty
                    return in_ty
                case TCallable([TCallable([in_ty], ret_ty)], ret_ty2):
                    # return ret_ty2
                    return in_ty
                case TCallable([TCallable([], ret_ty)]):
                    return ret_ty
                # case TCallable([TCallable([in_ty], ret_ty)]):
                #     return ret_ty
                case t:
                    raise TypeError(f"Invoking shift with invalid argument {t}")

# check expression against given type
def check_expr(ctx: TCtx, e: Expr, ty: Type, gen_types: tuple[Type, Type]) -> None:
    match e:
        case ELambda(xs, body):
            match ty:
                # case TCallable(ilist(TCont(in_ty)), ret_ty):
                case TCallable(arg_tys, ret_ty):
                    if len(xs) != len(arg_tys):
                        raise TypeError(f"Wrong number of arguments: {pretty_expr(e)} - {pretty_type(ty)}.")
                    new_ctx = ctx.copy()
                    new_ctx.update(zip(xs, arg_tys))
                    check_expr(new_ctx, body, ret_ty, gen_types)
                case _:
                    raise TypeError(f"Lambda cannot have type {pretty_type(ty)}.")
        case _:
            te = type_check_expr(ctx, e, gen_types)
            check_type_equal(te, ty, e)

# Type Equality

def check_type_equal(thave: Type, texpect: Type, es: Expr | Stmt) -> None:
    match (thave, texpect):
        case (TTuple(tshave), TTuple(tsexpect)) if len(tshave) == len(tsexpect):
            for thave_i, texpect_i in zip(tshave, tsexpect):
                check_type_equal(thave_i, texpect_i, es)
        case (TList(tlhave), TList(tlexpect)):
            check_type_equal(tlhave, tlexpect, es)
        case (None, _) | (_, None):
            return
        case _:
            if thave != texpect:
                if (isinstance(thave, TInt) and isinstance(texpect, (TDelimCont, TCont))) or (isinstance(thave, (TDelimCont, TCont)) and isinstance(texpect, TInt)):
                    return
                raise TypeError(f"I got {repr(thave)} but I expected {repr(texpect)} in {repr(es)}.")

    # if thave != texpect:
    #     # if (isinstance(thave, TInt) and isinstance(texpect, TDelimCont)) or (isinstance(thave, TDelimCont) and isinstance(texpect, TInt)):
    #     #     return
    #     raise TypeError(f"I got {repr(thave)} but I expected {repr(texpect)} in {repr(es)}.")

def check_ctx_equal(ctx1: TCtx, ctx2: TCtx, es: Expr | Stmt) -> None:
    # return
    ctx1_iter = ctx1.copy()
    for x in ctx1_iter:
        if x in ctx2:
            check_type_equal(ctx1[x], ctx2[x], es)
        else:
            del ctx1[x]

# Type Well Formed

def types_well_formed(ctx: TCtx, ts: IList[Type]) -> None:
    for t in ts:
        type_well_formed(ctx, t)

def type_well_formed(ctx: TCtx, t: Type) -> None:
    match t:
        case TBool() | TInt() | TNone():
            pass
        case TTuple(ts):
            types_well_formed(ctx, ts)
        case TCallable(params, ret_ty):
            types_well_formed(ctx, params)
            type_well_formed(ctx, ret_ty)
        case TClass(name):
            if Id(f"{name}@type") not in ctx:
                raise TypeError(f"Dataclass {name} was not (yet) defined.")
        case TCont(in_ty):
            type_well_formed(ctx, in_ty)
        case TDelimCont(in_ty, out_ty):
            type_well_formed(ctx, in_ty)
            type_well_formed(ctx, out_ty)
        case TGenerator(in_ty, out_ty):
            type_well_formed(ctx, in_ty)
            type_well_formed(ctx, out_ty)