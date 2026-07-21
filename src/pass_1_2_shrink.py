import ast_1_2_generators as src
import ast_2_shrunk as tgt
from types_ import *
from util.immutable_list import *
from identifier import Id

def shrink(p: src.Program, generators: IList[Id]) -> tgt.Program:
    out: IList[tgt.Decl] = ilist()
    stmts: IList[src.Stmt] = ilist()
    for d in p.body:
        match d:
            case src.DFun():
                out += ilist(shrink_decl(d, generators))
            case src.SClass(name, fields):
                # this case happens, when we are on the top level.
                # thus, create constructor with the name of the form: 
                # def name(f1, ..., fn):
                #     return (f1, ..., fn)
                # ids = IList([x for x, _ in fields])
                out += ilist(
                    tgt.DFun(name, fields, ilist(tgt.SReturn(tgt.ETuple(IList([tgt.EVar(x) for x in fields])))))
                )
            case s:
                stmts += ilist(s)
    main = tgt.DFun(Id("main"), ilist(), shrink_stmts(stmts, generators))
    out += ilist(main)

    return out

def shrink_decl(d: src.Decl, generators: IList[Id]) -> tgt.Decl:
    match d:
        case src.DFun(name, params, body):
            return tgt.DFun(name, params, shrink_stmts(body, generators))

def shrink_stmts(ss: IList[src.Stmt], generators: IList[Id]) -> IList[tgt.Stmt]:
    return IList([shrink_stmt(s, generators) for s in ss])

def shrink_stmt(s: src.Stmt, generators: IList[Id]) -> tgt.Stmt:
    match s:
        case src.SExpr(e):
            e_out = shrink_expr(e, generators)
            return tgt.SExpr(e_out)
        case src.SPrint(e):
            e_out = shrink_expr(e, generators)
            return tgt.SPrint(e_out)
        case src.SPrintList(e):
            e_out = shrink_expr(e, generators)
            return tgt.SPrintList(e_out)
        case src.SAssign(x, e):
            x_out = shrink_lhs(x, generators)
            e_out = shrink_expr(e, generators)
            return tgt.SAssign(x_out, e_out)
        case src.SIf(e, b1, b2):
            e_out = shrink_expr(e, generators)
            b1_out = shrink_stmts(b1, generators)
            b2_out = shrink_stmts(b2, generators)
            return tgt.SIf(e_out, b1_out, b2_out)
        case src.SWhile(e, b):
            e_out = shrink_expr(e, generators)
            b_out = shrink_stmts(b, generators)
            return tgt.SWhile(e_out, b_out)
        case src.SReturn(e):
            e_out = shrink_expr(e, generators)
            return tgt.SReturn(e_out)
        case src.SClass(name, fields):
            # this case happens, when we are in a function already.
            # thus, create constructor of the form: 
            # name = lambda f1. ... lambda fn. (f1, ..., fn)
            # ids = IList([x for x, _ in fields])
            return tgt.SAssign(tgt.LId(name), tgt.ELambda(fields, tgt.ETuple(IList([tgt.EVar(x) for x in fields]))))

def shrink_expr(e: src.Expr, generators: IList[Id]) -> tgt.Expr:
    match e:
        case src.EConst(c):
            return tgt.EConst(c, '63bit')
        case src.EVar(x):
            return tgt.EVar(x)
        case src.EInput():
            return tgt.EInput()
        case src.EOp1(op, e1):
            e1_out = shrink_expr(e1, generators)
            return tgt.EOp1(op, e1_out)
        case src.EOp2(e1, op, e2):
            e1_out = shrink_expr(e1, generators)
            e2_out = shrink_expr(e2, generators)
            match op:
                case "and":
                    return tgt.EIf(e1_out, e2_out, tgt.EConst(False, '63bit'))
                case "or":
                    return tgt.EIf(e1_out, tgt.EConst(True, '63bit'), e2_out)
                case "is":
                    # As tuples are represented as pointers, the 'is' operator
                    # corresponds simply to equality.
                    return tgt.EOp2(e1_out, "==", e2_out)
                case _:
                    return tgt.EOp2(e1_out, op, e2_out)
        case src.EIf(e1, e2, e3):
            e1_out = shrink_expr(e1, generators)
            e2_out = shrink_expr(e2, generators)
            e3_out = shrink_expr(e3, generators)
            return tgt.EIf(e1_out, e2_out, e3_out)
        case src.ETuple(es):
            return tgt.ETuple(IList([shrink_expr(e, generators) for e in es]))
        case src.ETupleAccess(e, i):
            return tgt.ETupleAccess(shrink_expr(e, generators), i)
        case src.ETupleLen(e):
            return tgt.ETupleLen(shrink_expr(e, generators))
        case src.EList(es):
            return tgt.EList(IList([shrink_expr(e, generators) for e in es]))
        case src.EListAccess(e, i):
            return tgt.EListAccess(shrink_expr(e, generators), shrink_expr(i, generators))
        case src.EListAddition(e1, e2):
            e1_out = shrink_expr(e1, generators)
            e2_out = shrink_expr(e2, generators)
            return tgt.EListAddition(e1_out, e2_out)
        case src.ECall(e_fun, e_args, call_type):
            e_fun_out = shrink_expr(e_fun, generators)
            e_args_out = IList([shrink_expr(arg, generators) for arg in e_args])
            match call_type:
                case src.CallType.NORMAL if isinstance(e_fun_out, tgt.EVar) and e_fun_out.name in generators:
                    params = tgt.ETuple(e_args_out)
                    return tgt.ECall(tgt.EVar(Id("___make_gen___")), ilist(e_fun_out, params))
                case src.CallType.NORMAL:
                    return tgt.ECall(e_fun_out, e_args_out)
                case src.CallType.CONTINUATION:
                    return tgt.EInvokeCont(e_fun_out, e_args_out[0])
                case src.CallType.DELIMITED_CONTINUATION:
                    e_args_out = ilist(e_fun_out) + e_args_out
                    return tgt.ECall(tgt.EVar(Id("___invoke_delimited_cont___")), e_args_out)
        case src.ELambda(params, body):
            return tgt.ELambda(params, shrink_expr(body, generators))
        case src.EField(e, _, idx):
            assert idx is not None, "`idx` is set during type checking."
            return tgt.ETupleAccess(shrink_expr(e, generators), idx)
        case src.ECallCC(e_fun):
            e_fun_out = shrink_expr(e_fun, generators)
            return tgt.ECallCC(e_fun_out)
        case src.EYield(e):
            e_out = shrink_expr(e, generators)
            return tgt.ECall(tgt.EVar(Id("_yield_")), ilist(e_out))
        case src.ECaptureCont():
            return tgt.ECaptureCont()
        case src.EInvokeCont(cont, arg):
            cont_out = shrink_expr(cont, generators)
            arg_out = shrink_expr(arg, generators)
            return tgt.EInvokeCont(cont_out, arg_out)

def shrink_lhs(lhs: src.Lhs, generators: IList[Id]) -> tgt.Lhs:
    match lhs:
        case src.LId(x):
            return tgt.LId(x)
        case src.LSubscript(e, offset):
            e_out = shrink_expr(e, generators)
            offset_out = shrink_expr(offset, generators)
            return tgt.LSubscript(e_out, offset_out)