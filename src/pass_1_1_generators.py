import ast_1_python as src
import ast_1_python as tgt
from types_ import *
from util.immutable_list import *
from identifier import Id

def add_generators(p: src.Program) -> tuple[tgt.Program, IList[Id]]:
    out: src.IList[tgt.Stmt | tgt.Decl] = ilist()
    generators: IList[Id] = ilist()

    for d in p.body:
        match d:
            case src.DFun(name, _, TGenerator(in_ty, out_ty), _):
                new_fn = convert_generator_fn(d)
                generators += ilist(name)
                out += ilist(new_fn)
            case _:
                out += ilist(d)

    out += generator_functions

    return tgt.Program(out), generators

def convert_generator_fn(fn: src.DFun) -> tgt.DFun:
    new_params = ilist((Id("_yield_"), TNone()), (Id("_params_"), TNone()))
    param_map = {v[0]: i for i,v in enumerate(fn.params)}
    new_body: IList[tgt.Stmt] = convert_generator_fn_stmts(fn.body, param_map)
    new_fn = tgt.DFun(fn.name, new_params, TNone(), new_body)
    return new_fn

def convert_generator_fn_stmts(stmts: IList[src.Stmt], param_map: dict[Id, int]) -> IList[tgt.Stmt]:
    return IList([convert_generator_fn_stmt(s, param_map) for s in stmts])

def convert_generator_fn_stmt(s: src.Stmt, param_map: dict[Id, int]) -> tgt.Stmt:
    match s:
        case src.SExpr(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SExpr(e_out)
        case src.SPrint(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SPrint(e_out)
        case src.SAssign(x, ty, e):
            x_out = convert_generator_fn_lhs(x, param_map)
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SAssign(x_out, ty, e_out)
        case src.SIf(e, b1, b2):
            e_out = convert_generator_fn_expr(e, param_map)
            b1_out = convert_generator_fn_stmts(b1, param_map)
            b2_out = convert_generator_fn_stmts(b2, param_map)
            return tgt.SIf(e_out, b1_out, b2_out)
        case src.SWhile(e, b):
            e_out = convert_generator_fn_expr(e, param_map)
            b_out = convert_generator_fn_stmts(b, param_map)
            return tgt.SWhile(e_out, b_out)
        case src.SReturn(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SReturn(e_out)
        case src.SClass(name, fields):
            return tgt.SClass(name, fields)

def convert_generator_fn_expr(e: src.Expr, param_map: dict[Id, int]) -> tgt.Expr:
    match e:
        case src.EConst(c):
            return tgt.EConst(c)
        case src.EVar(x):
            return tgt.ETupleAccess(tgt.EVar(Id("_params_")), param_map[x]) if x in param_map else tgt.EVar(x)
        case src.EInput():
            return tgt.EInput()
        case src.EOp1(op, e1):
            e1_out = convert_generator_fn_expr(e1, param_map)
            return tgt.EOp1(op, e1_out)
        case src.EOp2(e1, op, e2):
            e1_out = convert_generator_fn_expr(e1, param_map)
            e2_out = convert_generator_fn_expr(e2, param_map)
            return tgt.EOp2(e1_out, op, e2_out)
        case src.EIf(e1, e2, e3):
            e1_out = convert_generator_fn_expr(e1, param_map)
            e2_out = convert_generator_fn_expr(e2, param_map)
            e3_out = convert_generator_fn_expr(e3, param_map)
            return tgt.EIf(e1_out, e2_out, e3_out)
        case src.ETuple(es):
            return tgt.ETuple(IList([convert_generator_fn_expr(e, param_map) for e in es]))
        case src.ETupleAccess(e, i):
            return tgt.ETupleAccess(convert_generator_fn_expr(e, param_map), i)
        case src.ETupleLen(e):
            return tgt.ETupleLen(convert_generator_fn_expr(e, param_map))
        case src.ECall(e_fun, e_args, is_cont_invocation):
            e_fun_out = convert_generator_fn_expr(e_fun, param_map)
            e_args_out = IList([convert_generator_fn_expr(arg, param_map) for arg in e_args])
            return tgt.ECall(e_fun_out, e_args_out, is_cont_invocation)
        case src.ELambda(params, body):
            return tgt.ELambda(params, convert_generator_fn_expr(body, param_map))
        case src.EField(e, name, idx):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.EField(e_out, name, idx)
        case src.ECallCC(e_fun):
            e_fun_out = convert_generator_fn_expr(e_fun, param_map)
            return tgt.ECallCC(e_fun_out)
        case src.EYield(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.EYield(e_out)

def convert_generator_fn_lhs(lhs: src.Lhs, param_map: dict[Id, int]) -> tgt.Lhs:
    match lhs:
        case tgt.LId(x):
            return tgt.LSubscript(tgt.EVar(Id("_params_")), param_map[x]) if x in param_map else tgt.LId(x)
        case tgt.LSubscript(e, offset):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.LSubscript(e_out, offset)

fn_make_gen: tgt.DFun = tgt.DFun(
    Id("___make_gen___"),
    ilist((Id("fn"), TNone()), (Id("params"), TNone())),
    TNone(),
    ilist(
        tgt.SAssign(tgt.LId(Id("state")), TNone(), tgt.ETuple(ilist(
            tgt.EConst(0), tgt.EConst(0), tgt.EConst(0)
        ))),
        tgt.SAssign(tgt.LId(Id("gen")), TNone(), tgt.ELambda(
            ilist(Id("v_in")),
            tgt.ECall(
                tgt.EVar(Id("___make_gen_trampoline___")),
                ilist(tgt.EVar(Id("fn")), tgt.EVar(Id("state")), tgt.EVar(Id("v_in")), tgt.EVar(Id("params"))),
                False)
        )),
        tgt.SReturn(tgt.EVar(Id("gen")))
    )
)

fn_make_gen_trampoline: tgt.DFun = tgt.DFun(
    Id("___make_gen_trampoline___"),
    ilist((Id("fn"), TNone()), (Id("state"), TNone()), (Id("v_in"), TNone()), (Id("params"), TNone())),
    TNone(),
    ilist(
        tgt.SAssign(tgt.LId(Id("f")), TNone(), tgt.ELambda(
            ilist(Id("caller_cont_k")),
            tgt.ECall(
                tgt.EVar(Id("___step___")),
                ilist(tgt.EVar(Id("state")), tgt.EVar(Id("caller_cont_k")), tgt.EVar(Id("fn")), tgt.EVar(Id("v_in")), tgt.EVar(Id("params"))),
                False
            )
        )),
        tgt.SAssign(tgt.LId(Id("v")), TNone(), tgt.ECallCC(tgt.EVar(Id("f")))),
        tgt.SReturn(tgt.EVar(Id("v")))
    )
)

fn_step: tgt.DFun = tgt.DFun(
    Id("___step___"),
    ilist((Id("state"), TNone()), (Id("caller_cont_k"), TNone()), (Id("fn"), TNone()), (Id("v_in"), TNone()), (Id("params"), TNone())),
    TNone(),
    ilist(
        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), 1), TNone(), tgt.EVar(Id("caller_cont_k"))),
        tgt.SIf(
            tgt.EOp2(
                tgt.ETupleAccess(tgt.EVar(Id("state")), 2),
                "==",
                tgt.EConst(1)),
            ilist(
                tgt.SExpr(tgt.ECall(
                    tgt.ETupleAccess(tgt.EVar(Id("state")), 0),
                    ilist(tgt.EVar(Id("v_in"))),
                    True
                ))
            ),
            ilist(
                tgt.SIf(
                    tgt.EOp2(
                        tgt.ETupleAccess(tgt.EVar(Id("state")), 2),
                        "==",
                        tgt.EConst(0)),
                    ilist(
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), 2), TNone(), tgt.EConst(1)),
                        tgt.SAssign(tgt.LId(Id("f")), TNone(), tgt.ELambda(
                            ilist(Id("v_out")),
                            tgt.ECall(
                                tgt.EVar(Id("___gen_step_trampoline___")),
                                ilist(tgt.EVar(Id("v_out")), tgt.EVar(Id("state"))),
                                False
                            ))),
                        tgt.SAssign(tgt.LId(Id("res")), TNone(), tgt.ECall(
                            tgt.EVar(Id("fn")),
                            ilist(tgt.EVar(Id("f")), tgt.EVar(Id("params"))),
                            False)),
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), 2), TNone(), tgt.EConst(2)),
                        tgt.SExpr(tgt.ECall(
                            tgt.ETupleAccess(tgt.EVar(Id("state")), 1),
                            ilist(tgt.EVar(Id("res"))),
                            True
                        ))
                        ),
                    ilist(
                        tgt.SReturn(tgt.EConst(-1))
                    )
                    ),
                )
            )))


fn_gen_step_trampoline: tgt.DFun = tgt.DFun(
    Id("___gen_step_trampoline___"),
    ilist((Id("v_out"), TNone()), (Id("state"), TNone())),
    TNone(),
    ilist(
        tgt.SAssign(tgt.LId(Id("f")), TNone(), tgt.ELambda(
            ilist(Id("gen_cont_k")),
            tgt.ECall(
                tgt.EVar(Id("___gen_step___")),
                ilist(tgt.EVar(Id("state")), tgt.EVar(Id("gen_cont_k")), tgt.EVar(Id("v_out"))),
                False
            )
        )),
        tgt.SAssign(tgt.LId(Id("v")), TNone(), tgt.ECallCC(tgt.EVar(Id("f")))),
        tgt.SReturn(tgt.EVar(Id("v")))
    )
)

fn_gen_step: tgt.DFun = tgt.DFun(
    Id("___gen_step___"),
    ilist((Id("state"), TNone()), (Id("gen_cont_k"), TNone()), (Id("v_out"), TNone())),
    TNone(),
    ilist(
        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), 0), TNone(), tgt.EVar(Id("gen_cont_k"))),
        tgt.SExpr(
            tgt.ECall(
                tgt.ETupleAccess(tgt.EVar(Id("state")), 1),
                ilist(tgt.EVar(Id("v_out"))),
                True
            )),
        tgt.SReturn(tgt.EConst(0))
    )
)

generator_functions: IList[tgt.Decl] = ilist(
    fn_make_gen,
    fn_make_gen_trampoline,
    fn_step,
    fn_gen_step_trampoline,
    fn_gen_step
)