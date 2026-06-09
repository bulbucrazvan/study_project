from typing import Literal

import ast_9_sel as ast
from identifier import Id
from label import Label
from register import *
from util.immutable_list import ilist, IList

def add_continuation_helpers(p: ast.Program):
    fn_shift = next(fn for fn in p if fn.entry_label == "___shift___")
    adjust_shift(fn_shift)
    fn_invoke_delimited_cont = next(fn for fn in p if fn.entry_label == "___invoke_delimited_cont___")
    fn_shift_handler_trampoline = next(fn for fn in p if fn.entry_label == "___shift_handler_trampoline___")
    main_body = fn_shift_handler_trampoline.body[fn_shift_handler_trampoline.start_label]
    main_body = ilist(
        ast.Move(t0, Label("___reset___conclusion")),
        ast.Move(ast.Offset(fp, -8), t0)
    ) + main_body
    # fn_shift_handler_trampoline.body[fn_shift_handler_trampoline.start_label] = main_body
    adjust_invoke_cont(fn_invoke_delimited_cont)

def adjust_shift(f: ast.Function):
    main_body = f.body[f.start_label]
    tmp_f = Id.fresh("f")
    main_body = ilist(
        ast.Move(tmp_f, a1),
        # a0 - sp of shift caller -- lower continuation delimiter 
        ast.Move(a0, fp),
        # ra of shift - resume location into shift's caller
        ast.Move(a1, ra),
        # a2 contains frame size of shift's caller
        ast.Call(Label("rt_capture_delimited_cont"), 2, "normal"),
        # set up frame for shift_handler_trampoline
        # since it's a normal function, a0 should be the closure of calling function
        # it's unneeded so we ignore a0 when calling the trampoline
        # a2 - the captured continuation
        ast.Move(a2, a0),
        # a1 - the function sent into the call to shift
        ast.Move(a1, tmp_f),
        # set sp and fp to those of the latest reset, therefore discarding the current stack
        ast.Move(a0, ast.Label("rt_reset_context")),
        ast.Move(a0, ast.Offset(a0, 0)),
        ast.Move(sp, ast.Offset(a0, 0)),
        ast.Move(fp, ast.Offset(a0, 8)),
        # ast.Move(ra, ast.Offset(fp, -16)),
        ast.Call(Label("___shift_handler_trampoline___"), 2, "normal"),
        ast.Jump(f.end_label))
    f.body[f.start_label] = main_body

def adjust_invoke_cont(f: ast.Function):
    main_body = f.body[f.start_label]
    main_body = ilist(
        # -24(fp) - argument for handler
        ast.Move(ast.Offset(fp, -24), a2),
        # a0 - cont object
        ast.Instr2("sub", a0, a1, ast.Const(1, '64bit')),
        ast.Move(ast.Offset(fp, -32), a0),
        # a1 - stack size
        ast.Instr2("add", a0, a0, ast.Const(24, '64bit')),
        ast.Move(a1, ast.Offset(a0, 0)),
        ast.Instr2("sll", a1, a1, ast.Const(2, '64bit')),
        # a2 - current position of pointer in cont's copy
        ast.Instr2("add", a2, a0, ast.Const(8, '64bit')),
        # a3 - current position of pointer on the stack
        ast.Instr2("sub", a3, sp, a1),
        # a4 - loop counter
        ast.Move(a4, ast.Const(0, '64bit')),
        # Jump to loop
        ast.Jump(Label("___invoke_delimited_cont___loop")),
        # ast.Call(Label("rt_invoke_delimited_cont"), 2, "normal"),
        # ast.Call(Label("print_int64"), 1, "normal"),
        # ast.Move(a0, ast.Const(5, '64bit')),
        # ast.Jump(f.end_label)
    )

    loop_body = ilist(
        ast.Branch("beq", a4, a1, Label("___invoke_delimited_cont___cont")),
        ast.Move(a5, ast.Offset(a2, 0)),
        ast.Move(ast.Offset(a3, 0), a5),
        ast.Instr2("add", a2, a2, ast.Const(8, '64bit')),
        ast.Instr2("add", a3, a3, ast.Const(8, '64bit')),
        ast.Instr2("add", a4, a4, ast.Const(8, '64bit')),
        ast.Jump(Label("___invoke_delimited_cont___loop"))
    )

    cont_body = ilist(
        # ast.Instr2("add", a0, sp, ast.Const(-16, '64bit')),
        # ast.Move(a0, ast.Offset(a0, 0)),
        # # ast.Move(a0, a3),
        # ast.Call(Label("print_int64"), 1, "normal"),
        # ast.Move(a0, ast.Const(500, '64bit')),
        ast.Move(a0, f.end_label),
        ast.Move(ast.Offset(sp, -8), a0),
        ast.Move(ast.Offset(sp, -16), fp),
        ast.Move(t0, ast.Offset(fp, -32)),
        ast.Instr2("add", t0, t0, ast.Const(8, '64bit')),
        ast.Move(t1, ast.Offset(t0, 0)),
        ast.Instr2("add", t0, t0, ast.Const(8, '64bit')),
        ast.Move(a1, ast.Offset(t0, 0)),
        ast.Move(a0, ast.Offset(fp, -24)),
        ast.Instr2("add", t0, t0, ast.Const(8, '64bit')),
        ast.Move(t0, ast.Offset(t0, 0)),
        ast.Instr2("sll", t0, t0, ast.Const(2, '64bit')),
        ast.Instr2("srl", t1, t1, ast.Const(1, '64bit')),
        ast.Instr2("sub", sp, sp, t0),
        ast.Instr2("add", fp, sp, t1),
        ast.JumpRegister(a1),
        ast.Jump(f.end_label)
    )
    f.body[f.start_label] = main_body
    f.body[Label("___invoke_delimited_cont___loop")] = loop_body
    f.body[Label("___invoke_delimited_cont___cont")] = cont_body