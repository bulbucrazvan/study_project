# The only interesting thing happens in `collect_function_funs` and
# the variable case of `reveal_expr`.

import ast_4_shrunk as src
import ast_5_revealed as tgt
from identifier import Id
from label import Label
from util.immutable_list import *

def reveal(p: src.Program) -> tgt.Program:
    funs = collect_functions(p)
    return IList([reveal_decl(funs, d) for d in p])

def collect_functions(p: src.Program) -> set[Id]:
    funs = set()
    for d in p:
        match d:
            case src.DFun(name, _, _):
                funs.add(name)
    return funs

def reveal_decl(funs: set[Id], d: src.Decl) -> tgt.Decl:
    match d:
        case src.DFun(name, params, body):
            return tgt.DFun(Label(name.name), params, reveal_stmts(funs, body))

def reveal_stmts(funs: set[Id], ss: IList[src.Stmt]) -> IList[tgt.Stmt]:
    return IList([reveal_stmt(funs, s) for s in ss])

def reveal_stmt(funs: set[Id], s: src.Stmt) -> tgt.Stmt:
    match s:
        case src.SExpr(e):
            e_out = reveal_expr(funs, e)
            return tgt.SExpr(e_out)
        case src.SPrint(e):
            e_out = reveal_expr(funs, e)
            return tgt.SPrint(e_out)
        case src.SPrintList(e):
            e_out = reveal_expr(funs, e)
            return tgt.SPrintList(e_out)
        case src.SAssign(x, e):
            x_out = reveal_lhs(funs, x)
            e_out = reveal_expr(funs, e)
            return tgt.SAssign(x_out, e_out)
        case src.SIf(e, b1, b2):
            e_out = reveal_expr(funs, e)
            b1_out = reveal_stmts(funs, b1)
            b2_out = reveal_stmts(funs, b2)
            return tgt.SIf(e_out, b1_out, b2_out)
        case src.SWhile(e, b):
            e_out = reveal_expr(funs, e)
            b_out = reveal_stmts(funs, b)
            return tgt.SWhile(e_out, b_out)
        case src.SReturn(e):
            e_out = reveal_expr(funs, e)
            return tgt.SReturn(e_out)

def reveal_expr(funs: set[Id], e: src.Expr) -> tgt.Expr:
    match e:
        case src.EConst(c, size):
            return tgt.EConst(c, size)
        case src.EVar(x):
            if x in funs:
                return tgt.EFunRef(Label(x.name))
            else:
                return tgt.EVar(x)
        case src.EInput():
            return tgt.EInput()
        case src.EOp1(op, e1):
            e1_out = reveal_expr(funs, e1)
            return tgt.EOp1(op, e1_out)
        case src.EOp2(e1, op, e2):
            e1_out = reveal_expr(funs, e1)
            e2_out = reveal_expr(funs, e2)
            return tgt.EOp2(e1_out, op, e2_out)
        case src.EIf(e1, e2, e3):
            e1_out = reveal_expr(funs, e1)
            e2_out = reveal_expr(funs, e2)
            e3_out = reveal_expr(funs, e3)
            return tgt.EIf(e1_out, e2_out, e3_out)
        case src.ETupleAccess(e, i):
            return tgt.ETupleAccess(reveal_expr(funs, e), i)
        case src.ETupleLen(e):
            return tgt.ETupleLen(reveal_expr(funs, e))
        case src.ETuple(es):
            return tgt.ETuple(reveal_exprs(funs, es))
        case src.EList(es):
            return tgt.EList(reveal_exprs(funs, es))
        case src.EListAccess(e, i):
            return tgt.EListAccess(reveal_expr(funs, e), reveal_expr(funs, i))
        case src.EListAddition(e1, e2):
            return tgt.EListAddition(reveal_expr(funs, e1), reveal_expr(funs, e2))
        case src.ECall(e_func, e_args):
            return tgt.ECall(reveal_expr(funs, e_func), reveal_exprs(funs, e_args))
        case src.ELambda(params, body):
            return tgt.ELambda(params, reveal_expr(funs, body))
        case src.ECallCC(e_func):
            e_func_out = reveal_expr(funs, e_func)
            return tgt.ECall(tgt.EFunRef(Label("___callcc___")), IList([e_func_out]))
        case src.ECaptureCont():
            return tgt.ECaptureCont()
        case src.EInvokeCont(cont, arg):
            cont_out = reveal_expr(funs, cont)
            arg_out = reveal_expr(funs, arg)
            return tgt.EInvokeCont(cont_out, arg_out)

def reveal_exprs(funs: set[Id], es: IList[src.Expr]) -> IList[tgt.Expr]:
    return IList([reveal_expr(funs, e) for e in es])

def reveal_lhs(funs: set[Id], lhs: src.Lhs) -> tgt.Lhs:
    match lhs:
        case src.LId(x):
            return tgt.LId(x)
        case src.LSubscript(e, offset):
            e_out = reveal_expr(funs, e)
            offset_out = reveal_expr(funs, offset)
            return tgt.LSubscript(e_out, offset_out)