module Implode

import Syntax;
import Parser;
import AST;
import ParseTree;


public Module implodeModule(Tree pt) = implode(#Module, pt);
 public Module load(loc l) = implodeModule(parseVeriLang(l));
