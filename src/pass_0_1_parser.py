from dataclasses import dataclass
from typing import Any, Sequence
import ast

from ast_1_python import *
from identifier import Id
from util.immutable_list import IList, ilist
from types_ import ObjectType
from type_checker import fresh_type_var

@dataclass(frozen=True)
class ParseError(Exception):
    pass

@dataclass(frozen=True)
class UnsupportedFeature(ParseError):
    node: Any

    def __str__(self) -> str:
        return f"Found unsupported AST node {self.node} that represents `{ast.unparse(self.node)}`\n\n `{ast.dump(self.node, indent=4)}`"

@dataclass(frozen=True)
class IllegalName(ParseError):
    name: str

    def __str__(self) -> str:
        return f"The `name` {self.name} is not a valid variable name, use only letters and numbers"

def map_node(node: ast.AST) -> Any:
    match node:
        case ast.Add():
            return "+"
        case ast.Sub() | ast.USub():
            return "-"
        case ast.Eq():
            return "=="
        case ast.NotEq():
            return "!="
        case ast.Lt():
            return "<"
        case ast.LtE():
            return "<="
        case ast.Gt():
            return ">"
        case ast.GtE():
            return ">="
        case ast.And():
            return "and"
        case ast.Or():
            return "or"
        case ast.Not():
            return "not"
        case ast.Is():
            return "is"
        case ast.Constant(value) if type(value) is int or type(value) is bool:
            return EConst(value)
        case ast.Name(id, _):
            if not all([(c.isalnum() or c == "_") for c in id]):
                raise IllegalName(id)
            return EVar(Id(id))
        case ast.UnaryOp(op, operand):
            return EOp1(map_node(op), map_node(operand))
        case ast.BinOp(left, op, right) | ast.BoolOp(op, [left, right]) | ast.Compare(left, [op], [right]):
            return EOp2(map_node(left), map_node(op), map_node(right))
        case ast.If(test, body, orelse):
            return SIf(map_node(test), map_nodes(body), map_nodes(orelse))
        case ast.IfExp(test, body, orelse):
            return EIf(map_node(test), map_node(body), map_node(orelse))
        case ast.While(test, body, []):
            return SWhile(map_node(test), map_nodes(body))
        case ast.Assign([ast.Name(x)], value, _):
            return SAssign(LId(Id(x)), None, map_node(value))
        case ast.Assign([ast.Subscript(e, i, _)], value, _):
            return SAssign(LSubscript(map_node(e), map_node(i)), None, map_node(value))
        case ast.AnnAssign(ast.Name(x), ty, value) if value is not None:
            return SAssign(LId(Id(x)), map_type_node(ty), map_node(value))
        case ast.Call(ast.Name("input_int"), [], keywords) if len(keywords) == 0:
            return EInput()
        case ast.Call(ast.Name("callcc"), [arg], keywords) if len(keywords) == 0:
            return ECallCC(map_node(arg))
        case ast.Call(ast.Name("reset"), [arg], keywords) if len(keywords) == 0:
            return EReset(map_node(arg))
        case ast.Call(ast.Name("shift"), [arg], keywords) if len(keywords) == 0:
            return EShift(map_node(arg))
        case ast.Expr(ast.Call(ast.Name("print"), [arg], keywords)) if len(keywords) == 0:
            return SPrint(map_node(arg))
        case ast.Tuple(elts, _):
            return ETuple(map_nodes(elts))
        case ast.Subscript(e, index, _):
            return EObjectAccess(map_node(e), map_node(index), ObjectType.TUPLE)
        case ast.List(elts, _):
            return EList(map_nodes(elts))
        case ast.Call(ast.Name("len"), [arg], keywords) if len(keywords) == 0:
            return ETupleLen(map_node(arg))
        case ast.Expr(value):
            return SExpr(map_node(value))
        case ast.FunctionDef(name, args, body, decorators, returns, _, _):
            params: list[tuple[Id, Type]] = []
            for a in args.args:
                if a.annotation is None:
                    raise UnsupportedFeature(node)
                else:
                    params.append((Id(a.arg), map_type_node(a.annotation)))
            if returns is None:
                ret_ty: Type = TNone()
            else:
                ret_ty = map_type_node(returns)
            if decorators:
                match decorators:
                    case [ast.Call(ast.Name("answer_types"), [in_ty, out_ty])]:
                        ans_in = map_type_node(in_ty)
                        ans_out = map_type_node(out_ty)
                    case _:
                        raise UnsupportedFeature(node)
            else:
                ans_in = TNone()
                ans_out = TNone()
            return DFun(Id(name), IList(params), ret_ty, map_nodes(body), ans_in, ans_out)
        case ast.Return(e):
            match e:
                case None:
                    return SReturn(EConst(None))
                case _:
                    return SReturn(map_node(e))
        case ast.Lambda(args, body):
            prms = IList([Id(a.arg) for a in args.args])
            return ELambda(prms, map_node(body))
        case ast.Call(e, args, keywords) if len(keywords) == 0:
            return ECall(map_node(e), map_nodes(args), CallType.NORMAL)
        case ast.ClassDef(name, _, _, body, _):
            params = []
            for s in body:
                match s:
                    case ast.AnnAssign(ast.Name(id, _), annot, None, _):
                        params.append((Id(id), map_type_node(annot)))
                    case ast.Pass():
                        if params:
                            raise UnsupportedFeature(node)
                        break
                    case _:
                        raise UnsupportedFeature(node)
            return SClass(Id(name), IList(params))
        case ast.Attribute(e, id):
            return EField(map_node(e), Id(id))
        case ast.Yield(arg):
            return EYield(map_node(arg))
        case _:
            raise UnsupportedFeature(node)

def map_nodes(nodes: Sequence[Any]) -> IList[Any]:
    return IList([map_node(node) for node in nodes])

def map_type_node(node: ast.AST) -> Type:
    match node:
        case ast.Name("int", _):
            return TInt()
        case ast.Name("bool", _):
            return TBool()
        case ast.Name("None", _) | None:
            return TNone()
        case ast.Name("Never", _):
            return TNever()
        # I don't think the above case ever executes, None is treated as a Const in python's AST
        case ast.Constant(None):
            return TNone()
        case ast.Name(name, _):
            return TClass(Id(name))
        case ast.Subscript(ast.Name("tuple"), sl):
            match sl:
                case ast.Tuple(sls):
                    return TTuple(map_type_nodes(sls))
                case _:
                    return TTuple(ilist(map_type_node(sl)))
        case ast.Subscript(ast.Name("list"), sl):
            return TList(map_type_node(sl))
        case ast.Subscript(ast.Name("Callable"), ast.Tuple([ast.List(params), ret, ans_in, ans_out])):
            return TCallable(map_type_nodes(params), map_type_node(ret), map_type_node(ans_in), map_type_node(ans_out))
        case ast.Subscript(ast.Name("Callable"), ast.Tuple([ast.List(params), ret])):
            ret_ty = map_type_node(ret)
            return TCallable(map_type_nodes(params), ret_ty, TVar(fresh_type_var()), TVar(fresh_type_var()))
        case ast.Subscript(ast.Name("Cont"), inp):
            return TCont(map_type_node(inp))
        case ast.Subscript(ast.Name("DCont"), ast.Tuple([in_ty, out_ty])):
            return TDelimCont(map_type_node(in_ty), map_type_node(out_ty), TVar(fresh_type_var()), TVar(fresh_type_var()))
        case ast.Subscript(ast.Name("Generator"), ast.Tuple([in_ty, out_ty])):
            return TGenerator(map_type_node(in_ty), map_type_node(out_ty), TVar(fresh_type_var()), TVar(fresh_type_var()))
        case _:
            raise UnsupportedFeature(node)

def map_type_nodes(nodes: Sequence[Any]) -> IList[Type]:
    return IList([map_type_node(node) for node in nodes])

def parse(src_str: str) -> Program:
    return Program(map_nodes(ast.parse(src_str).body))

### TEST
tst = """
def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

def flatten(l: list[list[int]]) -> list[int]:
    res: list[int] = []
    i = 0 
    while i < len(l):
        res = res + l[i]
        i = i + 1
    return res

def loop(l: list[int], n: int) -> list[int]:
    if len(l) == 0:
        res: list[int] = []
        return res
    first = l[0]
    rest = tail(l)
    if n == 0:
        f: Callable[[Callable[[list[int]], list[int]]], list[int]] = lambda k: [first] + k(rest)
        return shift(f)
    return [first] + loop(rest, n-1)

def take(l: list[int], n: int) -> list[int]:
    f: Callable[[], list[int]] = lambda: loop(l, n)
    return reset(f)

x = [0, 1, 2, 3, 4]
y = take(x, 3)
print(y)


        
"""
