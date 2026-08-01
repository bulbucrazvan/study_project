from dataclasses import dataclass
import heapq

from ast_1_python import *
from util.immutable_list import IList, ilist

from identifier import Id

# Error Type

@dataclass
class TypeError(Exception):
    msg: str

# Typing context

@dataclass(frozen=True)
class TypeScheme:
    vars: list[Id]
    ty: Type

type Constraint = Eq | ClassConstraint
type ClassConstraint = Printable | Indexable | IndexRead | IndexWrite | IsCt


@dataclass
class Eq:
    lhs: Type
    rhs: Type

@dataclass
class Printable:
    ty: Type

@dataclass
class Indexable:
    ty: Type

@dataclass
class IndexRead:
    container: Type
    index_e: int | None
    index_ty: Type
    res_ty: Type

@dataclass
class IndexWrite:
    container: Type
    index_ty: Type
    res_ty: Type

@dataclass
class AddCt:
    e1: Type
    e2: Type
    res_ty: Type

@dataclass
class IsCt:
    e1: Type
    e2: Type

@dataclass
class CheckResult:
    ty: Type
    ans_in: Type
    ans_out: Type
    constraints: IList[Constraint]

type TCtx = dict[Id, Type]
type ATCtx = dict[Id, TypeScheme]
type ATSubst = dict[Id, Type]

# Type Checking

def type_check(p: Program) -> None:
    match p:
        case Program(body):
            ctx: TCtx = dict()
            for d in body:
                match d:
                    case DFun():
                        type_declare_def(ctx, d)
            main_body = ilist()
            for s in body:
                # main_body = ilist()
                match s:
                    case SClass():
                        type_declare_class(ctx, s)
                    case DFun():
                        type_check_def(ctx, s)
                    case _:
                        main_body += ilist(s)
            main_fun = DFun(Id("___main___"), ilist(), TInt(), main_body + ilist(SReturn(EConst(0))), TNone(), TNone())
            type_declare_def(ctx, main_fun)
            type_check_def(ctx, main_fun)

def type_declare_def(ctx: TCtx, d: Decl) -> None:
    match d:
        case DFun(funcvar, parameters, result_type, _, _, _):
            ftype = TCallable(IList([ty for (_, ty) in parameters]), result_type, TVar(fresh_type_var()), TVar(fresh_type_var()))
            if funcvar in ctx:
                raise TypeError(f"Function {funcvar} defined twice")
            ctx[funcvar] = ftype

def type_declare_class(ctx: TCtx, c: SClass) -> None:
    match c:
        case SClass(name, fields):
            if name in ctx:
                raise TypeError(f"Dataclass {name} defined twice")
            ctx[name] = TCallable(IList([t for _, t in fields]), TClass(name), TVar(fresh_type_var()), TVar(fresh_type_var()))
            ctx[Id(f"{name}@type")] = TClass(name, fields)

def type_check_def(ctx: TCtx, d: Decl) -> None:
    match d:
        case DFun(funcvar, parameters, result_type, body, ans_in, ans_out):
            type_well_formed(ctx, result_type)
            types_well_formed(ctx, IList([t for _, t in parameters]))
            is_generator = isinstance(result_type, TGenerator)

            gen_types = (result_type.in_ty, result_type.out_ty) if is_generator else None
            local_ctx = ctx.copy()
            local_ctx.update(parameters)
            local_ctx[Id('@ret')] = result_type.out_ty if is_generator else result_type
            local_ctx[Id("@ans_in")] = TVar(fresh_type_var()) if isinstance(ans_in, TNone) else ans_in
            local_ctx[Id("@ans_out")] = TVar(fresh_type_var()) if isinstance(ans_out, TNone) else ans_out
            success, constraints = type_check_stmts(local_ctx, body, gen_types)
            if not success:
                raise TypeError(f"Function {funcvar} does not return {result_type} on all paths")
            # for cst in constraints:
            #     print(cst)
            # print(local_ctx)
            # subst = unify_all(constraints)
            resolve_constraints(local_ctx, constraints)
            # print(subst)
            # for name in local_ctx:
            #     if name != Id("@ret"):
            #         # print(f"{name}: {local_ctx[name]}")
            #         local_ctx[name] = apply(subst, local_ctx[name])
            #         if name not in [Id("@ans_in"), Id("@ans_out")] and ftv(local_ctx[name]):
            #             raise TypeError(f"Couldn't infer type of {name}")
            #         # print(f"{name}: {local_ctx[name]}")
            ctx[funcvar].ans_in = local_ctx[Id("@ans_in")]
            ctx[funcvar].ans_out = local_ctx[Id("@ans_out")]
            print(funcvar)
            print(local_ctx)

def type_check_stmts(ctx: TCtx, ss: IList[Stmt], gen_types: tuple[Type, Type]) -> tuple[bool, IList[Constraint]]:
    constraints: IList[Constraint] = ilist()
    (end, cr_i) = type_check_stmt(ctx, ss[0], gen_types)
    constraints += ilist(Eq(ctx[Id("@ans_in")], cr_i.ans_in)) + cr_i.constraints
    if end:
        constraints += ilist(Eq(ctx[Id("ans_out")], cr_i.ans_out))
        return (True, constraints)
    for s in ss[1:]:
        (end, cr_j) = type_check_stmt(ctx, s, gen_types)
        constraints += cr_j.constraints + ilist(Eq(cr_i.ans_out, cr_j.ans_in))
        cr_i = cr_j
        if end:
            return (True, constraints)
    return (False, ilist())

# def type_check_stmt2(ctx: TCtx, s: Stmt, gen_types: tuple[Type, Type]) -> tuple[bool, CheckResult]:
#     match s:
#         case SExpr(e):
#             cr = type_check_expr(ctx, e, gen_types)
#             return (False, cr)
#         case SPrint(e):
#             cr = type_check_expr(ctx, e, gen_types)
#             # if not isinstance(cr.ty, (TInt, TList)):
#             #         raise TypeError(f"Calling print with expression of invalid type in: {s}")
#             # check_type_equal(te, TInt(), e)
#             s.ty = cr.ty
#             cr.constraints += ilist(cr.ty, TInt())
#             return (False, cr)
#         case SAssign(LId(x), t, e):
#             if t is None:
#                 cr = type_check_expr(ctx, e, gen_types)
#                 if x in ctx:
#                     # check_type_equal(te, ctx[x], s)
#                     cr.constraints += ilist(Eq(cr.ty), ctx[x])
#                 else:
#                     ctx[x] = cr.ty
#                 return False
#             else:
#                 type_well_formed(ctx, t)
#                 cr = type_check_expr(ctx, e, gen_types)
#                 if x in ctx:
#                     # check_type_equal(t, ctx[x], s)
#                     cr.constraints += ilist(Eq(t, ctx[x]))
#                 else:
#                     ctx[x] = t
#                 cr.constraints += ilist(Eq(t, cr.ty))
#                 # check_expr(ctx, e, t, gen_types)
#                 return False
#         case SAssign(LSubscript(sub, offset), t, e):
#             tsub = type_check_expr(ctx, sub, gen_types)
#             toffset = type_check_expr(ctx, offset, gen_types)
#             if not isinstance(toffset, TInt):
#                 raise TypeError(f"Attempted to index with a non-integer value in {e}; given offset: {offset} : {toffset}")
#             match tsub:
#                 case TTuple(ts):
#                     if not isinstance(offset, EConst):
#                         raise TypeError(f"Attempted to index tuple with a non-constant integer in {e}")
#                     if offset.value >= len(ts) or offset.value < 0:
#                         raise TypeError("Attempted to index tuple out of range.")
#                     te = type_check_expr(ctx, e, gen_types)
#                     if t is None:
#                         check_type_equal(te, ts[offset.value], s)
#                     else:
#                         check_type_equal(te, t, s)
#                     return False
#                 case TList(t_els):
#                     if isinstance(offset, EConst) and offset.value < 0:
#                         raise TypeError("Attempted to index list out of range.")
#                     te = type_check_expr(ctx, e, gen_types)
#                     if t is None:
#                         check_type_equal(te, t_els, s)
#                     else:
#                         check_type_equal(te, t, s)
#                     return False
#                 case _:
#                     raise TypeError("Attempted to index a non-tuple type.")
#         case SIf(test, body, orelse):
#             ttest = type_check_expr(ctx, test, gen_types)
#             check_type_equal(ttest, TBool(), test)
#             ctx_orelse = ctx.copy()
#             rt_body = type_check_stmts(ctx, body, gen_types)
#             rt_else = type_check_stmts(ctx_orelse, orelse, gen_types)
#             check_ctx_equal(ctx, ctx_orelse, s)
#             return rt_body and rt_else
        # case SWhile(test, body):
        #     ttest = type_check_expr(ctx, test, gen_types)
        #     check_type_equal(ttest, TBool(), test)
        #     type_check_stmts(ctx, body, gen_types)
        #     return False
#         case SReturn(e):
#             if Id('@ret') not in ctx:
#                 raise TypeError(f"Unexpected return statement {s} on top-level of the program.")
#             check_expr(ctx, e, ctx[Id('@ret')], gen_types)
#             return True
#         case SClass():
#             # locally defined class are handled the same way as toplevel classes
#             # no shadowing allowed (aligning with mypy and pylance)
#             type_declare_class(ctx, s)
#             return False

def type_check_stmt(ctx: TCtx, s: Stmt, gen_types: tuple[Type, Type]) -> tuple[bool, CheckResult]:
    match s:
        case SExpr(e):
            cr = type_check_expr(ctx, e, gen_types)
            return (False, cr)
        case SPrint(e):
            cr = type_check_expr(ctx, e, gen_types)
            cr.constraints += ilist(Printable(cr.ty))
            return (False, cr)
        case SAssign(LId(x), t, e):
            cr = type_check_expr(ctx, e, gen_types)
            if t is not None:
                type_well_formed(ctx, t)
                if ftv(t):
                    raise TypeError(f"Type annotation must not have free type variables in {pretty_stmt(s)}")
                if x not in ctx:
                    ctx[x] = TVar(fresh_type_var())
                cr.constraints += ilist(Eq(cr.ty, ctx[x]))
                cr.constraints += ilist(Eq(cr.ty, t))
            else:
                if x not in ctx:
                    ctx[x] = TVar(fresh_type_var())
                cr.constraints += ilist(Eq(cr.ty, ctx[x]))
            return False, cr
        case SAssign(LSubscript(x, offset), None, e):
            cr_x = type_check_expr(ctx, x, gen_types)
            cr_offset = type_check_expr(ctx, offset, gen_types)
            res_ty = TVar(fresh_type_var())
            constraints = cr_x.constraints + cr_offset.constraints + ilist(Eq(cr_offset.ty, TInt()), IndexWrite(cr_x.ty, cr_offset, res_ty))
            return False, CheckResult(res_ty, cr_x.ans_in, cr_offset.ans_out, constraints)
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
            cr = type_check_expr(ctx, e, gen_types)
            cr.constraints += ilist(Eq(cr.ty, ctx[Id('@ret')]))
            return True, cr

def type_check_expr(ctx: TCtx, e: Expr, gen_types: tuple[Type, Type]) -> CheckResult:
    match e:
        case EConst(x):
            ans_ty = TVar(fresh_type_var())
            match x:
                case None:
                    return CheckResult(TNone(), ans_ty, ans_ty, ilist())
                case bool(_):
                    return CheckResult(TBool(), ans_ty, ans_ty, ilist())
                case int(_):
                    if x >= 2 ** 62 or x < -(2 ** 62):
                        raise TypeError(f"Integer constant {x} is too large for 63bit.")
                    else:
                        return CheckResult(TInt(), ans_ty, ans_ty, ilist())
        case EVar(x):
            if x in ctx:
                ans_ty = TVar(fresh_type_var())
                return CheckResult(ctx[x], ans_ty, ans_ty, ilist())
            else:
                raise TypeError(f"Undefined variable {x}.")
        case EOp1(op, e):
            cr = type_check_expr(ctx, e, gen_types)
            match op:
                case "-":
                    constraints = cr.constraints + ilist(Eq(cr.ty, TInt()))
                    return CheckResult(TInt(), cr.ans_in, cr.ans_out, constraints)
                case "not":
                    constraints = cr.constraints + ilist(Eq(cr.ty, TBool()))
                    return CheckResult(TBool(), cr.ans_in, cr.ans_out, constraints)
        case EOp2(e1, op, e2):
            cr1 = type_check_expr(ctx, e1, gen_types)
            cr2 = type_check_expr(ctx, e2, gen_types)
            constraints = cr1.constraints + cr2.constraints + ilist(Eq(cr2.ans_out, cr1.ans_in))
            ans_in = cr2.ans_in
            ans_out = cr1.ans_out
            match op:
                case "+":
                    res_ty = TVar(fresh_type_var())
                    constraints += ilist(AddCt(cr1.ty, cr2.ty, res_ty))
                    return CheckResult(res_ty, ans_in, ans_out, constraints)
                case "-":
                    constraints += ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()))
                    return CheckResult(TInt(), ans_in, ans_out, constraints)
                case "==" | "!=":
                    constraints += ilist(Eq(cr1.ty, cr2.ty))
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "<=" | "<" | ">" | ">=":
                    constraints += ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()))
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "and" | "or":
                    constraints += ilist(Eq(cr1.ty, TBool()), Eq(cr2.ty, TBool()))
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "is":
                    constraints += ilist(IsCt(cr1.ty, cr2.ty))
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
        case EInput():
            ans_ty = TVar(fresh_type_var())
            return CheckResult(TInt(), ans_ty, ans_ty, ilist())
        case ECall(f, es, _):
            cr_f = type_check_expr(ctx, f, gen_types)
            res_ty = TVar(fresh_type_var())
            arg_tys = IList([TVar(fresh_type_var()) for e in es])
            ans_in = TVar(fresh_type_var())
            ans_out = TVar(fresh_type_var())
            constraints = cr_f.constraints + ilist(Eq(cr_f.ty, TCallable(arg_tys, res_ty, ans_in, ans_out)))
            if len(es) == 0:
                res = CheckResult(res_ty, ans_in, cr_f.ans_out, constraints)
                return res
            params = list(reversed(list(zip(es, arg_tys))))
            cr_i = type_check_expr(ctx, params[0][0], gen_types)
            constraints += ilist(Eq(cr_i.ans_in, ans_out), Eq(params[0][1], cr_i.ty)) + cr_i.constraints
            for param in params[1:-1]:
                cr_j = type_check_expr(ctx, param[0], gen_types)
                constraints += ilist(Eq(cr_i.ans_out, cr_j.ans_in), Eq(param[1], cr_j.ty)) + cr_j.constraints
                cr_i = cr_j
            cr_j = type_check_expr(ctx, params[-1][0], gen_types)
            constraints += ilist(Eq(cr_j.ans_out, cr_f.ans_in), Eq(params[-1][1], cr_j.ty)) + cr_j.constraints
            res =  CheckResult(res_ty, ans_in, ans_out, constraints)
            return res
        case EIf(test, body, orelse):
            crtest = type_check_expr(ctx, test, gen_types)
            crbody = type_check_expr(ctx, body, gen_types)
            crorelse = type_check_expr(ctx, orelse, gen_types)
            constraints = crtest.constraints + crbody.constraints + crorelse.constraints + ilist(Eq(crtest.ty, TBool()), Eq(crbody.ty, crorelse.ty))
            constraints += ilist(Eq(crbody.ans_in, crorelse.ans_in), Eq(crbody.ans_out, crorelse.ans_out), Eq(crtest.ans_in, crbody.ans_out))
            res = CheckResult(crbody.ty, crbody.ans_in, crtest.ans_out, constraints)
            return res
        case ETuple(es):
            constraints = ilist()
            cre_i = type_check_expr(ctx, es[0], gen_types)
            final_ans_out = cre_i.ans_out
            r_tys = ilist(cre_i.ty)
            for e in es[1:]:
                cre_j = type_check_expr(ctx, e, gen_types)
                r_tys += ilist(cre_j.ty)
                constraints += ilist(Eq(cre_i.ans_in, cre_j.ans_out)) + cre_i.constraints + cre_j.constraints
                cre_i = cre_j
            final_ans_in = cre_i.ans_in
            res = CheckResult(TTuple(r_tys), final_ans_in, final_ans_out, constraints)
            return res
        case EList(es):
            if not es:
                ans_ty = TVar(fresh_type_var())
                return CheckResult(TList(TVar(fresh_type_var())), ans_ty, ans_ty, ilist())
            list_ty = TVar(fresh_type_var())
            cre_i = type_check_expr(ctx, es[0], gen_types)
            constraints = cre_i.constraints + ilist(Eq(list_ty, cre_i.ty))
            final_ans_out = cre_i.ans_out
            for el in es[1:]:
                cre_j = type_check_expr(ctx, el, gen_types)
                constraints += ilist(Eq(cre_i.ans_in, cre_j.ans_out), Eq(list_ty, cre_j.ty)) + cre_j.constraints
                cre_i = cre_j
            final_ans_in = cre_i.ans_in
            return CheckResult(TList(list_ty), final_ans_in, final_ans_out, constraints)
        case EObjectAccess(et, i_e, _):
            cr_e = type_check_expr(ctx, et, gen_types)
            cr_ie = type_check_expr(ctx, i_e, gen_types)
            res_ty = TVar(fresh_type_var())
            index = i_e.value if isinstance(i_e, EConst) else None
            constraints = cr_e.constraints + cr_ie.constraints + ilist(Eq(cr_ie.ty, TInt()), IndexRead(cr_e.ty, index, cr_i.ty, res_ty))
            return CheckResult(res_ty, cr_e.ans_in, cr_ie.ans_out, constraints)
        case ETupleLen(e):
            cr = type_check_expr(ctx, e, gen_types)
            constraints = cr.constraints + ilist(Indexable(cr.ty))
            return CheckResult(TInt(), cr.ans_in, cr.ans_out, constraints)
        case ELambda(params, body):
            ans_ty = TVar(fresh_type_var())
            new_ctx = ctx.copy()
            new_ctx.update({param: TVar(fresh_type_var()) for param in params})
            cr_b = type_check_expr(new_ctx, body, gen_types)
            params_out = IList([new_ctx[param] for param in params])
            res = CheckResult(TCallable(params_out, cr_b.ty, cr_b.ans_in, cr_b.ans_out), ans_ty, ans_ty, cr_b.constraints)
            return res

# infer type of an expression
# def type_check_expr(ctx: TCtx, e: Expr, gen_types: tuple[Type, Type]) -> CheckResult:
#     match e:
#         case EConst(x):
#             ans_ty = TVar(fresh_type_var())
#             match x:
#                 case None:
#                     return CheckResult(TNone(), ans_ty, ans_ty, ilist())
#                 case bool(_):
#                     return CheckResult(TBool(), ans_ty, ans_ty, ilist())
#                 case int(_):
#                     if x >= 2 ** 62 or x < -(2 ** 62):
#                         raise TypeError(f"Integer constant {x} is too large for 63bit.")
#                     else:
#                         return CheckResult(TInt(), ans_ty, ans_ty, ilist())
#         case EVar(x):
#             if x in ctx:
#                 ans_ty = TVar(fresh_type_var())
#                 return CheckResult(ctx[x], ans_ty, ans_ty, ilist())
#             else:
#                 raise TypeError(f"Undefined variable {x}.")
#         case EOp1(op, e):
#             cr = type_check_expr(ctx, e, gen_types)
#             match op:
#                 case "-":
#                     # check_type_equal(cr.ty, TInt(), e)
#                     constraints = ilist(Eq(cr.ty, TInt()))
#                     return CheckResult(TInt(), cr.ans_in, cr.ans_out, constraints)
#                 case "not":
#                     #check_type_equal(cr.ty, TBool(), e)
#                     constraints = ilist(Eq(cr.ty, TBool()))
#                     return CheckResult(TBool(), cr.ans_in, cr.ans_out, ilist())
#         case EOp2(e1, op, e2):
#             cr1 = type_check_expr(ctx, e1, gen_types)
#             cr2 = type_check_expr(ctx, e2, gen_types)
#             if type(cr1.ty) is TTuple or type(cr2.ty) is TTuple:
#                 match op:
#                     case "is":
#                         # check_type_equal(cr1.ty, cr2.ty, e)
#                         constraints = ilist(Eq(cr1.ty, cr2.ty), Eq(cr2.ans_out, cr1.ans_in))
#                         return CheckResult(TBool(), cr2.ans_in, cr1.ans_out, constraints)
#                     case _:
#                         raise TypeError(f"Operator '{op}' is not supported for tuples.")
#             if type(cr1.ty) is TList or type(cr2.ty) is TList:
#                 match op:
#                     case "+":
#                         # check_type_equal(cr1.ty, cr2.ty, e)
#                         e.op = "list_add"
#                         constraints = ilist(Eq(cr1.ty, cr2.ty), Eq(cr2.ans_out, cr1.ans_in))
#                         return CheckResult(TList(cr1.ty), cr2.ans_in, cr1.ans_out, constraints)
#                     case _:
#                         raise TypeError(f"Operator '{op}' is not supported for lists.")
#             match op:
#                 case "+" | "-":
#                     # check_type_equal(cr1.ty, TInt(), e1)
#                     # check_type_equal(cr2.ty, TInt(), e2)
#                     constraints = ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()), Eq(cr2.ans_out, cr1.ans_in))
#                     return CheckResult(TInt(), cr2.ans_in, cr1.ans_out, constraints)
#                 case "==" | "!=":
#                     # check_type_equal(cr1.ty, cr2.ty, e)
#                     constraints = ilist(Eq(cr1.ty, cr2.ty), Eq(cr2.ans_out, cr1.ans_in))
#                     return CheckResult(TBool(), cr2.ans_in, cr1.ans_out, constraints)
#                 case "<=" | "<" | ">" | ">=":
#                     # check_type_equal(cr1.ty, TInt(), e1)
#                     # check_type_equal(cr2.ty, TInt(), e2)
#                     constraints = ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()), Eq(cr2.ans_out, cr1.ans_in))
#                     return CheckResult(TBool(), cr2.ans_in, cr1.ans_out, constraints)
#                 case "and" | "or":
#                     # check_type_equal(cr1.ty, TBool(), e1)
#                     # check_type_equal(cr2.ty, TBool(), e2)
#                     constraints = ilist(Eq(cr1.ty, TBool()), Eq(cr2.ty, TBool()), Eq(cr2.ans_out, cr1.ans_in))
#                     return CheckResult(TBool(), cr2.ans_in, cr1.ans_out, constraints)
#                 case "is":
#                     raise TypeError("Operator 'is' used on expression of non-tuple type.")
#         case EInput():
#             ans_ty = TVar(fresh_type_var())
#             return CheckResult(TInt(), ans_ty, ans_ty, ilist())
#         case EIf(test, body, orelse):
#             crtest = type_check_expr(ctx, test, gen_types)
#             crbody = type_check_expr(ctx, body, gen_types)
#             crorelse = type_check_expr(ctx, orelse, gen_types)
#             check_type_equal(crtest.ty, TBool(), test)
#             check_type_equal(crbody.ty, crorelse.ty, e)
#             constraints = ilist(Eq(crbody.ans_in, crorelse.ans_in), Eq(crbody.ans_out, crorelse.ans_out), Eq(crtest.ans_in, crbody.ans_out))
#             return CheckResult(crbody, crbody.ans_in, crtest.ans_out, constraints)
#         case ETuple(es):
#             constraints = ilist()
#             cre_i = type_check_expr(ctx, es[0], gen_types)
#             final_ans_out = cre_i.ans_out
#             r_tys = ilist(cre_i.ty)
#             for e in es[1:]:
#                 cre_j = type_check_expr(ctx, e, gen_types)
#                 r_tys += ilist(cre_j.ty)
#                 constraints += ilist(Eq(cre_i.ans_in, cre_j.ans_out))
#                 cre_i = cre_j
#             final_ans_in = cre_i.ans_in
#             return CheckResult(TTuple(r_tys), final_ans_in, final_ans_out, constraints)
#             #return TTuple(IList([type_check_expr(ctx, e, gen_types) for e in es]))
#         case EList(es):
#             if not es:
#                 ans_ty = TVar(fresh_type_var())
#                 return CheckResult(None, ans_ty, ans_ty, ilist())
#             list_ty = None
#             constraints = ilist()
#             cre_i = type_check_expr(ctx, es[0], gen_types)
#             final_ans_out = cre_i.ans_out
#             for el in es[1:]:
#                 cre_j = type_check_expr(ctx, el, gen_types)
#                 if list_ty is not None and cre_j.ty != list_ty:
#                     raise TypeError(f"Attempted to define a non-homogenous list in {e}")
#                 constraints += ilist(Eq(cre_i.ans_in, cre_j.ans_out))
#                 cre_i = cre_j
#                 list_ty = cre_i.ty
#             final_ans_in = cre_i.ans_in
#             return CheckResult(TList(list_ty), final_ans_in, final_ans_out, constraints) 
#         case EObjectAccess(et, i_e, _):
#             cr_e = type_check_expr(ctx, et, gen_types)
#             cr_ie = type_check_expr(ctx, i_e, gen_types)
#             if not isinstance(cr_ie.ty, TInt):
#                 raise TypeError(f"Index not integer type in {e}")
#             match cr_e.ty:
#                 case TTuple(ts):
#                     if not isinstance(i_e, EConst) or not isinstance(i_e.value, int):
#                         raise TypeError(f"Attempted to index tuple with a non-literal in {e}")
#                     if 0 <= i_e.value < len(ts):
#                         ans_ty = TVar(fresh_type_var())
#                         return CheckResult(ts[i_e.value], ans_ty, ans_ty, ilist())
#                     else:
#                         raise TypeError(f"Index {i_e.value} is out of bounds for tuple of length {len(ts)}.")
#                 case TList(ty):
#                     e.obj_ty = ObjectType.LIST
#                     return CheckResult(ty, cr_ie.ans_in, cr_ie.ans_out, ilist())
#                 case t, _:
#                     raise TypeError(f"Tuple access on non-tuple type {t}.")
#         case ETupleLen(e):
#             cr = type_check_expr(ctx, e, gen_types)
#             match t:
#                 case TTuple(_) | TList(_):
#                     return CheckResult(TInt(), cr.ans_in, cr.ans_out, ilist())
#                 case t:
#                     raise TypeError(f"Tuple length used on non-tuple type {t}.")
#         case ECall(f, es, _):
#             cr_f = type_check_expr(ctx, f, gen_types)
#             match cr_f:
#                 case TCallable(arg_tys, res_ty, ans_in, ans_out):
#                     if len(es) != len(arg_tys):
#                         raise TypeError(f"Calling function with wrong number of arguments {e}.")
#                     for (e, ty) in zip(es, arg_tys):
#                         check_expr(ctx, e, ty, gen_types)
#                     return res_ty
#                 case TCont(in_ty):
#                     if len(es) != 1:
#                         raise TypeError(f"Calling continuation with wrong number of arguments {e}.")
#                     check_expr(ctx, es[0], in_ty, gen_types)
#                     # e.call_type = CallType.CONTINUATION if isinstance(fty, TCont) else CallType.DELIMITED_CONTINUATION
#                     return in_ty
#                 case TDelimCont(in_ty, out_ty):
#                     if len(es) != 1:
#                         raise TypeError(f"Calling continuation with wrong number of arguments {e}.")
#                     check_expr(ctx, es[0], in_ty, gen_types)
#                     # e.call_type = CallType.CONTINUATION if isinstance(fty, TCont) else CallType.DELIMITED_CONTINUATION
#                     return in_ty
#                 case TGenerator(in_ty, out_ty):
#                     if len(es) != 1:
#                         raise TypeError(f"Calling generator with wrong number of arguments {e}.")
#                     check_expr(ctx, es[0], in_ty, gen_types)
#                     return out_ty
#                 case t:
#                     raise TypeError(f"Calling non-function type {t}.")
#         case ELambda():
#             raise TypeError(f"Cannot synthesize type of {pretty_expr(e)}")
#         case EField(f, field):
#             ety = type_check_expr(ctx, f, gen_types)
#             match ety:
#                 case TClass(name): 
#                     ty = ctx[Id(f"{name}@type")]
#                     match ty:
#                         case TClass(name, fields):
#                             assert fields is not None, "fields is always set for @type variable in context"
#                             e.idx = [x for x, _ in fields].index(field)
#                             for fld, ty in fields:
#                                 if fld == field:
#                                     return ty
#                             raise TypeError(f"Dataclass {name} does not have a field named {field}.")
#                         case _:
#                             # impossible?
#                             raise TypeError(f"Dataclass {name} was not (yet) defined.")
#                 case _:
#                     raise TypeError(f"Field access not allwed on non-dataclass {ety}.")
#         case ECallCC(f):
#             fty = type_check_expr(ctx, f, gen_types)
#             match fty:
#                 case TCallable([TCont(in_ty)], ret_ty) | TCallable([TCallable([in_ty], _)], ret_ty):
#                     check_type_equal(in_ty, ret_ty, e)
#                     return ret_ty
#                 # case TCallable([TCallable([in_ty], _)], ret_ty):
#                 #     check_type_equal(in_ty, ret_ty, e)
#                 #     return ret_ty
#                 case t:
#                     raise TypeError(f"Calling non-function type {t}.")
#         case EYield(e):
#             if gen_types is None:
#                 raise TypeError(f"Invoking yield in a non-generator function.")
#             ety = type_check_expr(ctx, e, gen_types)
#             check_type_equal(ety, gen_types[1], e)
#             return gen_types[0]
#         case EReset(f):
#             cr_ty = type_check_expr(ctx, f, gen_types)
#             match cr_ty:
#                 case TCallable([], res_ty, ans_in, ans_out):
#                     return ans_out
#                 case t:
#                     raise TypeError(f"Invoking reset with invalid argument {t}.")
#         case EShift(e):
#             ety = type_check_expr(ctx, e, gen_types)
#             match ety:
#                 case TCallable([TDelimCont(in_ty, out_ty)], ret_ty):
#                     # return ret_ty
#                     return in_ty
#                 case TCallable([TCallable([in_ty], out_ty)], ret_ty, ans_in, ans_out):
#                     # return ret_ty2
#                     return in_ty
#                 case TCallable([TCallable([], ret_ty)]):
#                     return ret_ty
#                 # case TCallable([TCallable([in_ty], ret_ty)]):
#                 #     return ret_ty
#                 case t:
#                     raise TypeError(f"Invoking shift with invalid argument {t}")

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


# Core HM for Answer Types
class TypeInferenceError(Exception):
    pass

class PriorityQueue():
    def __init__(self):
        self._queue = []
        self._index = 0
    

    def __bool__(self) -> bool:
        return not self._queue

    def push(self, item: Constraint):
        priority = 1 if isinstance(item, Eq) else 2
        heapq.heappush(self._queue, (priority, self._index, item))
        self._index +=1

    def pop(self):
        return heapq.heappop(self._queue)[-1]

def fresh_type_var():
    return Id.fresh("ty")

def ftv(t: Type) -> set[Id]:
    match t:
        case TVar(name):
            return {name}
        case TInt():
            return set()
        case TBool():
            return set()
        case TNone():
            return set()
        case TCallable(params, ret_ty):
            return {tys for param in params for tys in ftv(param)} | ftv(ret_ty)
        case TList(tl):
            return ftv(tl)
        case TTuple(ts):
            return {tys for t_el in ts for tys in ftv(t_el)}
        case _:
            raise TypeError(f"Wrong argument to ftv: {pretty_type(t)}")

def ftv_scheme(s: TypeScheme) -> set[Id]:
    return ftv(s.ty) - set(s.vars)

def ftv_ctx(atctx: ATCtx) -> set[Id]:
    result: set[Id] = set()
    
    for scheme in atctx.values():
        result |= ftv_scheme(scheme)
    
    return result

def apply(subst: ATSubst, ty: Type) -> Type:
    match ty:
        case TVar(x):
            if x in subst:
                return apply(subst, subst[x])
            return TVar(x)
        case TInt():
            return TInt()
        case TBool():
            return TBool()
        case TTuple(ts):
            ts_applied = IList([apply(subst, param) for param in ts])
            return TTuple(ts_applied)
        case TList(tl):
            return TList(apply(subst, tl))
        case TCallable(params, ret_ty, ans_in, ans_out):
            return TCallable(IList([apply(subst, param) for param in params]), apply(subst, ret_ty), apply(subst, ans_in), apply(subst, ans_out))

def apply_scheme(subst: ATSubst, scheme: TypeScheme) -> TypeScheme:
    filtered = {k: v for k,v in subst.items() if k not in scheme.vars}

    return TypeScheme(scheme.vars, apply(filtered, scheme.ty))

def apply_ctx(subst: ATSubst, atctx: ATCtx) -> ATCtx:
    return {x : apply_scheme(subst, scheme) for x, scheme in atctx.items()}

def apply_constraint(subst: ATSubst, constraint: Constraint) -> Constraint:
    match constraint:
        case Eq(lhs, rhs):
            return Eq(apply(subst, lhs), apply(subst, rhs))
        case Printable(ty):
            return Printable(apply(subst, ty))
        case Indexable(ty):
            return Indexable(apply(subst, ty))
        case IndexRead(container, index, index_ty, res_ty):
            return IndexRead(apply(subst, container), index, apply(subst, index_ty), apply(subst, res_ty))
        case IndexWrite(container, index_ty, res_ty):
            return IndexWrite(apply(subst, container), apply(subst, index_ty), apply(subst, res_ty))
        case AddCt(e1, e2, res_ty):
            return AddCt(apply(subst, e1), apply(subst, e2), apply(subst, res_ty))
        case IsCt(e1, e2):
            return IsCt(apply(subst, e1), apply(subst, e2))


def compose(s1: ATSubst, s2: ATSubst) -> ATSubst:
    result = {**{x: apply(s2, ty) for x, ty in s1.items()}, **s2}
    return result

def occurs(x: Id, ty: Type) -> bool:
    return x in ftv(ty)

def bind(name: Id, ty: Type) -> ATSubst:
    if ty == TVar(name):
        return {}

    if occurs(name, ty):
        raise TypeInferenceError(
            f"Occurs check failed: {name} occurs in {pretty_type(ty)}"
        )

    return {name: ty}

def unify(t1: Type, t2: Type) -> ATSubst:
    match (t1, t2):
        case (TVar(name), _):
            return bind(name, t2)
        case (_, TVar(name)):
            return bind(name, t1)
        case (TInt(), TInt()):
            return {}
        case (TBool(), TBool()):
            return {}
        case (TCallable(params1, ret_ty1), TCallable(params2, ret_ty2)):
            s1 = unify_all(IList([Eq(a, b) for a, b in zip(params1, params2)]))
            s2 = unify(apply(s1, ret_ty1), apply(s1, ret_ty2))
            return compose(s1, s2)
        case (TList(tl1), TList(tl2)):
            return unify(tl1, tl2)
        case _:
            raise TypeInferenceError(f"Cannot unify {t1} and {t2}")

def unify_all(eq_constraints: IList[Eq]) -> ATSubst:
    subst: ATSubst = {}

    for eq in eq_constraints:
        s = unify(apply(subst, eq.lhs), apply(subst, eq.rhs))
        subst = compose(subst, s)

    return subst


def resolve_constraints(constraints: IList[Constraint]):
    work_queue = PriorityQueue()
    subst: ATSubst = {}

    for constr in constraints:
        work_queue.push(constr)

    while work_queue:
        constr = work_queue.pop()
        constr = apply_constraint(subst, constr)

        match constr:
            case Eq(lhs, rhs):
                s = unify(lhs, rhs)
                subst = compose(subst, s)


# def simplify(subst: ATSubst, constraint: Constraint) -> 

# def resolve_class_constraint(subst: ATSubst, res_constraint: ClassConstraint) -> IList[Constraint]:
#     constr = apply_constraint(subst, constr)
#     match constr:
#         case Printable(ty):
#             match ty:
#                 case TVar(x):
#                     return ilist(constr)
#                 case TInt() | TList():
#                     return ilist()
#                 case _:
#                     raise TypeError("Not printable")



def check_predicates(subst: ATSubst, predicates: IList[ClassConstraint]):
    for predicate in predicates:
        ty = apply(subst, predicate.ty)

        match predicate:
            case Printable():
                if not isinstance(ty, (TInt, TList)):
                    raise TypeError(f"Type {pretty_type(ty)} is not printable")
            case Indexable():
                if not isinstance(ty, (TTuple, TList)):
                    raise TypeError(f"Type {pretty_type(ty)} is not indexable")



def instantiate(scheme: TypeScheme) -> Type:
    subst: ATSubst = {}

    for name in scheme.vars:
        subst[name] = fresh_type_var()

    return apply(subst, scheme.ty)

def generalize(env: ATCtx, ty: Type) -> TypeScheme:
    vars = sorted(
        ftv(ty) - ftv_ctx(env)
    )

    return TypeScheme(vars, ty)

def test_tc():
    csts = ilist(
        Eq(TVar(Id("a1")), TVar(Id("a2"))),
        Eq(TVar(Id("b1")), TVar(Id("b2"))),
        Eq(TVar(Id("c2")), TVar(Id("b1"))),
        Eq(TVar(Id("c3")), TVar(Id("c2"))),
        Eq(TVar(Id("a1")), TVar(Id("b4"))),
        Eq(TVar(Id("b4")), TVar(Id("b2"))),
        Eq(TVar(Id("alph1")), TVar(Id("a2"))),
        Eq(TVar(Id("alph2")), TVar(Id("b2")))
        )

    tst: ATCtx = {""}
    res: ATSubst = unify_all(csts)
    for r in res.items():
        print(f"{r[0]}: {r[1]}")
    print(f"f: {apply(res, TVar(Id("alph1")))} -> {apply(res, TVar(Id("alph1")))}")