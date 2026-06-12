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
    adjust_invoke_cont(fn_invoke_delimited_cont)
    adjust_shift_handler_trampoline(p, reg_allocs)
    adjust_reset(p, reg_allocs)
    reg_allocs[Label("___shift___")].offset_sp = 32
    reg_allocs[Label("___invoke_delimited_cont___")].offset_sp = 32
    return (p, reg_allocs)

def adjust_reset(p: ast.Program, reg_allocs):
    fn: ast.Function = next(fn for fn in p if fn.entry_label == "___reset___")
    main_body = fn.body[fn.start_label]
    main_body = ilist(
        ast.Store(a1, ast.Offset(fp, -24)),
        ast.RInstr("add", a0, zero, fp),
        ast.RInstr("add", a1, zero, sp),
        ast.LoadAddress(a2, Label("___reset___resume")),
        ast.Call(Label("rt_push_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Load(a1, ast.Offset(a0, 7)),
        ast.CallIndirect(a1),
        ast.Jump(Label("___reset___resume"))
    )
    resume_body = ilist(
        ast.Store(a0, ast.Offset(fp, -24)),
        ast.Call(Label("rt_pop_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Jump(fn.end_label)
    )
    fn.body[fn.start_label] = main_body
    fn.body[Label("___reset___resume")] = resume_body
    reg_allocs[fn.entry_label].offset_sp = 32

def adjust_shift_handler_trampoline(p: ast.Program, reg_allocs):
    fn: ast.Function = next(fn for fn in p if fn.entry_label == "___shift_handler_trampoline___")
    main_body = fn.body[fn.start_label]
    main_body = ilist(
        ast.LoadAddress(t0, Label("rt_reset_context")),
        ast.Load(t0, ast.Offset(t0, 0)),
        ast.Load(t0, ast.Offset(t0, 16)),
        ast.Store(t0, ast.Offset(fp, -8)),
        ast.RInstr("add", a0, zero, a1),
        ast.RInstr("add", a1, zero, a2),
        ast.Load(a2, ast.Offset(a0, 7)),
        ast.CallIndirect(a2),
        ast.Jump(fn.end_label)
    )
    fn.body[fn.start_label] = main_body
    reg_allocs[fn.entry_label].offset_sp = 32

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
        ast.RInstr("add", a0, zero, fp),
        ast.RInstr("add", a1, zero, sp),
        ast.LoadAddress(a2, Label("___invoke_delimited_cont___resume")),
        ast.Call(Label("rt_push_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -32)),
        ast.RInstr("add", a1, zero, sp),
        ast.RInstr("add", a2, zero, fp),
        ast.Call(Label("print_int64")),
        # t0 - continuation object
        ast.Load(t0, ast.Offset(fp, -32)),
        # t1 - stack size
        ast.IInstr2("addi", a0, t0, 24),
        ast.Load(t1, ast.Offset(a0, 0)),
        # stack size is stored in words, and shifted left by 1 to avoid gc
        # shift left by another 2 to get the stack size in bytes
        ast.IInstr2("slli", t1, t1, 2),
        # a2 - current position of pointer in cont's copy
        ast.IInstr2("addi", a2, t0, 32),
        # a3 - current position of pointer on the stack
        ast.RInstr("sub", a3, sp, t1),
        # a4 - loop counter
        ast.IInstr1("li", a4, 0),
        # Jump to loop
        ast.Jump(Label("___invoke_delimited_cont___loop")),
    )

    loop_body = ilist(
        ast.Branch("beq", a4, t1, Label("___invoke_delimited_cont___cont")),
        ast.Load(a5, ast.Offset(a2, 0)),
        ast.Store(a5, ast.Offset(a3, 0)),
        ast.IInstr2("addi", a2, a2, 8),
        ast.IInstr2("addi", a3, a3, 8),
        ast.IInstr2("addi", a4, a4, 8),
        ast.Jump(Label("___invoke_delimited_cont___loop"))
    )

    cont_body = ilist(
        # t2 - number of stored frames; right shift by 1 to remove gc tag
        ast.RInstr("addi", a0, t0, 8),
        ast.Load(t2, ast.Offset(a0, 0)),
        ast.IInstr2("srli", t2, t2, 1),
        # a0 - beginning location of frame sizes
        # skip the first 4 words of continuation and then the copied stack -- t1 is stack size 
        ast.RInstr("addi", a0, t0, 32),
        ast.RInstr("add", a0, a0, t1),
        # frame sizes stored top to bottom -- store current frame size in a1
        ast.Load(a1, ast.Offset(a0, 0)),
        # a2 - current frame fp -- starts with this frame's sp
        ast.RInstr("add", a2, zero, sp),
        # a3 - current frame sp -- computed using (curr_fp - curr_frame_size)
        ast.RInstr("sub", a3, a2, a1),
        # a4 - loop index -- start with 1 as we skip the first frame
        ast.IInstr1("li", a4, 1),
        ast.Jump(Label("___invoke_delimited_cont___loop_2"))
    )

    loop_body_2 = ilist(
        ast.Branch("beq", a4, t2, Label("___invoke_delimited_cont___cont_2")),
        # (-16)curr_sp = curr_fp
        ast.Store(a2, ast.Offset(a3, -16)),
        # cur_fp -= cur_frame_size
        ast.RInstr("sub", a2, a2, a1),
        # a0 loops through stored frame sizes -- get next one and store in a1
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(a1, ast.Offset(a0, 0)),
        # cur_sp -= cur_frame_size
        ast.RInstr("sub", a3, a3, a1),
        # increment loop index
        ast.RInstr("addi", a4, a4, 1),
        ast.Jump(Label("___invoke_delimited_cont___loop_2"))
    )

    cont_body_2 = ilist(
        # t0 - continuation object
        # t1 - stack size
        # a1 - frame size of bottom-most frame (shift caller)
        ast.LoadAddress(a0, Label("___invoke_delimited_cont___resume")),
        # -8(sp) - location of ra in next frame. overwrite with the above as a resume loc
        ast.Store(a0, ast.Offset(sp, -8)),
        # -16(sp) - location of prev fp in next frame. write current fp in it
        ast.Store(fp, ast.Offset(sp, -16)),
        ast.IInstr2("addi", a0, t0, 16),
        # t2 - shift_ra i.e. resume location
        ast.Load(t2, ast.Offset(a0, 0)),
        # a0 - invocation argument (result)
        ast.Load(a0, ast.Offset(fp, -24)),
        # t2 - shift caller frame size
        # ast.IInstr2("addi", a5, t0, 8),
        # ast.Load(t2, ast.Offset(a5, 0)),
        # t0 - stack size
        # ast.Load(t0, ast.Offset(t0, 0)),
        
        # ast.IInstr2("slli", t0, t0, 2),
        # shift caller frame size is stored in bytes but left-shifted by 1 to avoid gc
        # right shift it back by 1
        # ast.IInstr2("srli", t2, t2, 1),
        # subtract the stack_size from sp
        ast.RInstr("sub", sp, sp, t1),
        # and then adjust the fp by adding the bottom-most frame's size to sp
        ast.RInstr("add", fp, sp, a1),
        ast.JumpIndirect(t2, 0)
    )
    resume_body = ilist(
        ast.Store(a0, ast.Offset(fp, -24)),
        ast.Call(Label("rt_pop_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Jump(f.end_label)
    )
    f.body[f.start_label] = main_body
    f.body[Label("___invoke_delimited_cont___loop")] = loop_body
    f.body[Label("___invoke_delimited_cont___cont")] = cont_body
    f.body[Label("___invoke_delimited_cont___loop_2")] = loop_body_2
    f.body[Label("___invoke_delimited_cont___cont_2")] = cont_body_2
    f.body[Label("___invoke_delimited_cont___resume")] = resume_body