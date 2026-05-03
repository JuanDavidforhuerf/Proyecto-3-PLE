module Syntax

layout Layout = [\ \t\n\r]* !>> [\ \t\n\r];


//ELEMENTO DE INICIO MODULE
start syntax Module 
    = modulo: 'defmodule' Identifier name 
    ('using' Identifier)* imports 
    Element* elements
    'end'
;

//ELEMENT
syntax Element
    = spaceEl: Space sp
    |  ruleEl: Rule rl
    | variableEl: Variable vr
    | expressionEl: Expression ex
    | operatorEl: Operator op
;

// SPACE
syntax Space
    = spaceDef:
    "defspace" Identifier name
    ("\<" Identifier parent)?
    'end'
;

//OPERATOR
syntax Operator
    = operatorDef:
    'defoperator' Identifier name ':' (Identifier '-\>')+ Identifier returnType
    'end'
;

//VARIABLE
syntax Variable
    = varDef:
    'defvar' List first (',' List)* rest
    'end'
;

//LIST 
syntax List
    = lista:
    Identifier name (':' Identifier varType)?
;

//RULE 
syntax Rule
    = ruleDef:
    'defrule' '(' Application leftSide ')' "-\>" '(' Application rightSide ')' 
    'end'
;

//APPLICATION 
syntax Application
    = application:
    Identifier name '(' Identifier+ arguments ')'
;

// ATTRIBUTE
syntax Attribute
    = attribute:
    '[' List+ lists ']'
;

//QUANTIFIER 
syntax Quantifier
    = forall: 'forall'
    | exists: 'exists'
;

//LOGIC OPERATOR
syntax LogicOperator
    = eq: '=\>'
    | equiv: '≡'
    | gt: '\>'
    | lt: '\<'
    | le: '\<='
    | ge: '\>='
    | neq: '\<\>'
;

// PRIMARY
syntax Primary
    = id: Identifier name
    | intLiteral: IntLiteral number
    | parenthesis: '(' OrExp ')'
;

//EXPRESSION 
syntax Expression
    = expressionDef :
    'defexpression' GeneralExp 'end'
;

// TOP
syntax GeneralExp
    = exp: '(' Quantifier q Identifier id ('in' Identifier domain)? 
        (('.' GeneralExp body) | Attribute attr ) ')'
    | orExp: OrExp
;

//OR
syntax OrExp
    = or: OrExp 'or' AndExp
    | andExp: AndExp
;

//AND
syntax AndExp
    = and: AndExp 'and' NegExp
    | negExp: NegExp
;

//NOT
syntax NegExp
    = neg: 'neg' NegExp
    | toRel: RelExp
;

// RELACIONES
syntax RelExp
    = relExp: Primary LogicOperator Primary 
    | primary: Primary
;

// CHARLITERAL
lexical CharLiteral = (Letter|IntLiteral|"-")+
;

//Letter
lexical Letter = [a-zA-Z]
;
//IDENTIFIER
lexical Identifier = Letter CharLiteral?\ Reserved
;

//INTLITERAL
lexical IntLiteral = [0-9]+
;


keyword Reserved 
    = "defmodule" | "using" | "defspace" | "defrule" | "end"
    | "defoperator" | "defexpression" | "forall" | "exists"
    | "defvar" | "and" | "or" | "neg" | "in" |'=\>' | '≡' | '\>' 
    | '\<' | '\<=' | '\>=' | '\<\>' | '\n' |'\r\n'
;