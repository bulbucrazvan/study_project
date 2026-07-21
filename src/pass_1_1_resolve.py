import ast_1_python as src
import ast_1_1_resolve as tgt
from types_ import *
from util.immutable_list import *
from identifier import Id

def resolve(p: src.Program) -> tgt.Program:
    out: tgt.IList[tgt.Stmt | tgt.Decl] = ilist()

    for d in p.body:
        match d:
            case src.DFun(name, params, r_ty, body):
                new_fn = tgt.DFun(name, params, r_ty, resolve_stmts(body))
                out += ilist(new_fn)
            case _:
                out += ilist(resolve_stmt(d))


    return tgt.Program(out)

def resolve_stmts(stmts: IList[src.Stmt]) -> IList[tgt.Stmt]:
    return IList([resolve_stmt(s) for s in stmts])

def resolve_stmt(s: src.Stmt) -> tgt.Stmt:
    match s:
        case src.SExpr(e):
            e_out = resolve_expr(e)
            return tgt.SExpr(e_out)
        case src.SPrint(e, ty):
            e_out = resolve_expr(e)
            match ty:
                case TInt():
                    return tgt.SPrint(e_out)
                case TList(_):
                    return tgt.SPrintList(e_out)
            # return tgt.SPrint(e_out)
        case src.SAssign(x, t, e):
            x_out = resolve_lhs(x)
            e_out = resolve_expr(e)
            return tgt.SAssign(x_out, t, e_out)
        case src.SIf(e, b1, b2):
            e_out = resolve_expr(e)
            b1_out = resolve_stmts(b1)
            b2_out = resolve_stmts(b2)
            return tgt.SIf(e_out, b1_out, b2_out)
        case src.SWhile(e, b):
            e_out = resolve_expr(e)
            b_out = resolve_stmts(b)
            return tgt.SWhile(e_out, b_out)
        case src.SReturn(e):
            e_out = resolve_expr(e)
            return tgt.SReturn(e_out)
        case src.SClass(name, fields):
            return tgt.SClass(name, fields)

def resolve_expr(e: src.Expr) -> tgt.Expr:
    match e:
        case src.EConst(c):
            return tgt.EConst(c)
        case src.EVar(x):
            return tgt.EVar(x)
        case src.EInput():
            return tgt.EInput()
        case src.EOp1(op, e1):
            e1_out = resolve_expr(e1)
            return tgt.EOp1(op, e1_out)
        case src.EOp2(e1, op, e2):
            e1_out = resolve_expr(e1)
            e2_out = resolve_expr(e2)
            match op:
                case "list_add":
                    return tgt.EListAddition(e1_out, e2_out)
                case _:
                    return tgt.EOp2(e1_out, op, e2_out)
        case src.EIf(e1, e2, e3):
            e1_out = resolve_expr(e1)
            e2_out = resolve_expr(e2)
            e3_out = resolve_expr(e3)
            return tgt.EIf(e1_out, e2_out, e3_out)
        case src.ETuple(es):
            return tgt.ETuple(IList([resolve_expr(e) for e in es]))
        case src.EList(es):
            return tgt.EList(IList([resolve_expr(e) for e in es]))
        case src.EObjectAccess(e, i, ObjectType.TUPLE):
            return tgt.ETupleAccess(resolve_expr(e), i.value)
        case src.EObjectAccess(e, i, ObjectType.LIST):
            return tgt.EListAccess(resolve_expr(e), resolve_expr(i))
        case src.ETupleLen(e):
            return tgt.ETupleLen(resolve_expr(e))
        case src.ECall(e_fun, e_args, call_type):
            e_fun_out = resolve_expr(e_fun)
            e_args_out = IList([resolve_expr(arg) for arg in e_args])
            return tgt.ECall(e_fun_out, e_args_out, call_type)
        case src.ELambda(params, body):
            return tgt.ELambda(params, resolve_expr(body))
        case src.EField(e, name, idx):
            e_out = resolve_expr(e)
            return tgt.EField(e_out, name, idx)
        case src.ECallCC(e_fun):
            e_fun_out = resolve_expr(e_fun)
            return tgt.ECallCC(e_fun_out)
        case src.EYield(e):
            e_out = resolve_expr(e)
            return tgt.EYield(e_out)
        case src.EReset(f):
            f_out = resolve_expr(f)
            return tgt.EReset(f_out)
        case src.EShift(e):
            e_out = resolve_expr(e)
            return tgt.EShift(e_out)

def resolve_lhs(lhs: src.Lhs) -> tgt.Lhs:
    match lhs:
        case src.LId(x):
            return tgt.LId(x)
        case src.LSubscript(e, offset):
            e_out = resolve_expr(e)
            offset_out = resolve_expr(offset)
            return tgt.LSubscript(e_out, offset_out)
