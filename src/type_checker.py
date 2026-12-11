from dataclasses import dataclass, field
import heapq
from collections import deque

from ast_1_python import *
from util.immutable_list import IList, ilist
from identifier import Id

# Error Type

@dataclass
class TypeError(Exception):
    msg: str

# Constraint Types

@dataclass(kw_only = True)
class Constraint:
    """
    Base class for constraints.

    Attributes:
        source: stack of (sub-)expressions that led to the constraint
    """
    source: IList[Stmt | Expr] = field(default=ilist(), repr=False)

@dataclass
class CheckResult:
    """
    Return class during constraint generation.

    Attributes:
        ty: expected type of expression
        ans_in: expected input answer type
        ans_out: expected output answer type
        constraints: list of generated constraints for the expression
    """
    ty: Type
    ans_in: Type
    ans_out: Type
    constraints: IList[Constraint]

@dataclass
class ClassConstraint(Constraint):
    """ Base class for class constraints. """
    pass

@dataclass
class Eq(Constraint):
    """ Equality constraint class. """
    lhs: Type
    rhs: Type

    def __str__(self):
        return f"Eq({self.lhs}: {self.rhs})"

@dataclass
class Printable(ClassConstraint):
    """ 
    Constraint whether a type is printable. 

    Attributes:
        ty: type to check constraint on
        src_stmt: source SPrint node to mark with the input type(int or list), which gets split in separate nodes during resolve pass
    """
    ty: Type
    src_stmt: SPrint

    def __str__(self):
        return f"Printable({self.ty})"

@dataclass
class Indexable(ClassConstraint):
    """ Constraint whether a type is indexable. """
    ty: Type

    def __str__(self):
        return f"Indexable({self.ty})"

@dataclass
class IndexRead(ClassConstraint):
    """
    Helper constraint to solve the reading of an index.
    
    Attributes:
        container: type of container; has to resolve to tuple or list
        index_e: integer index that gets filled and checked when the container is a tuple
        index_ty: type of the index when container is a list; has to resolve to integer
        res_ty: type of the indexed object
        src_expr: source EObjectAccess node to mark with the input type(tuple or list), which gets split in separate nodes during resolve pass
    """
    container: Type
    index_e: int | None
    index_ty: Type
    res_ty: Type
    src_expr: EObjectAccess

@dataclass
class IndexWrite(ClassConstraint):
    """
    Helper constraint to solve the writing to an index.

    Attributes:
        container: type of container; has to resolve to list
        index_ty: type of index: has to resolve to integer
        res_ty: type of indexed object
    """
    container: Type
    index_ty: Type
    res_ty: Type

@dataclass
class AddCt(ClassConstraint):
    """
    Helper constraint to check addition on integers or lists. 

    Attributes:
        e1: type of lhs expression
        index_ty: type of rhs expression
        res_ty: type of the result
        src_expr: source EOp2 node to mark with the input type(int or list), which gets split in separate nodes during resolve pass
    """
    e1: Type
    e2: Type
    res_ty: Type
    src_expr: EOp2

@dataclass
class IsCt(ClassConstraint):
    """ Helper class to check `is` operator on tuples. """
    e1: Type
    e2: Type

@dataclass
class FieldRead(ClassConstraint):
    """
    Helper constraint for reading class fields. 

    Attributes:
        container: type of container object
        field: field name
        res_ty: type of the result
        src_expr: source EField node to mark with the index of the field in the class
    """
    container: Type
    field: Id
    res_ty: Type
    src_expr: EField

@dataclass
class FunctionCall(ClassConstraint):
    """
    Helper constraint for function calls.

    Attributes:
        f: CheckResult of called expression required to access the inner answer types (i.e. in expressions as x[i]())
        fin_ans_in: final input answer type after call
        fin_ans_out: final output answer type after call
        es: CheckResults of the arguments
        res_ty: type of result
        gen_types: input/output types in case expression called is a generator
    """
    f: CheckResult
    fin_ans_in: Type
    fin_ans_out: Type
    es: IList[CheckResult]
    res_ty: Type
    gen_types: tuple[Type, Type]

# Typing context

class TCtx:
    """ Wrapper class for type context that forms a stack on copying. """
    def __init__(self, parent=None):
        self._data = {}
        self._parent = parent

    def __getitem__(self, key):
        if key in self._data:
            return self._data[key]
        if self._parent is not None:
            return self._parent[key]
        raise KeyError(key)

    def __setitem__(self, key, value):
        self._data[key] = value

    def copy(self):
        return TCtx(parent=self)

    def __contains__(self, key):
        if key in self._data:
            return True
        if self._parent is not None:
            return key in self._parent
        return False

    def __delitem__(self, key):
        if key in self._data:
            del self._data[key]
        else:
            raise KeyError(key)

# Substitution type 
type TSubst = dict[Id, Type]

# Type Checking

def type_check(p: Program) -> None:
    """ Entry function of the typechecker. """
    match p:
        case Program(body):
            ctx: TCtx = dict()
            for d in body:
                match d:
                    case DFun():
                        type_declare_def(ctx, d)
            main_body = ilist()
            for s in body:
                match s:
                    case SClass():
                        type_declare_class(ctx, s)
                    case DFun():
                        type_check_def(ctx, s)
                    case _:
                        main_body += ilist(s)
            main_fun = DFun(Id("___main___"), ilist(), TInt(), main_body + ilist(SReturn(EConst(0))))
            type_declare_def(ctx, main_fun)
            type_check_def(ctx, main_fun)

def type_declare_def(ctx: TCtx, d: Decl) -> None:
    """ Initialize functions in type context. """
    match d:
        case DFun(funcvar, parameters, result_type, _):
            ftype = TCallable(IList([ty for (_, ty) in parameters]), result_type, TVar(fresh_type_var()), TVar(fresh_type_var()))
            if funcvar in ctx:
                raise TypeError(f"Function {funcvar} defined twice")
            ctx[funcvar] = ftype

def type_declare_class(ctx: TCtx, c: SClass) -> None:
    """ Initialize classes in type context. """
    match c:
        case SClass(name, fields):
            if name in ctx:
                raise TypeError(f"Dataclass {name} defined twice")
            ctx[name] = TCallable(IList([t for _, t in fields]), TClass(name), TVar(fresh_type_var()), TVar(fresh_type_var()))
            ctx[Id(f"{name}@type")] = TClass(name, fields)

def type_check_def(ctx: TCtx, d: Decl) -> None:
    """ Typecheck body of declaration. """
    match d:
        case DFun(funcvar, parameters, result_type, body):
            type_well_formed(ctx, result_type)
            types_well_formed(ctx, IList([t for _, t in parameters]))
            is_generator = isinstance(result_type, TGenerator)

            # result_type is TGenerator(in_ty, out_ty) in case its a generator
            gen_types = (result_type.in_ty, result_type.out_ty) if is_generator else None
            local_ctx = ctx.copy()
            local_ctx.update(parameters)
            local_ctx[Id('@ret')] = result_type.out_ty if is_generator else result_type
            local_ctx[Id("@ans_in")] = local_ctx[funcvar].ans_in
            local_ctx[Id("@ans_out")] = local_ctx[funcvar].ans_out

            success, constraints, ans_out = type_check_stmts(local_ctx, body, gen_types, local_ctx[Id("@ans_in")])
            if not success:
                raise TypeError(f"Function {funcvar} does not return {result_type} on all paths")
            constraints += ilist(Eq(ans_out, local_ctx[Id("@ans_out")]))
            # attempt to solve the constraints and get the corresponding substitution; call throws exception if unsuccessful
            subst = resolve_constraints(constraints, local_ctx)

            apply_ctx(subst, local_ctx)
            # apply the resulting substitution to the global context to update the function's answer types
            apply_ctx(subst, ctx)
            if is_generator:
                result_type.ans_in = local_ctx[Id("@ans_in")]
                result_type.ans_out = local_ctx[Id("@ans_out")]
                ctx[funcvar].ans_in = TVar(fresh_type_var())
                ctx[funcvar].ans_out = TVar(fresh_type_var())
            else:
                ctx[funcvar].ans_in = local_ctx[Id("@ans_in")]
                ctx[funcvar].ans_out = local_ctx[Id("@ans_out")]

def type_check_stmts(ctx: TCtx, ss: IList[Stmt], gen_types: tuple[Type, Type], ans_in: Type) -> tuple[bool, IList[Constraint], Type]:
    """
    Generates constraints for a givent sequence of statements.

    Parameters:
        ctx: type context
        ss: statement sequence
        gen_types: generator types to be passed down the callchain
        ans_in: the starting answer type
    
    Returns:
        val1 (bool): whether the sequence ends in a return statement
        val2 (IList[Constraint]): generated constraints of each statement
        val3 (Type): the output answer type
    """

    if not ss:
        return False, ilist(), TVar(fresh_type_var())

    (end, cr_i) = type_check_stmt(ctx, ss[0], gen_types)
    # input answer type of first statement has to be equal to the given answer type of the whole sequence
    constraints = ilist(Eq(ans_in, cr_i.ans_in)) + cr_i.constraints
    if end:
        return (True, constraints, cr_i.ans_out)
    
    # loop through remaining stmts generating constraints of Eq(prev.ans_out, next.ans_in)
    for s in ss[1:]:
        (end, cr_j) = type_check_stmt(ctx, s, gen_types)
        constraints += cr_j.constraints + ilist(Eq(cr_i.ans_out, cr_j.ans_in))
        cr_i = cr_j
        if end:
            return (True, constraints, cr_i.ans_out)

    return (False, constraints, cr_i.ans_out)

def type_check_stmt(ctx: TCtx, s: Stmt, gen_types: tuple[Type, Type]) -> tuple[bool, CheckResult]:
    """
    Generates constraints of a given statement.

    Parameters:
        ctx: type context
        s: statement
        gen_types: generator types to be passed down
    
    Returns:
        val1 (bool): whether statement returned or not
        val2 (CheckResult): CheckResult of statement
    """
    match s:
        case SExpr(e):
            cr = type_check_expr(ctx, e, gen_types)
            add_src(cr.constraints, s)
            return (False, cr)
        case SPrint(e):
            cr = type_check_expr(ctx, e, gen_types)
            # add Printable constraint on the resulting type
            cr.constraints += ilist(Printable(cr.ty, s))
            add_src(cr.constraints, s)
            return (False, cr)
        case SAssign(LId(x), t, e):
            cr = type_check_expr(ctx, e, gen_types)
            if t is not None:
                type_well_formed(ctx, t)
                if x not in ctx:
                    ctx[x] = TVar(fresh_type_var())
                cr.constraints += ilist(Eq(cr.ty, ctx[x]), Eq(cr.ty, t))
            else:
                if x not in ctx:
                    ctx[x] = TVar(fresh_type_var())
                cr.constraints += ilist(Eq(cr.ty, ctx[x]))
            add_src(cr.constraints, s)
            return False, cr
        case SAssign(LSubscript(x, offset), None, e):
            cr_x = type_check_expr(ctx, x, gen_types)
            cr_offset = type_check_expr(ctx, offset, gen_types)
            cr_e = type_check_expr(ctx, e, gen_types)
            constraints = cr_x.constraints + cr_offset.constraints + cr_e.constraints + ilist(
                Eq(cr_offset.ty, TInt()),
                IndexWrite(cr_x.ty, cr_offset.ty, cr_e.ty)
                )
            add_src(constraints, s)
            return False, CheckResult(TNone(), cr_x.ans_in, cr_offset.ans_out, constraints)
        case SIf(test, body, orelse):
            cr_ttest = type_check_expr(ctx, test, gen_types)
            constraints = cr_ttest.constraints + ilist(Eq(cr_ttest.ty, TBool()))

            ctx_body = ctx.copy()
            ctx_orelse = ctx.copy()
            ans_in_body = TVar(fresh_type_var())
            ans_in_orelse = TVar(fresh_type_var())
            end_body, rt_body, body_ans_out = type_check_stmts(ctx_body, body, gen_types, ans_in_body)
            end_orelse, rt_orelse, orelse_ans_out = type_check_stmts(ctx_orelse, orelse, gen_types, ans_in_orelse)

            constraints += rt_body + rt_orelse + ilist(
                Eq(cr_ttest.ans_in, body_ans_out),
                Eq(cr_ttest.ans_in, orelse_ans_out),
                Eq(ans_in_body, ans_in_orelse),
                Eq(body_ans_out, orelse_ans_out))
            add_src(constraints, s)
            return end_body and end_orelse, CheckResult(body_ans_out, ans_in_body, cr_ttest.ans_out, constraints)
        case SWhile(test, body):
            cr_ttest = type_check_expr(ctx, test, gen_types)
            constraints = cr_ttest.constraints + ilist(Eq(cr_ttest.ty, TBool()))

            ctx_body = ctx.copy()
            ans_in = TVar(fresh_type_var())
            rt_body = type_check_stmts(ctx_body, body, gen_types, ans_in)

            constraints += rt_body[1] + ilist(Eq(cr_ttest.ans_in, rt_body[2]))
            add_src(constraints, s)
            return False, CheckResult(TNone(), ans_in, cr_ttest.ans_out, constraints)
        case SClass():
            # locally defined class are handled the same way as toplevel classes
            # no shadowing allowed (aligning with mypy and pylance)
            type_declare_class(ctx, s)
            ans_ty = TVar(fresh_type_var())
            return False, CheckResult(TNone(), ans_ty, ans_ty, ilist())
        case SReturn(e):
            if Id('@ret') not in ctx:
                raise TypeError(f"Unexpected return statement {s} on top-level of the program.")
            cr = type_check_expr(ctx, e, gen_types)
            cr.constraints += ilist(Eq(cr.ty, ctx[Id('@ret')]))
            add_src(cr.constraints, s)
            return True, cr

def type_check_expr(ctx: TCtx, e: Expr, gen_types: tuple[Type, Type]) -> CheckResult:
    """
    Generates constraints of a given expression.

    Parameters:
        ctx: type context
        e: expression
        gen_types: generator types to be passed down
    
    Returns:
        val1 (CheckResult): CheckResult of expression
    """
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
        case EOp1(op, e_op):
            cr = type_check_expr(ctx, e_op, gen_types)
            match op:
                case "-":
                    constraints = cr.constraints + ilist(Eq(cr.ty, TInt()))
                    add_src(constraints, e)
                    return CheckResult(TInt(), cr.ans_in, cr.ans_out, constraints)
                case "not":
                    constraints = cr.constraints + ilist(Eq(cr.ty, TBool()))
                    add_src(constraints, e)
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
                    constraints += ilist(AddCt(cr1.ty, cr2.ty, res_ty, e))
                    add_src(constraints, e)
                    return CheckResult(res_ty, ans_in, ans_out, constraints)
                case "-":
                    constraints += ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()))
                    add_src(constraints, e)
                    return CheckResult(TInt(), ans_in, ans_out, constraints)
                case "==" | "!=":
                    constraints += ilist(Eq(cr1.ty, cr2.ty))
                    add_src(constraints, e)
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "<=" | "<" | ">" | ">=":
                    constraints += ilist(Eq(cr1.ty, TInt()), Eq(cr2.ty, TInt()))
                    add_src(constraints, e)
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "and" | "or":
                    constraints += ilist(Eq(cr1.ty, TBool()), Eq(cr2.ty, TBool()))
                    add_src(constraints, e)
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
                case "is":
                    constraints += ilist(IsCt(cr1.ty, cr2.ty))
                    add_src(constraints, e)
                    return CheckResult(TBool(), ans_in, ans_out, constraints)
        case EInput():
            ans_ty = TVar(fresh_type_var())
            return CheckResult(TInt(), ans_ty, ans_ty, ilist())
        case ECall(f, es, _):
            cr_f = type_check_expr(ctx, f, gen_types)
            constraints = cr_f.constraints
            cr_es = ilist()
            for e in es:
                cr_e = type_check_expr(ctx, e, gen_types)
                constraints += cr_e.constraints
                cr_es += ilist(cr_e)
            res_ty = TVar(fresh_type_var())
            ans_in = TVar(fresh_type_var())
            ans_out = TVar(fresh_type_var())
            constraints += ilist(FunctionCall(cr_f, ans_in, ans_out, cr_es, res_ty, gen_types))
            add_src(constraints, e)
            res = CheckResult(res_ty, ans_in, ans_out, constraints)
            return res
        case EIf(test, body, orelse):
            crtest = type_check_expr(ctx, test, gen_types)
            crbody = type_check_expr(ctx, body, gen_types)
            crorelse = type_check_expr(ctx, orelse, gen_types)
            constraints = crtest.constraints + crbody.constraints + crorelse.constraints + ilist(
                Eq(crtest.ty, TBool()),
                Eq(crbody.ty, crorelse.ty),
                Eq(crbody.ans_in, crorelse.ans_in),
                Eq(crbody.ans_out, crorelse.ans_out),
                Eq(crtest.ans_in, crbody.ans_out))
            add_src(constraints, e)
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
            add_src(constraints, e)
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
                constraints += cre_j.constraints + ilist(Eq(cre_i.ans_in, cre_j.ans_out), Eq(list_ty, cre_j.ty))
                cre_i = cre_j
            final_ans_in = cre_i.ans_in
            add_src(constraints, e)
            return CheckResult(TList(list_ty), final_ans_in, final_ans_out, constraints)
        case EObjectAccess(et, i_e, _):
            cr_e = type_check_expr(ctx, et, gen_types)
            cr_ie = type_check_expr(ctx, i_e, gen_types)
            res_ty = TVar(fresh_type_var())
            index = i_e.value if isinstance(i_e, EConst) else None
            constraints = cr_e.constraints + cr_ie.constraints + ilist(
                IndexRead(cr_e.ty, index, cr_ie.ty, res_ty, e),
                Eq(cr_ie.ans_out, cr_e.ans_in))
            add_src(constraints, e)
            return CheckResult(res_ty, cr_ie.ans_in, cr_e.ans_out, constraints)
        case ETupleLen(e_tup):
            cr = type_check_expr(ctx, e_tup, gen_types)
            constraints = cr.constraints + ilist(Indexable(cr.ty))
            add_src(constraints, e)
            return CheckResult(TInt(), cr.ans_in, cr.ans_out, constraints)
        case ELambda(params, body):
            ans_ty = TVar(fresh_type_var())
            new_ctx = ctx.copy()
            new_ctx.update({param: TVar(fresh_type_var()) for param in params})
            cr_b = type_check_expr(new_ctx, body, gen_types)
            params_out = IList([new_ctx[param] for param in params])
            add_src(cr_b.constraints, e)
            res = CheckResult(TCallable(params_out, cr_b.ty, cr_b.ans_in, cr_b.ans_out), ans_ty, ans_ty, cr_b.constraints)
            return res
        case EField(f, field):
            cr_f = type_check_expr(ctx, f, gen_types)
            res_ty = TVar(fresh_type_var())
            constraints = cr_f.constraints + ilist(FieldRead(cr_f.ty, field, res_ty, e))
            add_src(constraints, e)
            return CheckResult(res_ty, cr_f.ans_in, cr_f.ans_out, constraints)
        case ECallCC(f):
            cr_f = type_check_expr(ctx, f, gen_types)
            k_in_ty = TVar(fresh_type_var())
            k_out_ty = TVar(fresh_type_var())
            k_ans_in = TVar(fresh_type_var())
            k_ans_out = TVar(fresh_type_var())
            k_ty = TCallable(IList([k_in_ty]), k_out_ty, k_ans_in, k_ans_out)
            f_in_ty = TVar(fresh_type_var())
            f_out_ty = TVar(fresh_type_var())
            f_ans_in = TVar(fresh_type_var())
            f_ans_out = TVar(fresh_type_var())
            f_ty = TCallable(IList([k_ty]), f_out_ty, f_ans_in, f_ans_out)
            constraints = cr_f.constraints + ilist(
                Eq(f_ty, cr_f.ty),
                Eq(k_in_ty, f_out_ty),
            )
            add_src(constraints, e)
            return CheckResult(f_out_ty, f_ans_in, f_ans_out, constraints)
        case EYield(e_yield):
            if gen_types is None:
                raise TypeError(f"Invoking yield in a non-generator function.")
            cr_e = type_check_expr(ctx, e_yield, gen_types)
            res_ty = TVar(fresh_type_var())
            constraints = cr_e.constraints + ilist(
                Eq(cr_e.ty, gen_types[1]),
                Eq(res_ty, gen_types[0]))
            add_src(constraints, e)
            return CheckResult(res_ty, cr_e.ans_in, cr_e.ans_out, constraints)
        case EReset(f):
            cr_f = type_check_expr(ctx, f, gen_types)
            res_ty = TVar(fresh_type_var())
            f_ans_in = TVar(fresh_type_var())
            f_ans_out = TVar(fresh_type_var())
            ans_out = TVar(fresh_type_var())
            constraints = cr_f.constraints + ilist(
                Eq(cr_f.ty, TCallable(ilist(), res_ty, f_ans_in, f_ans_out)),
                Eq(f_ans_in, res_ty))
            add_src(constraints, e)
            return CheckResult(f_ans_out, ans_out, ans_out, constraints)
        case EShift(f):
            cr_f = type_check_expr(ctx, f, gen_types)
            k_param_ty  = TVar(fresh_type_var())
            k_res_ty = TVar(fresh_type_var())
            k_ans_ty = TVar(fresh_type_var())
            k_ty = TCallable(ilist(k_param_ty), k_res_ty, k_ans_ty, k_ans_ty)
            f_param_tys = ilist(k_ty)
            f_res_ty = TVar(fresh_type_var())
            f_ans_in = TVar(fresh_type_var())
            f_ans_out = TVar(fresh_type_var())
            f_ty = TCallable(f_param_tys, f_res_ty, f_ans_in, f_ans_out)
            constraints = cr_f.constraints + ilist(
                Eq(cr_f.ty, f_ty),
                Eq(f_ans_out, f_res_ty)
            )
            add_src(constraints, e)
            return CheckResult(k_param_ty, k_res_ty, f_ans_out, constraints)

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

def add_src(constraints: IList[Constraint], src: Expr | Stmt):
    for constr in constraints:
        constr.source += ilist(src)

# Constraint Solver

class TypeInferenceError(Exception):
    pass

@dataclass
class ConstraintSolved:
    subst: TSubst

@dataclass
class ConstraintReduced:
    constraints: IList[Constraint]

@dataclass
class ConstraintStuck:
    constraints: IList[Constraint]

@dataclass
class ConstraintError:
    constraint: Constraint
    error: str

type ConstraintResult = ConstraintSolved | ConstraintReduced | ConstraintStuck | ConstraintError

def fresh_type_var():
    return Id.fresh("ty")

def ftv(t: Type, constraint: Constraint) -> set[Id]:
    match t:
        case TVar(name):
            return {name}
        case TInt():
            return set()
        case TBool():
            return set()
        case TNone():
            return set()
        case TCallable(params, ret_ty, ans_in, ans_out):
            return {tys for param in params for tys in ftv(param, constraint)} | ftv(ret_ty, constraint) | ftv(ans_in, constraint) | ftv(ans_out, constraint)
        case TList(tl):
            return ftv(tl, constraint)
        case TTuple(ts):
            return {tys for t_el in ts for tys in ftv(t_el, constraint)}
        case TClass(_, fields):
            return set()
        case TGenerator(in_ty, out_ty, ans_in, ans_out):
            return ftv(in_ty, constraint) | ftv(out_ty, constraint) | ftv(ans_in, constraint) | ftv(ans_out, constraint)
        case _:
            raise TypeError(f"Wrong argument to ftv: {t} in {constraint}")

def apply(subst: TSubst, ty: Type) -> Type:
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
        case TClass(x, fields):
            return TClass(x, fields)
        case TGenerator(in_ty, out_ty, ans_in, ans_out):
            return TGenerator(apply(subst, in_ty), apply(subst, out_ty), apply(subst, ans_in), apply(subst, ans_out))
        case TCallable(params, ret_ty, ans_in, ans_out):
            return TCallable(IList([apply(subst, param) for param in params]), apply(subst, ret_ty), apply(subst, ans_in), apply(subst, ans_out))

def apply_ctx(subst: TSubst, ctx: TCtx) -> TCtx:
    for x, t in ctx.items():
        ctx[x] = apply(subst, t)

def apply_constraint(subst: TSubst, constraint: Constraint) -> Constraint:
    match constraint:
        case Eq(lhs, rhs, source=src):
            return Eq(apply(subst, lhs), apply(subst, rhs), source=src)
        case Printable(ty, src_stmt, source=src):
            return Printable(apply(subst, ty), src_stmt, source=src)
        case Indexable(ty, source=src):
            return Indexable(apply(subst, ty), source=src)
        case IndexRead(container, index, index_ty, res_ty, src_expr, source=src):
            return IndexRead(apply(subst, container), index, apply(subst, index_ty), apply(subst, res_ty), src_expr, source=src)
        case IndexWrite(container, index_ty, res_ty, source=src):
            return IndexWrite(apply(subst, container), apply(subst, index_ty), apply(subst, res_ty), source=src)
        case AddCt(e1, e2, res_ty, src_expr, source=src):
            return AddCt(apply(subst, e1), apply(subst, e2), apply(subst, res_ty), src_expr, source=src)
        case IsCt(e1, e2, source=src):
            return IsCt(apply(subst, e1), apply(subst, e2), source=src)
        case FunctionCall(f, fin_ans_in, fin_ans_out, es, res_ty, gen_types, source=src):
            sub_f = apply_cr(subst, f)
            sub_fin_ans_in = apply(subst, fin_ans_in)
            sub_fin_ans_out = apply(subst, fin_ans_out)
            sub_es = IList([apply_cr(subst, e) for e in es])
            sub_res_ty = apply(subst, res_ty)
            return FunctionCall(sub_f, sub_fin_ans_in, sub_fin_ans_out, sub_es, sub_res_ty, gen_types, source=src)
        case FieldRead(container, field, res_ty, src_expr):
            return FieldRead(apply(subst, container), field, apply(subst, res_ty), src_expr)

def apply_cr(subst: TSubst, cr: CheckResult) -> CheckResult:
    return CheckResult(apply(subst, cr.ty), apply(subst, cr.ans_in), apply(subst, cr.ans_out), cr.constraints)

def compose(s1: TSubst, s2: TSubst) -> TSubst:
    result = {**{x: apply(s2, ty) for x, ty in s1.items()}, **s2}
    return result

def bind(name: Id, ty: Type, constraint: Constraint) -> TSubst:
    if ty == TVar(name):
        return {}

    if name in ftv(ty, constraint):
        raise TypeInferenceError(f"Occurs check failed: {name} occurs in {pretty_type(ty)}")

    return {name: ty}

def unify(t1: Type, t2: Type, constraint: Constraint, ctx: TCtx) -> ConstraintResult:
    match (t1, t2):
        case (TVar(name), _):
            return ConstraintSolved(bind(name, t2, constraint))
        case (_, TVar(name)):
            return ConstraintSolved(bind(name, t1, constraint))
        case (TInt(), TInt()):
            return ConstraintSolved({})
        case (TBool(), TBool()):
            return ConstraintSolved({})
        case (TCallable(params1, ret_ty1, ans_in1, ans_out1), TCallable(params2, ret_ty2, ans_in2, ans_out2)):
            constraints = IList([Eq(a, b) for a, b in zip(params1, params2)]) + ilist(
                Eq(ret_ty1, ret_ty2),
                Eq(ans_in1, ans_in2),
                Eq(ans_out1, ans_out2))
            return ConstraintReduced(constraints)
        case (TList(tl1), TList(tl2)):
            return unify(tl1, tl2, constraint, ctx)
        case (TTuple(ts1), TTuple(ts2)):
            if len(ts1) != len(ts2):
                return ConstraintError(constraint, f"Cannot unify tuples of different lengths {t1} and {t2}")
            constraints = IList([Eq(t1, t2) for t1, t2 in zip(ts1, ts2)])
            return ConstraintReduced(constraints)
        case (TClass(name1, _), TClass(name2, _)):
            fields1 = ctx[Id(f"{name1}@type")]._fields
            fields2 = ctx[Id(f"{name2}@type")]._fields
            if len(fields1) != len(fields2):
                return ConstraintError(constraint, f"Cannot unify classes of different lengths {t1} and {t2}")
            constraints = IList([Eq(field1[1], field2[1]) for field1, field2 in zip(fields1, fields2)])
            return ConstraintReduced(constraints)
        case (TGenerator(in_ty1, out_ty1, ans_in1, ans_out1), TGenerator(in_ty2, out_ty2, ans_in2, ans_out2)):
            constraints = ilist(Eq(in_ty1, in_ty2), Eq(out_ty1, out_ty2), Eq(ans_in1, ans_in2), Eq(ans_out1, ans_out2))
            return ConstraintReduced(constraints)
        case _:
            return ConstraintError(constraint, f"Cannot unify {t1} and {t2}")

def resolve_constraint(constraint: Constraint, ctx: TCtx) -> ConstraintResult:
    match constraint:
        case Eq(lhs, rhs):
            return unify(lhs, rhs, constraint, ctx)
        case _:
            return resolve_class_constraint(constraint, ctx)

def resolve_constraints(constraints: IList[Constraint], ctx: TCtx) -> TSubst:
    work_queue = deque(constraints)
    subst: TSubst = {}
    fuel = len(work_queue)
    errors: IList[ConstraintError] = ilist()

    while fuel > 0:
        constr = work_queue.popleft()
        constr = apply_constraint(subst, constr)
        constr_res = resolve_constraint(constr, ctx)
        match constr_res:
            case ConstraintSolved(r_subst):
                subst = compose(subst, r_subst)
                fuel = len(work_queue)
            case ConstraintReduced(constraints):
                work_queue.extend(constraints)
                fuel = len(work_queue)
            case ConstraintStuck(constraints):
                work_queue.extend(constraints)
                fuel -= 1
            case ConstraintError():
                errors += ilist(constr_res)
                fuel -= 1

    if errors:
        print_errors(errors)
        raise TypeError("Quitting.")
    if fuel == 0 and work_queue:
        print("Failed to solve all constraints.")
        for constraint in work_queue:
            print(f"{constraint}: {constraint.source}")
        raise TypeError("Quitting.")
    return subst

def resolve_class_constraint(res_constraint: ClassConstraint, ctx: TCtx) -> ConstraintResult:
    match res_constraint:
        case Printable(ty):
            match ty:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TInt():
                    res_constraint.src_stmt.ty = TInt()
                    return ConstraintSolved({})
                case TList():
                    res_constraint.src_stmt.ty = TList(None)
                    return ConstraintSolved({})
                case _:
                    return ConstraintError(res_constraint, f"Type {pretty_type(ty)} is not printable.")
        case Indexable(ty):
            match ty:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TTuple() | TList():
                    return ConstraintSolved({})
                case _:
                    return ConstraintError(res_constraint, f"Type {pretty_type(ty)} is not indexable.")
        case IndexRead(container, index_e, index_ty, res_ty, src_expr):
            match container:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TTuple(ts):
                    if index_e is None:
                        return ConstraintError(res_constraint, "Tuple index must be int constant.")
                    if index_e < 0 or index_e >= len(ts):
                        src_expr.obj_ty = ObjectType.TUPLE
                        return ConstraintError(res_constraint, "Tuple index out of range.")
                    return ConstraintReduced(ilist(Eq(ts[index_e], res_ty)))
                case TList(t_el):
                    src_expr.obj_ty = ObjectType.LIST
                    return ConstraintReduced(ilist(Eq(index_ty, TInt()), Eq(t_el, res_ty)))
                case _:
                    return ConstraintError(res_constraint, f"Type {pretty_type(container)} is not indexable")
        case IndexWrite(container, index_ty, res_ty):
            match container:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TTuple():
                    return ConstraintError(res_constraint, "Cannot modify tuple element.")
                case TList(t_el):
                    return ConstraintReduced(ilist(Eq(index_ty, TInt()), Eq(t_el, res_ty)))
                case _:
                    return ConstraintError(res_constraint, f"Type {pretty_type(container)} not indexable.")
        case AddCt(e1, e2, res_ty):
            match e1, e2:
                case (TVar(_), TVar(_)):
                    return ConstraintStuck(ilist(res_constraint))
                case (TInt(), TInt()):
                    res_constraint.src_expr.op = "+"
                    return ConstraintReduced(ilist(Eq(res_ty, TInt())))
                case (TInt(), _):
                    res_constraint.src_expr.op = "+"
                    return ConstraintReduced(ilist(Eq(res_ty, TInt()), Eq(e2, TInt())))
                case (_, TInt()):
                    res_constraint.src_expr.op = "+"
                    return ConstraintReduced(ilist(Eq(res_ty, TInt()), Eq(e1, TInt())))
                case (TList(t_el1), TList(t_el2)):
                    res_constraint.src_expr.op = "list_add"
                    return ConstraintReduced(ilist(Eq(t_el1, t_el2), Eq(TList(t_el1), res_ty)))
                case (TList(t_el1), _):
                    res_constraint.src_expr.op = "list_add"
                    return ConstraintReduced(ilist(Eq(TList(t_el1), res_ty), Eq(e2, TList(t_el1))))
                case (_, TList(t_el2)):
                    res_constraint.src_expr.op = "list_add"
                    return ConstraintReduced(ilist(Eq(TList(t_el2), res_ty), Eq(e1, TList(t_el2))))
                case _:
                    return ConstraintError(res_constraint, f"Types {pretty_type(e1)} and {pretty_type(e2)} are not compatible for addition")
        case IsCt(e1, e2):
            match (e1, e2):
                case (TVar(_), _) | (_, TVar(_)):
                    return ConstraintStuck(ilist(res_constraint))
                case (TTuple(_), TTuple(_)) | (TList(_), TList()):
                    return ConstraintSolved({})
                case _:
                    return ConstraintError(res_constraint, f"Is operator not compatible with types {pretty_type(e1)} and {pretty_type(e2)}")
        case FunctionCall(CheckResult(f_ty, ans_in, ans_out, _), fin_ans_in, fin_ans_out, es, res_ty):
            match f_ty:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TCallable(param_tys, ret_ty, f_ans_in, f_ans_out):
                    if len(es) != len(param_tys):
                        return ConstraintError(res_constraint, f"Function call argument mismatch in {f_ty}")
                    if len(es) == 0:
                        constraints = ilist(
                            Eq(res_ty, ret_ty),
                            Eq(fin_ans_in, f_ans_in),
                            Eq(fin_ans_out, ans_out)
                        )
                        return ConstraintReduced(constraints)
                    args = list(zip(es, param_tys))
                    prev = args[-1]
                    constraints = ilist(Eq(prev[0].ty, prev[1]), Eq(prev[0].ans_out, ans_in))
                    for curr in args[-2:]:
                        constraints += ilist(Eq(curr[0].ty, curr[1]), Eq(curr[0].ans_out, prev[0].ans_in))
                        prev = curr
                    constraints += ilist(
                        Eq(prev[0].ans_in, f_ans_out),
                        Eq(fin_ans_in, f_ans_in),
                        Eq(fin_ans_out, ans_out),
                        Eq(res_ty, ret_ty)
                    )
                    return ConstraintReduced(constraints)
                case TGenerator(in_ty, out_ty, g_ans_in, _):
                    if len(es) != 1:
                        return ConstraintError(res_constraint, "Calling generator with wrong number of arguments.")
                    arg = es[0]
                    constraints = ilist(
                        Eq(in_ty, arg.ty),
                        Eq(res_ty, out_ty),
                        Eq(fin_ans_in, g_ans_in),
                        Eq(fin_ans_out, ans_out)
                    )
                    return ConstraintReduced(constraints)
        case FieldRead(container, field, res_ty, src_expr):
            match container:
                case TVar(_):
                    return ConstraintStuck(ilist(res_constraint))
                case TClass(name, fields):
                    clas = ctx[Id(f"{name}@type")]
                    for fld, ty in clas._fields:
                        if fld == field:
                            res_constraint.src_expr.idx = [x for x, _ in clas._fields].index(field)
                            return ConstraintReduced(ilist(Eq(res_ty, ty)))
                    return ConstraintError(res_constraint, f"Class {name} doesn't have field {field}")
                case _:
                    return ConstraintError(res_constraint, f"Field access operator invalid for type {pretty_type(container)}")

def print_errors(errors: IList[ConstraintError]):
    stmts = (SExpr, SPrint, SAssign, SIf, SWhile, SReturn, SClass)
    for err in errors:
        print(f"Type Checker: {err.error}   in:")
        if not err.constraint.source:
            continue
        indent = "  "
        for src in err.constraint.source[:-1]:
            src_str = pretty_stmt(src) if isinstance(src, stmts) else pretty_expr(src)
            print(f"{indent}{src_str}   in:")
            indent += indent
        src_str = pretty_stmt(err.constraint.source[-1]) if isinstance(err.constraint.source[-1], stmts) else pretty_expr(err.constraint.source[-1])
        print(f"{indent}{src_str}")

def print_ctx(ctx: TCtx):
    for k,v in ctx.items():
        print(f"{k}: {v}")
