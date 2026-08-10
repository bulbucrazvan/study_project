from dataclasses import dataclass
from enum import Enum
from util.immutable_list import IList
from identifier import Id

# Enums

class CallType(Enum):
    NORMAL = 1
    CONTINUATION = 2
    DELIMITED_CONTINUATION = 3

class ObjectType(Enum):
    TUPLE = 1
    LIST = 2

class PrintType(Enum):
    INT = 1
    LIST = 2
# Type Syntax

type Type = TBool | TInt | TNone | TTuple | TCallable | TClass | TCont | TGenerator | TDelimCont | TVar

@dataclass
class TVar:
    name: Id

@dataclass(frozen=True)
class TBool:
    pass

@dataclass
class TInt:
    pass

@dataclass
class TNone:
    pass

@dataclass
class TNever:
    pass

@dataclass
class TCont:
    in_ty: Type

@dataclass
class TDelimCont:
    in_ty: Type
    out_ty: Type
    ans_in: Type
    ans_out: Type

@dataclass
class TGenerator:
    in_ty: Type
    out_ty: Type
    ans_in: Type
    ans_out: Type

@dataclass
class TTuple:
    ts: IList[Type]

@dataclass
class TList:
    ty: Type

@dataclass
class TCallable:
    param_tys: IList[Type]
    ret_ty: Type
    ans_in: Type
    ans_out: Type

@dataclass
class TClass:
    name: Id
    _fields: IList[tuple[Id, Type]] | None = None # set during type checking

    def __eq__(self, other: object) -> bool:
        if type(other) is TClass:
            return self.name == other.name
        return False

# Pretty Printing

def pretty_type(t: Type) -> str:
    match t:
        case TBool():
            return "bool"
        case TInt():
            return "int"
        case TNone():
            return "None"
        case TNever():
            return "Never"
        case TVar(x):
            return f"{x}"
        case TCont(in_ty):
            return f"Cont[{pretty_type(in_ty)}]"
        case TDelimCont(in_ty, out_ty, ans_in, ans_out):
            return f"DCont[{pretty_type(in_ty)}, {pretty_type(out_ty)}]"
        case TTuple(ts):
            return f"tuple[{pretty_types(ts)}]"
        case TList(t_l):
            return f"list[{pretty_type(t_l)}]"
        case TCallable(param_tys, ret_ty):
            return f"Callable[[{pretty_types(param_tys)}], {pretty_type(ret_ty)}]"
        case TClass(name, _fields):
            return f"{name}"
        case TGenerator(in_ty, out_ty):
            return f"Generator[{pretty_type(in_ty)}, {pretty_type(out_ty)}]"

def pretty_types(ts: IList[Type]) -> str:
    return ", ".join(pretty_type(t) for t in ts)
