import ast_7_closures as src
import ast_8_alloc as tgt
from identifier import Id
from util.immutable_list import *

def alloc(p: src.Program) -> tgt.Program:
    return IList([alloc_decl(d) for d in p])

def alloc_decl(d: src.Decl) -> tgt.Decl:
    match d:
        case src.DFun(name, params, body):
            return tgt.DFun(name, params, alloc_stmts(body))

def alloc_stmts(ss: IList[src.Stmt]) -> IList[tgt.Stmt]:
    return IList([alloc_stmt(s) for s in ss])

def alloc_stmt(s: src.Stmt) -> tgt.Stmt:
    match s:
        case src.SExpr(e):
            e_out = alloc_expr(e)
            return tgt.SExpr(e_out)
        case src.SPrint(e):
            e_out = alloc_expr(e)
            return tgt.SPrint(e_out)
        case src.SPrintList(e):
            e_out = alloc_expr(e)
            return tgt.SPrintList(e_out)
        case src.SAssign(x, e):
            lhs = alloc_lhs(x)
            e_out = alloc_expr(e)
            return tgt.SAssign(lhs, e_out)
        case src.SIf(e, b1, b2):
            e_out = alloc_expr(e)
            b1_out = alloc_stmts(b1)
            b2_out = alloc_stmts(b2)
            return tgt.SIf(e_out, b1_out, b2_out)
        case src.SWhile(e, b):
            e_out = alloc_expr(e)
            b_out = alloc_stmts(b)
            return tgt.SWhile(e_out, b_out)
        case src.SReturn(e):
            e_out = alloc_expr(e)
            return tgt.SReturn(e_out)

def alloc_lhs(lhs: src.Lhs) -> tgt.Lhs:
    match lhs:
        case src.LId(x):
            return tgt.LId(x)
        case src.LSubscript(e, i):
            return tgt.LSubscript(alloc_expr(e), alloc_expr(i))

def alloc_expr(e: src.Expr) -> tgt.Expr:
    match e:
        case src.EConst(c, size):
            return tgt.EConst(c, size)
        case src.EVar(x):
            return tgt.EVar(x)
        case src.EInput():
            return tgt.EInput()
        case src.EOp1(op, e1):
            e1_out = alloc_expr(e1)
            return tgt.EOp1(op, e1_out)
        case src.EOp2(e1, op, e2):
            e1_out = alloc_expr(e1)
            e2_out = alloc_expr(e2)
            return tgt.EOp2(e1_out, op, e2_out)
        case src.EIf(e1, e2, e3):
            e1_out = alloc_expr(e1)
            e2_out = alloc_expr(e2)
            e3_out = alloc_expr(e3)
            return tgt.EIf(e1_out, e2_out, e3_out)
        case src.ETuple(es) | src.EList(es):
            body: IList[tgt.Stmt] = ilist()

            # We need 8 bytes for the garbage collector tag and
            # 8 bytes for each element as all our values currently
            # take 8 bytes (boolean, int, tuple pointer).
            num_words = 1 + len(es)
            num_bytes = num_words * 8

            # Translate entry expressions and assign the results to
            # new temporary variables.
            xs = []
            for e in es:
                e_out = alloc_expr(e)
                x = Id.fresh("tup")
                body += ilist(tgt.SAssign(tgt.LId(x), e_out))
                xs += [x]

            # Start a garbage collection if we're out of memory.
            body += ilist(
                tgt.SIf(
                    tgt.EOp2(
                        tgt.EOp2(tgt.EGlobal('gc_free_ptr'), '+', tgt.EConst(num_bytes, '64bit')),
                        '<',
                        tgt.EGlobal('gc_fromspace_end')
                    ),
                    ilist(),
                    ilist(tgt.SCollect(tgt.EConst(num_words, '64bit'))),
                )
            )

            # Allocate space for the tuple
            v = Id.fresh("v")
            body += ilist(tgt.SAssign(tgt.LId(v), tgt.EAllocate(tgt.EConst(len(es), '64bit'))))

            # Copy the entry values into the tuple
            for i, x in enumerate(xs):
                body += ilist(tgt.SAssign(tgt.LSubscript(tgt.EVar(v), tgt.EConst(i, '64bit')), tgt.EVar(x)))

            return tgt.EBegin(body, tgt.EVar(v))
        case src.ETupleAccess(e, i):
            return tgt.ETupleAccess(alloc_expr(e), i)
        case src.ETupleLen(e):
            return tgt.ETupleLen(alloc_expr(e))
        case src.EListAccess(e, i):
            i_out = alloc_expr(i)
            e_out = alloc_expr(e)
            
            v = Id.fresh("v")
            e_var = Id.fresh("e")
            i_var = Id.fresh("i")

            # Add runtime boundary checking
            body = ilist(
                tgt.SAssign(tgt.LId(e_var), e_out),
                tgt.SAssign(tgt.LId(i_var), i_out),
                tgt.SIf(
                    tgt.EOp2(
                        tgt.ETupleLen(tgt.EVar(e_var)),
                        '>',
                        tgt.EVar(i_var)
                    ),
                    ilist(
                        tgt.SIf(
                            tgt.EOp2(
                                tgt.EVar(i_var),
                                '>=',
                                tgt.EConst(0, '64bit')
                            ),
                            ilist(),
                            ilist(tgt.SExit())
                        )
                    ),
                    ilist(tgt.SExit())
                ),
                tgt.SAssign(tgt.LId(v), tgt.EListAccess(tgt.EVar(e_var), tgt.EVar(i_var)))
            )

            return tgt.EBegin(body, tgt.EVar(v))
        case src.EListAddition(e1, e2):
            e1_out = alloc_expr(e1)
            e2_out = alloc_expr(e2)

            l1 = Id.fresh("lst")
            l2 = Id.fresh("lst")
            l1_len = Id.fresh("list_len")
            l2_len = Id.fresh("list_len")
            new_len = Id.fresh("list_len")
            num_words = Id.fresh("nw")
            num_bytes = Id.fresh("nb")
            v = Id.fresh("v")
            loop_index = Id.fresh("i")
            list_index = Id.fresh("j")

            body = ilist(
                tgt.SAssign(tgt.LId(l1), e1_out),
                tgt.SAssign(tgt.LId(l2), e2_out),
                # Get lengths of the 2 lists
                tgt.SAssign(tgt.LId(l1_len), tgt.ETupleLen(tgt.EVar(l1))),
                tgt.SAssign(tgt.LId(l2_len), tgt.ETupleLen(tgt.EVar(l2))),
                tgt.SAssign(tgt.LId(new_len), tgt.EOp2(tgt.EVar(l1_len), "+", tgt.EVar(l2_len))),
                # Add 1 for the metadatafield
                tgt.SAssign(tgt.LId(num_words), tgt.EOp2(tgt.EVar(new_len), "+", tgt.EConst(1, '63bit'))),
                # All operations to this point were done on 63-bit integers
                # We shift right by one to get the original, 64-bit value
                tgt.SAssign(tgt.LId(num_words), tgt.EOp2(tgt.EVar(num_words), ">>", tgt.EConst(1, '64bit'))),
                # Multiply by 8 to obtain amount of bytes
                tgt.SAssign(tgt.LId(num_bytes), tgt.EOp2(tgt.EVar(num_words), "<<", tgt.EConst(3, '64bit'))),
                tgt.SIf(
                    tgt.EOp2(
                        tgt.EOp2(tgt.EGlobal('gc_free_ptr'), '+', tgt.EVar(num_bytes)),
                        '<',
                        tgt.EGlobal('gc_fromspace_end')
                    ),
                    ilist(),
                    ilist(tgt.SCollect(tgt.EVar(num_words))),
                ),
                # Allocate with the new length represented as 63-bit; select pass handles it
                tgt.SAssign(tgt.LId(v), tgt.EAllocate(tgt.EVar(new_len))),
                # Iterate through the original lists to populate the new list
                tgt.SAssign(tgt.LId(loop_index), tgt.EConst(0, '63bit')),
                tgt.SAssign(tgt.LId(list_index), tgt.EConst(0, '63bit')),
                tgt.SWhile(
                    tgt.EOp2(tgt.EVar(loop_index), "<", tgt.EVar(l1_len)),
                    ilist(
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(v), tgt.EVar(list_index)), tgt.EListAccess(tgt.EVar(l1), tgt.EVar(loop_index))),
                        tgt.SAssign(tgt.LId(loop_index), tgt.EOp2(tgt.EVar(loop_index), "+", tgt.EConst(1, '63bit'))),
                        tgt.SAssign(tgt.LId(list_index), tgt.EOp2(tgt.EVar(list_index), "+", tgt.EConst(1, '63bit')))
                    )
                ),
                tgt.SAssign(tgt.LId(loop_index), tgt.EConst(0, '64bit')),
                tgt.SWhile(
                    tgt.EOp2(tgt.EVar(loop_index), "<", tgt.EVar(l2_len)),
                    ilist(
                        tgt.SAssign(tgt.LSubscript(tgt.EVar(v), tgt.EVar(list_index)), tgt.EListAccess(tgt.EVar(l2), tgt.EVar(loop_index))),
                        tgt.SAssign(tgt.LId(loop_index), tgt.EOp2(tgt.EVar(loop_index), "+", tgt.EConst(1, '63bit'))),
                        tgt.SAssign(tgt.LId(list_index), tgt.EOp2(tgt.EVar(list_index), "+", tgt.EConst(1, '63bit')))
                    )
                ),
            )

            return tgt.EBegin(body, tgt.EVar(v))
        case src.ECall(e_func, e_args):
            return tgt.ECall(alloc_expr(e_func), alloc_exprs(e_args))
        case src.EFunRef(name):
            return tgt.EFunRef(name)
        case src.EBegin(ss, e):
            return tgt.EBegin(alloc_stmts(ss), alloc_expr(e))
        case src.ECaptureCont():
            return tgt.ECaptureCont()
        case src.EInvokeCont(e_cont, e_arg):
            e_cont_out = alloc_expr(e_cont)
            e_arg_out = alloc_expr(e_arg)
            return tgt.EInvokeCont(e_cont_out, e_arg_out)
            
def alloc_exprs(es: IList[src.Expr]) -> IList[tgt.Expr]:
    return IList([alloc_expr(e) for e in es])

