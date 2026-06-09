import ast_11_patched as ast
from identifier import Id
from label import Label
from register import *
from register_allocation import RegAllocOutput
from util.immutable_list import ilist, IList

def add_continuation_helpers(p: ast.Program, reg_allocs: dict[Label, RegAllocOutput]) -> (ast.Program, dict[Label, RegAllocOutput]):
    fn_shift = next(fn for fn in p if fn.entry_label == "___shift___")
    adjust_shift(fn_shift)
    fn_invoke_delimited_cont = next(fn for fn in p if fn.entry_label == "___invoke_delimited_cont___")
    fn_shift_handler_trampoline = next(fn for fn in p if fn.entry_label == "___shift_handler_trampoline___")
    main_body = fn_shift_handler_trampoline.body[fn_shift_handler_trampoline.start_label]
    main_body = ilist(
        ast.LoadAddress(t0, Label("___reset___conclusion")),
        ast.Load(t0, ast.Offset(fp, -8)),
    ) + main_body
    # fn_shift_handler_trampoline.body[fn_shift_handler_trampoline.start_label] = main_body
    adjust_invoke_cont(fn_invoke_delimited_cont)
    reg_allocs[Label("___shift___")].offset_sp = 32
    reg_allocs[Label("___invoke_delimited_cont___")].offset_sp = 32
    return (p, reg_allocs)

def adjust_shift(f: ast.Function):
    main_body = f.body[f.start_label]
    tmp_f = Id.fresh("f")
    main_body = ilist(
        ast.Store(a1, ast.Offset(fp, -24)),
        # a0 - sp of shift caller -- lower continuation delimiter 
        ast.RInstr("add", a0, zero, fp),
        # ra of shift - resume location into shift's caller
        ast.RInstr("add", a1, zero, ra),
        # a2 contains frame size of shift's caller
        ast.Call(Label("rt_capture_delimited_cont")),
        # set up frame for shift_handler_trampoline
        # since it's a normal function, a0 should be the closure of calling function
        # it's unneeded so we ignore a0 when calling the trampoline
        # a2 - the captured continuation
        ast.RInstr("add", a2, zero, a0),
        # a1 - the function sent into the call to shift
        ast.Load(a1, ast.Offset(fp, -24)),
        # set sp and fp to those of the latest reset, therefore discarding the current stack
        ast.LoadAddress(a0, ast.Label("rt_reset_context")),
        ast.Load(a0, ast.Offset(a0, 0)),
        ast.Load(sp, ast.Offset(a0, 0)),
        ast.Load(fp, ast.Offset(a0, 8)),
        # ast.Move(ra, ast.Offset(fp, -16)),
        ast.Call(Label("___shift_handler_trampoline___")),
        ast.Jump(f.end_label))
    f.body[f.start_label] = main_body

def adjust_invoke_cont(f: ast.Function):
    main_body = f.body[f.start_label]
    main_body = ilist(
        # -24(fp) - argument for handler
        ast.Store(a2, ast.Offset(fp, -24)),
        # a0 - cont object
        ast.IInstr2("addi", a0, a1, -1),
        ast.Store(a0, ast.Offset(fp, -32)),
        # a1 - stack size
        ast.IInstr2("addi", a0, a0, 24),
        ast.Load(a1, ast.Offset(a0, 0)),
        ast.IInstr2("slli", a1, a1, 2),
        # a2 - current position of pointer in cont's copy
        ast.IInstr2("addi", a2, a0, 8),
        # a3 - current position of pointer on the stack
        ast.RInstr("sub", a3, sp, a1),
        # a4 - loop counter
        ast.IInstr1("li", a4, 0),
        # Jump to loop
        ast.Jump(Label("___invoke_delimited_cont___loop")),
        # ast.Call(Label("rt_invoke_delimited_cont"), 2, "normal"),
        # ast.Call(Label("print_int64"), 1, "normal"),
        # ast.Move(a0, ast.Const(5, '64bit')),
        # ast.Jump(f.end_label)
    )

    loop_body = ilist(
        ast.Branch("beq", a4, a1, Label("___invoke_delimited_cont___cont")),
        ast.Load(a5, ast.Offset(a2, 0)),
        ast.Store(a5, ast.Offset(a3, 0)),
        ast.IInstr2("addi", a2, a2, 8),
        ast.IInstr2("addi", a3, a3, 8),
        ast.IInstr2("addi", a4, a4, 8),
        ast.Jump(Label("___invoke_delimited_cont___loop"))
    )

    cont_body = ilist(
        # ast.Instr2("add", a0, sp, ast.Const(-16, '64bit')),
        # ast.Move(a0, ast.Offset(a0, 0)),
        # # ast.Move(a0, a3),
        # ast.Call(Label("print_int64"), 1, "normal"),
        # ast.Move(a0, ast.Const(500, '64bit')),
        ast.LoadAddress(a0, f.end_label),
        ast.Store(a0, ast.Offset(sp, -8)),
        ast.Store(fp, ast.Offset(sp, -16)),
        ast.Load(t0, ast.Offset(fp, -32)),
        ast.IInstr2("addi", t0, t0, 8),
        ast.Load(t1, ast.Offset(t0, 0)),
        ast.IInstr2("addi", t0, t0, 8),
        ast.Load(a1, ast.Offset(t0, 0)),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.IInstr2("addi", t0, t0, 8),
        ast.Load(t0, ast.Offset(t0, 0)),
        ast.IInstr2("slli", t0, t0, 2),
        ast.IInstr2("srli", t1, t1, 1),
        ast.RInstr("sub", sp, sp, t0),
        ast.RInstr("add", fp, sp, t1),
        ast.JumpIndirect(a1, 0),
        ast.Jump(f.end_label)
    )
    f.body[f.start_label] = main_body
    f.body[Label("___invoke_delimited_cont___loop")] = loop_body
    f.body[Label("___invoke_delimited_cont___cont")] = cont_body