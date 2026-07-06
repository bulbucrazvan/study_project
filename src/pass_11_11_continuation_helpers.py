import ast_11_patched as ast
from identifier import Id
from label import Label
from register import *
from register_allocation import RegAllocOutput
from util.immutable_list import ilist, IList

NR_CALLEE_SAVED = 11
CONT_FIXED_SIZE = 32

def add_continuation_helpers(p: ast.Program, reg_allocs: dict[Label, RegAllocOutput]) -> (ast.Program, dict[Label, RegAllocOutput]):
    for f in p:
        match f.entry_label:
            case "___reset___":
                adjust_reset(f, reg_allocs)
            case "___shift_handler_trampoline___":
                adjust_shift_handler_trampoline(f, reg_allocs)
            case "___shift___":
                adjust_shift(f, reg_allocs)
            case "___invoke_delimited_cont___":
                adjust_invoke_cont(f, reg_allocs)
            case "___callcc___":
                # out += ilist(
                #     tgt.DAlign(8),
                #     tgt.Label("___invoke_cont_cleanup___"), 
                #     tgt.Load(Register("sp"), tgt.Offset(Register("a0"), 8)),
                #     tgt.Load(Register("fp"), tgt.Offset(Register("a0"), 16)),
                #     tgt.Load(Register("a0"), tgt.Offset(Register("a0"), 24)),
                #     tgt.Jump(Label("___callcc____conclusion"))
                # )
                adjust_callcc(f)
    # adjust_shift(p, reg_allocs)
    # adjust_invoke_cont(p, reg_allocs)
    # adjust_shift_handler_trampoline(p, reg_allocs)
    # adjust_reset(p, reg_allocs)
    return (p, reg_allocs)

def adjust_reset(f: ast.Function, reg_allocs):
    # fn: ast.Function = next(fn for fn in p if fn.entry_label == "___reset___")
    main_body = f.body[f.start_label]
    main_body = ilist(
        # a1 - the function closure passed to reset()
        ast.Store(a1, ast.Offset(fp, -24)),
        ast.RInstr("add", a0, zero, fp),
        ast.RInstr("add", a1, zero, sp),
        ast.LoadAddress(a2, Label("___reset___resume")),
        ast.Call(Label("rt_push_reset_delimiter")),
        # closure is (num_elems, f_address), so we have to extract the address
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Load(a1, ast.Offset(a0, 7)),
        ast.CallIndirect(a1),
        ast.Jump(Label("___reset___resume"))
    )
    resume_body = ilist(
        ast.Store(a0, ast.Offset(fp, -24)),
        ast.Call(Label("rt_pop_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Jump(f.end_label)
    )
    f.body[f.start_label] = main_body
    f.body[Label("___reset___resume")] = resume_body
    reg_allocs[f.entry_label].offset_sp = 32

def adjust_shift_handler_trampoline(f: ast.Function, reg_allocs):
    # fn: ast.Function = next(fn for fn in p if fn.entry_label == "___shift_handler_trampoline___")
    main_body = f.body[f.start_label]
    # main_body = ilist(
    #     ast.LoadAddress(t0, Label("rt_reset_context")),
    #     # t0 now only contains the address, so we indirect once more to get the actual object
    #     ast.Load(t0, ast.Offset(t0, 0)),
    #     # load current boundary ra
    #     ast.Load(t0, ast.Offset(t0, 16)),
    #     # current boundary can either be pushed from reset() or invoke_cont()
    #     # cur_bondary_ra then contains either the address to reset's or invoke_cont's cleanup label
    #     # we store it in this frame's ra so we can return to the correct spot
    #     ast.Store(t0, ast.Offset(fp, -8)),
    #     # a0 gets the function closure given to shift()
    #     ast.RInstr("add", a0, zero, a1),
    #     # a1 gets the captured continuation
    #     ast.RInstr("add", a1, zero, a2),
    #     # extract the actual function address from the closure and call it as a normal function
    #     # as it's a normal function, it expects a0 to be a function closure and a1... the actual arguments
    #     ast.Load(a2, ast.Offset(a0, 7)),
    #     ast.CallIndirect(a2),
    #     ast.Jump(f.end_label)
    # )
    main_body = ilist(
        ast.LoadAddress(t0, Label("rt_reset_context")),
        # t0 now only contains the address, so we indirect once more to get the actual object
        ast.Load(t0, ast.Offset(t0, 0)),
        # load current boundary ra
        ast.Load(t0, ast.Offset(t0, 16)),
        # current boundary can either be pushed from reset() or invoke_cont()
        # cur_bondary_ra then contains either the address to reset's or invoke_cont's cleanup label
        # we store it in this frame's ra so we can return to the correct spot
        ast.Store(t0, ast.Offset(fp, -8)),
    ) + main_body
    f.body[f.start_label] = main_body
    # reg_allocs[f.entry_label].offset_sp = 32

def adjust_shift(f: ast.Function, reg_allocs):
    # fn = next(fn for fn in p if fn.entry_label == "___shift___")
    store_callee_saved = ilist(
        # store callee-saved registers in pre-allocated space   
        ast.RInstr("addi", t0, a0, CONT_FIXED_SIZE - 1),
        ast.Store(s1, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s2, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s3, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s4, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s5, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s6, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s7, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s8, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s9, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s10, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Store(s11, ast.Offset(t0, 0)),
    )
    main_body = f.body[f.start_label]
    main_body = ilist(
        # a1 contains function given to shift()
        ast.Store(a1, ast.Offset(fp, -24)),
        # a0 - sp of shift caller(shift's fp) -- lower continuation delimiter 
        ast.RInstr("add", a0, zero, fp),
        ast.RInstr("add", a1, zero, sp),
        # ra of shift - resume location into shift's caller
        ast.RInstr("add", a2, zero, ra),
        ast.Call(Label("rt_capture_delimited_cont")))
    main_body += store_callee_saved + ilist(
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
        # call shift_handler_trampoline, thus creating a normal call frame in place of shift's frame
        ast.Call(Label("___shift_handler_trampoline___")),
        ast.Jump(f.end_label))
    
    f.body[f.start_label] = main_body
    reg_allocs[f.entry_label].offset_sp = 32

def adjust_invoke_cont(f: ast.Function, reg_allocs):
    # f = next(fn for fn in p if fn.entry_label == "___invoke_delimited_cont___")
    main_body = f.body[f.start_label]
    main_body = ilist(
        # -24(fp) - argument for handler
        ast.Store(a2, ast.Offset(fp, -24)),
        # a0 - cont object; subtract 1 to remove gc tag
        ast.IInstr2("addi", a0, a1, -1),
        ast.Store(a0, ast.Offset(fp, -32)),
        ast.RInstr("add", a0, zero, fp),
        ast.RInstr("add", a1, zero, sp),
        ast.LoadAddress(a2, Label("___invoke_delimited_cont___resume")),
        ast.Call(Label("rt_push_reset_delimiter")),
        # t0 - continuation object
        ast.Load(t0, ast.Offset(fp, -32)),
        # t1 - stack size
        ast.IInstr2("addi", a0, t0, 24),
        ast.Load(t1, ast.Offset(a0, 0)),
        # stack size is stored in words, and shifted left by 1 to avoid gc
        # shift left by another 2 to get the stack size in bytes
        ast.IInstr2("slli", t1, t1, 2),
        # a2 - current position of pointer in cont's copy
        ast.IInstr2("addi", a2, t0, CONT_FIXED_SIZE + NR_CALLEE_SAVED * 8),
        # a3 - current position of pointer on the stack -- starting from the bottom
        ast.RInstr("sub", a3, sp, t1),
        # a4 - loop counter
        ast.IInstr1("li", a4, 0),
        # Jump to loop
        ast.Jump(Label("___invoke_delimited_cont___loop")),
    )

    loop_body = ilist(
        # Loop until the loop counter equals the stored stack size
        ast.Branch("beq", a4, t1, Label("___invoke_delimited_cont___cont")),
        # load the stored stack value and store it on the stack
        ast.Load(a5, ast.Offset(a2, 0)),
        ast.Store(a5, ast.Offset(a3, 0)),
        # Forward all loop variables
        ast.IInstr2("addi", a2, a2, 8),
        ast.IInstr2("addi", a3, a3, 8),
        ast.IInstr2("addi", a4, a4, 8),
        ast.Jump(Label("___invoke_delimited_cont___loop"))
    )

    cont_body = ilist(
        # as a continuation can contain multiple call frames, we need to update the fp in each of them
        # t2 - number of stored frames; right shift by 1 to remove gc tag
        ast.RInstr("addi", a0, t0, 8),
        ast.Load(t2, ast.Offset(a0, 0)),
        ast.IInstr2("srli", t2, t2, 1),
        # a0 - beginning location of frame sizes
        # skip the first 4 words of continuation and then the copied stack -- t1 is stack size 
        ast.RInstr("addi", a0, t0, CONT_FIXED_SIZE + NR_CALLEE_SAVED * 8),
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

    load_callee_saved = ilist(
        ast.RInstr("addi", a0, t0, CONT_FIXED_SIZE),
        ast.Load(s1, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s2, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s3, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s4, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s5, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s6, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s7, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s8, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s9, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s10, ast.Offset(a0, 0)),
        ast.RInstr("addi", a0, a0, 8),
        ast.Load(s11, ast.Offset(a0, 0)),
    )
    cont_body_2 = load_callee_saved + ilist(
        # t0 - continuation object
        # t1 - stack size
        # a1 - frame size of bottom-most frame (shift caller)  
        ast.LoadAddress(a0, Label("___invoke_delimited_cont___resume")),
        # -8(sp) - location of ra in next frame. overwrite with the above as a resume loc
        ast.Store(a0, ast.Offset(sp, -8)),
        # -16(sp) - location of prev fp in next frame. write current fp in it
        ast.Store(fp, ast.Offset(sp, -16)),
        # t2 - shift_ra i.e. resume location
        ast.IInstr2("addi", a0, t0, 16),
        ast.Load(t2, ast.Offset(a0, 0)),
        # a0 - invocation argument (result)
        ast.Load(a0, ast.Offset(fp, -24)),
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
    reg_allocs[f.entry_label].offset_sp = 32

def adjust_callcc(f: ast.Function):
    f.body[Label("___callcc___invoke_cont_cleanup___")] = ilist(
        ast.Load(Register("sp"), ast.Offset(Register("a0"), 8)),
        ast.Load(Register("fp"), ast.Offset(Register("a0"), 16)),
        ast.Load(Register("a0"), ast.Offset(Register("a0"), 24)),
        ast.Jump(Label("___callcc____conclusion"))
    )

def adjust_invoke_cont_runtime(f: ast.Function, reg_allocs):
    main_body = f.body[f.start_label]

    load_callee_saved = ilist(
        ast.RInstr("addi", t0, a1, CONT_FIXED_SIZE),
        ast.Load(s1, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s2, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s3, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s4, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s5, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s6, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s7, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s8, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s9, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s10, ast.Offset(t0, 0)),
        ast.RInstr("addi", t0, t0, 8),
        ast.Load(s11, ast.Offset(t0, 0)),
    )

    main_body = ilist(
        # a0 - resume location
        ast.LoadAddress(a0, Label("___invoke_delimited_cont___resume")),
        # a1 - continuation object (passed to this function call), we remove gc tac
        ast.IInstr2("addi", a1, a1, -1),
        # a2 - invocation argument (passed to this function call)
        # a3 - current sp
        ast.RInstr("add", a3, zero, sp),
        # a4 - current fp
        ast.RInstr("add", a4, zero, fp),
    )
    main_body += load_callee_saved + ilist(
        # t0 - stored stack size
        ast.RInstr("addi", t0, a1, 24),
        ast.Load(t0, ast.Offset(t0, 0)),
        # stack size is stored in words and gc-tagged; shift left by 2 to convert to bytes
        ast.IInstr2("slli", t0, t0, 2),  
        # decrement sp by stack size to create trampoline for C frame
        ast.RInstr("sub", sp, sp, t0),
        # we need to get frame size of bottom-most stored frame now to calculate correct fp
        # first extract number of frames and get correct representation of it in words
        ast.RInstr("addi", t2, a1, 8),
        ast.Load(t2, ast.Offset(t2, 0)),
        ast.IInstr2("slli", t2, t2, 2),
        # get to the location of the stored frame sizes in the continuation object
        ast.RInstr("addi", t1, a1, CONT_FIXED_SIZE + (NR_CALLEE_SAVED * 8) - 8),
        ast.RInstr("add", t1, t0, t1),
        ast.RInstr("add", t1, t2, t1),
        ast.Load(t1, ast.Offset(t1, 0)),
        # t1 now contains the frame size of bottom-most frame, stored in words. adjust fp
        ast.RInstr("add", fp, t1, sp),
        # a5 - sp of bottom-most restored stack frame
        ast.RInstr("add", a5, zero, sp),
        ast.RInstr("add", a6, zero, fp),
        # call C runtime function
        ast.Call(Label("rt_invoke_delimited_cont")),
        ast.IInstr2("addi", a0, a0, 8),
        ast.Load(sp, ast.Offset(a0, 0)),
        ast.IInstr2("addi", a0, a0, 8),
        ast.Load(fp, ast.Offset(a0, 0)),
        ast.IInstr2("addi", a0, a0, 8),
        ast.Load(t0, ast.Offset(a0, 0)),
        ast.IInstr2("addi", a0, a0, 8),
        ast.Load(a0, ast.Offset(a0, 0)),
        ast.JumpIndirect(t0, 0)
    )

    resume_body = ilist(
        ast.Store(a0, ast.Offset(fp, -24)),
        ast.Call(Label("rt_pop_reset_delimiter")),
        ast.Load(a0, ast.Offset(fp, -24)),
        ast.Jump(f.end_label)
    )

    f.body[f.start_label] = main_body
    f.body[Label("___invoke_delimited_cont___resume")] = resume_body
    reg_allocs[f.entry_label].offset_sp = 32

