module Generator

import IO;
import List;
import AST;
import Syntax;
import String;
import Parser;
import Implode;

void main() {
    cast = parseVeriLang(|project://verilang/src/main/rascal/test.vl|);
    rVal = generator(cast);
    println(rVal);
}

str generator(cast) {
    ast = implodeModule(cast);
    return generateModule(ast);
}

str generateModule(modulo(str name, list[str] imports, list[Element] elements)) {
    rVal = "Module: <name>\n";
    for (imp <- imports) {
        rVal += "  using: <imp>\n";
    }
    for (elem <- elements) {
        rVal += generateElement(elem);
    }
    return rVal;
}

str generateElement(spaceEl(s)) {
    return generateSpace(s);
}

str generateElement(ruleEl(r)) {
    return generateRule(r);
}

str generateElement(variableEl(v)) {
    return generateVariable(v);
}

str generateElement(expressionEl(e)) {
    return generateExpression(e);
}

str generateElement(operatorEl(oper)) {
    return generateOperator(oper);
}

str generateSpace(spaceDef(str name, str parent)) {
    if (parent == "")
        return "  Space: <name>\n";
    return "  Space: <name> extends <parent>\n";
}

str generateOperator(operatorDef(str name, list[str] parameters, str returnType)) {
    sep = " -\> ";
    arrow = " -\> ";
    return "  Operator: <name> : <intercalate(sep, parameters)><arrow><returnType>\n";
}


str generateVariable(varDef(VarDecl first, list[VarDecl] rest)) {
    rVal = "  Variables:\n";
    rVal += generateVarDecl(first);
    for (v <- rest) {
        rVal += generateVarDecl(v);
    }
    return rVal;
}

str generateVarDecl(lista(str name))
    = "    <name>\n";

str generateVarDecl(lista(str name, str varType))
    = "    <name> : <varType>\n";

str generateRule(ruleDef(Application left, Application right)) {
    arrow = " -\> ";
    return "  Rule: <generateApplication(left)><arrow><generateApplication(right)>\n";
}

str generateApplication(application(str name, list[str] arguments))
    = "<name>(<intercalate(" ", arguments)>)";

str generateExpression(expressionDef(GeneralExp exp))
    = "  Expression: <generateGeneralExp(exp)>\n";

str generateGeneralExp(exp(Quantifier q, str id, str domain, GeneralExp body)) {
    if (domain == "")
        return "<generateQuantifier(q)> <id> . <generateGeneralExp(body)>";
    return "<generateQuantifier(q)> <id> in <domain> . <generateGeneralExp(body)>";
}



str generateGeneralExp(orExp(OrExp e))
    = generateOrExp(e);

str generateGeneralExp(orExp(OrExp e))
    = generateOrExp(e);

str generateQuantifier(forall()) = "forall";
str generateQuantifier(exists()) = "exists";

str generateOrExp(or(OrExp left, AndExp right))
    = "<generateOrExp(left)> or <generateAndExp(right)>";
str generateOrExp(andExp(AndExp e))
    = generateAndExp(e);

str generateAndExp(and(AndExp left, NegExp right))
    = "<generateAndExp(left)> and <generateNegExp(right)>";
str generateAndExp(negExp(NegExp e))
    = generateNegExp(e);

str generateNegExp(neg(NegExp e))
    = "neg <generateNegExp(e)>";
str generateNegExp(toRel(RelExp e))
    = generateRelExp(e);

str generateRelExp(relExp(Primary left, LogicOperator oper, Primary right))
    = "<generatePrimary(left)> <generateLogicOp(oper)> <generatePrimary(right)>";
str generateRelExp(primary(Primary p))
    = generatePrimary(p);

str generatePrimary(id(str name))         = name;
str generatePrimary(intLiteral(int n))    = "<n>";
str generatePrimary(parenthesis(exp))     = "(<generateOrExp(exp)>)";

str generateLogicOp(eq()) = "=\>";
str generateLogicOp(equiv()) = "≡";
str generateLogicOp(gt()) = "\>";
str generateLogicOp(lt()) = "\<";
str generateLogicOp(le()) = "\<=";
str generateLogicOp(ge()) = "\>=";
str generateLogicOp(neq()) = "\<\>";

str generateAttribute(attribute(list[VarDecl] items))
    = "[<intercalate(" ", [generateVarDecl(i) | i <- items])>]";