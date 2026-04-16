from dataclasses import dataclass
from typing import Any, Sequence
import ast

from ast_1_python import *
from identifier import Id
from util.immutable_list import IList, ilist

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
        case ast.Assign([ast.Subscript(e, ast.Constant(int(i)), _)], value, _):
            return SAssign(LSubscript(map_node(e), i), None, map_node(value))
        case ast.AnnAssign(ast.Name(x), ty, value) if value is not None:
            return SAssign(LId(Id(x)), map_type_node(ty), map_node(value))
        case ast.Call(ast.Name("input_int"), [], keywords) if len(keywords) == 0:
            return EInput()
        case ast.Call(ast.Name("callcc"), [arg], keywords) if len(keywords) == 0:
            return ECallCC(map_node(arg))
        case ast.Expr(ast.Call(ast.Name("print"), [arg], keywords)) if len(keywords) == 0:
            return SPrint(map_node(arg))
        case ast.Tuple(elts, _):
            return ETuple(map_nodes(elts))
        case ast.Subscript(e, ast.Constant(int(i)), _):
            return ETupleAccess(map_node(e), i)
        case ast.Call(ast.Name("len"), [arg], keywords) if len(keywords) == 0:
            return ETupleLen(map_node(arg))
        case ast.Expr(value):
            return SExpr(map_node(value))
        case ast.FunctionDef(name, args, body, _, returns, _, _):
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
            return DFun(Id(name), IList(params), ret_ty, map_nodes(body))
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
            return ECall(map_node(e), map_nodes(args), False)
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
        case ast.Subscript(ast.Name("Callable"), ast.Tuple([ast.List(params), ret])):
            return TCallable(map_type_nodes(params), map_type_node(ret))
        case ast.Subscript(ast.Name("Cont"), inp):
            return TCont(map_type_node(inp))
        case _:
            raise UnsupportedFeature(node)

def map_type_nodes(nodes: Sequence[Any]) -> IList[Type]:
    return IList([map_type_node(node) for node in nodes])

def parse(src_str: str) -> Program:
    return Program(map_nodes(ast.parse(src_str).body))

### TEST
tst = """
def g(cont: Cont[int]) -> int:
    return 7 + cont(6)

f: Callable[[Cont[int]], int] = lambda y: 2 + y(5)
x = 5 + callcc(f)
y = callcc(g)
print(x)
"""

tst2 = """
def f(cont: Cont[int]) -> Cont[int]:
    return cont

cont: Cont[int] = callcc(f)
cont(3)
"""

tst3 = """

def make_gen(k: int) -> Callable[[], int]:
    next: Callable[[], int] = lambda: 0
    state: tuple[int, int, Callable[[], int]] = (0, k, next)
    state[2] = lambda: step(state)
    return lambda: state[2]


def step(state: tuple[int, int, Callable[[], int]]) -> int:
    h: Callable[[Cont[int]], int] = lambda cont: step_helper(state, cont)
    return callcc(h)

def step_helper(state: tuple[int, int, Callable[[], int]], cont: Cont[int]) -> int:
    state[2] = lambda: cont(0)
    if (state[0] < state[1]):
        v = state[0]
        state[0] = state[0] + 1
        return v
    else:
        return 0

g = make_gen(5)
y = g()
print(y)
"""

tst4 = """
def g(cont: Cont[int]) -> int:
    print(7)
    return 7 + cont(5)

def f(cont: Cont[int]) -> Cont[int]:
    print(5)
    return cont

y: Cont[int] = callcc(f)
print(6)
print(g(y))

"""