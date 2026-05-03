module AST

// MODULE
data Module 
    = modulo(str name, list[str] imports, list[Element] elements);

// ELEMENT
data Element 
    = spaceEl(Space sp)
    | ruleEl(Rule rl)
    | variableEl(Variable vr)
    | expressionEl(Expression ex)
    | operatorEl(Operator op);

// SPACE 
data Space
    = spaceDef(str name, str parent); 

// OPERATOR
data Operator
    = operatorDef(str name, list[str] types, str returnType);

// VARIABLE
data Variable
    = varDef(VarDecl first, list[VarDecl] rest);

// LIST
data VarDecl
    = lista(str name)
    | lista(str name, str varType); 

// RULE
data Rule 
    = ruleDef(Application leftSide, Application rightSide);

// APPLICATION
data Application
    = application(str name, list[str] arguments);

// ATTRIBUTE
data Attribute
    = attribute(list[VarDecl] lists);

// QUANTIFIER
data Quantifier
    = forall()
    | exists();

// GENERAL EXP
data GeneralExp
    = exp(Quantifier q, str id, str domain, GeneralExp body)
    | exp(Quantifier q, str id, str domain, Attribute attr)
    | orExp(OrExp exp);

// OR
data OrExp
    = or(OrExp left, AndExp right)
    | andExp(AndExp exp);

// AND
data AndExp
    = and(AndExp left, NegExp right)
    | negExp(NegExp exp);

// NEG
data NegExp
    = neg(NegExp exp)
    | toRel(RelExp relExp);

// REL
data RelExp
    = relExp(Primary left, LogicOperator operator, Primary right)
    | primary(Primary p);

// LOGIC OPERATOR
data LogicOperator
    = eq()      
    | equiv()   
    | gt()      
    | lt()      
    | le()      
    | ge()      
    | neq();  

// PRIMARY
data Primary   
    = id(str name)
    | intLiteral(int number)
    | parenthesis(OrExp exp);

// EXPRESSION
data Expression
    = expressionDef(GeneralExp exp);

