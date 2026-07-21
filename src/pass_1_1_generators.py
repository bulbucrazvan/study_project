import ast_1_1_resolve as src
import ast_1_2_generators as tgt
from types_ import *
from util.immutable_list import *
from identifier import Id

CALLCC_USED = False
SHIFT_RESET_USED = False

def add_generators(p: src.Program) -> tuple[tgt.Program, IList[Id]]:
    out: tgt.IList[tgt.Stmt | tgt.Decl] = ilist()
    generators: IList[Id] = ilist()

    for d in p.body:
        match d:
            case src.DFun(name, _, TGenerator(_, _), _):
                new_fn = convert_generator_fn(d)
                generators += ilist(name)
                out += ilist(new_fn)
            case src.DFun(name, params, _, body):
                new_fn = tgt.DFun(name, IList([x for x, _ in params]), convert_generator_fn_stmts(body, {}))
                out += ilist(new_fn)
            case _:
                out += ilist(convert_generator_fn_stmt(d, {}))

    if len(generators) > 0:
        out += generator_functions
    elif CALLCC_USED:
        out += ilist(fn_callcc)

    if SHIFT_RESET_USED:
        out += delimited_continuation_functions

    return tgt.Program(out), generators

def convert_generator_fn(fn: src.DFun) -> tgt.DFun:
    new_params = ilist(Id("_yield_"), Id("_params_"))
    param_map = {v[0]: i for i,v in enumerate(fn.params)}
    new_body: IList[tgt.Stmt] = convert_generator_fn_stmts(fn.body, param_map)
    new_fn = tgt.DFun(fn.name, new_params, new_body)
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
        case src.SPrintList(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SPrintList(e_out)
        case src.SAssign(x, _, e):
            x_out = convert_generator_fn_lhs(x, param_map)
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.SAssign(x_out, e_out)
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
            return tgt.SClass(name, IList([x for x, _ in fields]))

def convert_generator_fn_expr(e: src.Expr, param_map: dict[Id, int]) -> tgt.Expr:
    global SHIFT_RESET_USED
    global CALLCC_USED
    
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
        case src.EList(es):
            return tgt.EList(IList([convert_generator_fn_expr(e, param_map) for e in es]))
        case src.EListAccess(e, i):
            return tgt.EListAccess(convert_generator_fn_expr(e, param_map), convert_generator_fn_expr(i, param_map))
        case src.EListAddition(e1, e2):
            e1_out = convert_generator_fn_expr(e1, param_map)
            e2_out = convert_generator_fn_expr(e2, param_map)
            return tgt.EListAddition(e1_out, e2_out)
        case src.ECall(e_fun, e_args, call_type):
            e_fun_out = convert_generator_fn_expr(e_fun, param_map)
            e_args_out = IList([convert_generator_fn_expr(arg, param_map) for arg in e_args])
            return tgt.ECall(e_fun_out, e_args_out, call_type)
        case src.ELambda(params, body):
            return tgt.ELambda(params, convert_generator_fn_expr(body, param_map))
        case src.EField(e, name, idx):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.EField(e_out, name, idx)
        case src.ECallCC(e_fun):
            CALLCC_USED = True
            e_fun_out = convert_generator_fn_expr(e_fun, param_map)
            return tgt.ECallCC(e_fun_out)
        case src.EYield(e):
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.EYield(e_out)
        case src.EReset(f):
            SHIFT_RESET_USED = True
            f_out = convert_generator_fn_expr(f, param_map)
            return tgt.ECall(tgt.EVar(Id("___reset___")), ilist(f_out), tgt.CallType.NORMAL)
        case src.EShift(e):
            SHIFT_RESET_USED = True
            e_out = convert_generator_fn_expr(e, param_map)
            return tgt.ECall(tgt.EVar(Id("___shift___")), ilist(e_out), tgt.CallType.NORMAL)

def convert_generator_fn_lhs(lhs: src.Lhs, param_map: dict[Id, int]) -> tgt.Lhs:
    match lhs:
        case src.LId(x):
            return tgt.LSubscript(tgt.EVar(Id("_params_")), tgt.EConst(param_map[x])) if x in param_map else tgt.LId(x)
        case src.LSubscript(e, offset):
            e_out = convert_generator_fn_expr(e, param_map)
            offset_out = convert_generator_fn_expr(offset, param_map)
            return tgt.LSubscript(e_out, offset_out)

fn_make_gen: tgt.DFun = tgt.DFun(
    Id("___make_gen___"),
    ilist(Id("fn"), Id("params")),
    ilist(
        tgt.SAssign(tgt.LId(Id("state")), tgt.ETuple(ilist(
            tgt.EConst(0), tgt.EConst(0), tgt.EConst(0)
        ))),
        tgt.SAssign(tgt.LId(Id("gen")), tgt.ELambda(
            ilist(Id("v_in")),
            tgt.ECall(
                tgt.EVar(Id("___make_gen_trampoline___")),
                ilist(tgt.EVar(Id("fn")), tgt.EVar(Id("state")), tgt.EVar(Id("v_in")), tgt.EVar(Id("params"))),
                tgt.CallType.NORMAL)
        )),
        tgt.SReturn(tgt.EVar(Id("gen")))
    )
)

fn_make_gen_trampoline: tgt.DFun = tgt.DFun(
    Id("___make_gen_trampoline___"),
    ilist(Id("fn"), Id("state"), Id("v_in"), Id("params")),
    ilist(
        tgt.SAssign(tgt.LId(Id("f")), tgt.ELambda(
            ilist(Id("caller_cont_k")),
            tgt.ECall(
                tgt.EVar(Id("___step___")),
                ilist(tgt.EVar(Id("state")), tgt.EVar(Id("caller_cont_k")), tgt.EVar(Id("fn")), tgt.EVar(Id("v_in")), tgt.EVar(Id("params"))),
                tgt.CallType.NORMAL
            )
        )),
        tgt.SAssign(tgt.LId(Id("v")), tgt.ECallCC(tgt.EVar(Id("f")))),
        tgt.SReturn(tgt.EVar(Id("v")))
    )
)

fn_step: tgt.DFun = tgt.DFun(
    Id("___step___"),
    ilist(Id("state"), Id("caller_cont_k"), Id("fn"), Id("v_in"), Id("params")),
    ilist(
        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), tgt.EConst(1)), tgt.EVar(Id("caller_cont_k"))),
        tgt.SIf(
            tgt.EOp2(
                tgt.ETupleAccess(tgt.EVar(Id("state")), 2),
                "==",
                tgt.EConst(1)),
            ilist(
                tgt.SExpr(tgt.ECall(
                    tgt.ETupleAccess(tgt.EVar(Id("state")), 0),
                    ilist(tgt.EVar(Id("v_in"))),
                    tgt.CallType.NORMAL #tgt.CallType.CONTINUATION
                ))
            ),
            ilist(
                tgt.SIf(
                    tgt.EOp2(
                        tgt.ETupleAccess(tgt.EVar(Id("state")), 2),
                        "==",
                        tgt.EConst(0)),
                    ilist(
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), tgt.EConst(2)), tgt.EConst(1)),
                        tgt.SAssign(tgt.LId(Id("f")), tgt.ELambda(
                            ilist(Id("v_out")),
                            tgt.ECall(
                                tgt.EVar(Id("___gen_step_trampoline___")),
                                ilist(tgt.EVar(Id("v_out")), tgt.EVar(Id("state"))),
                                tgt.CallType.NORMAL
                            ))),
                        tgt.SAssign(tgt.LId(Id("res")), tgt.ECall(
                            tgt.EVar(Id("fn")),
                            ilist(tgt.EVar(Id("f")), tgt.EVar(Id("params"))),
                            tgt.CallType.NORMAL)),
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), tgt.EConst(2)), tgt.EConst(2)),
                        tgt.SExpr(tgt.ECall(
                            tgt.ETupleAccess(tgt.EVar(Id("state")), 1),
                            ilist(tgt.EVar(Id("res"))),
                            tgt.CallType.NORMAL#tgt.CallType.CONTINUATION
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
    ilist(Id("v_out"), Id("state")),
    ilist(
        tgt.SAssign(tgt.LId(Id("f")), tgt.ELambda(
            ilist(Id("gen_cont_k")),
            tgt.ECall(
                tgt.EVar(Id("___gen_step___")),
                ilist(tgt.EVar(Id("state")), tgt.EVar(Id("gen_cont_k")), tgt.EVar(Id("v_out"))),
                tgt.CallType.NORMAL
            )
        )),
        tgt.SAssign(tgt.LId(Id("v")), tgt.ECallCC(tgt.EVar(Id("f")))),
        tgt.SReturn(tgt.EVar(Id("v")))
    )
)

fn_gen_step: tgt.DFun = tgt.DFun(
    Id("___gen_step___"),
    ilist(Id("state"), Id("gen_cont_k"), Id("v_out")),
    ilist(
        tgt.SAssign(tgt.LSubscript(tgt.EVar(Id("state")), tgt.EConst(0)), tgt.EVar(Id("gen_cont_k"))),
        tgt.SExpr(
            tgt.ECall(
                tgt.ETupleAccess(tgt.EVar(Id("state")), 1),
                ilist(tgt.EVar(Id("v_out"))),
                tgt.CallType.NORMAL#tgt.CallType.CONTINUATION
            )),
        tgt.SReturn(tgt.EConst(0))
    )
)

fn_callcc = tgt.DFun(
    Id("___callcc___"),
    ilist(Id("func")),
    ilist(
        tgt.SAssign(tgt.LId(Id("cont")), tgt.ECaptureCont()),
        tgt.SAssign(tgt.LId(Id("dispatch")), tgt.ELambda(ilist(Id("x")), tgt.EInvokeCont(tgt.EVar(Id("cont")), tgt.EVar(Id("x"))))),
        tgt.SAssign(tgt.LId(Id("res")), tgt.ECall(tgt.EVar(Id("func")), ilist(tgt.EVar(Id("dispatch"))), tgt.CallType.NORMAL)),
        tgt.SReturn(tgt.EVar(Id("res")))
    )
)

generator_functions: IList[tgt.Decl] = ilist(
    fn_make_gen,
    fn_make_gen_trampoline,
    fn_step,
    fn_gen_step_trampoline,
    fn_gen_step,
    fn_callcc
)

fn_reset = tgt.DFun(
    Id("___reset___"),
    ilist(Id("func")),
    ilist(
        tgt.SAssign(tgt.LId(Id("res")), tgt.ECall(tgt.EVar(Id("func")), ilist(), tgt.CallType.NORMAL)),
        tgt.SReturn(tgt.EVar(Id("res")))
    )
)

fn_shift = tgt.DFun(
    Id("___shift___"),
    ilist(Id("func")),
    ilist()
)

fn_shift_handler_trampoline = tgt.DFun(
    Id("___shift_handler_trampoline___"),
    ilist(Id("func"), Id("cont")),
    ilist(
        tgt.SAssign(tgt.LId(Id("dispatch")), tgt.ELambda(ilist(Id("x")), tgt.ECall(tgt.EVar(Id("cont")), ilist(tgt.EVar(Id("x"))), tgt.CallType.DELIMITED_CONTINUATION))),
        tgt.SAssign(tgt.LId(Id("res")), tgt.ECall(tgt.EVar(Id("func")), ilist(tgt.EVar(Id("dispatch"))), tgt.CallType.NORMAL)),
        tgt.SReturn(tgt.EVar(Id("res")))
    )
)

fn_invoke_delimited_cont = tgt.DFun(
    Id("___invoke_delimited_cont___"),
    ilist(Id("cont"), Id("arg")),
    ilist()
)

delimited_continuation_functions: IList[tgt.Decl] = ilist(
    fn_reset,
    fn_shift,
    fn_shift_handler_trampoline,
    fn_invoke_delimited_cont
)