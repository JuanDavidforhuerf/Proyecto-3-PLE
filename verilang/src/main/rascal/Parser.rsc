module Parser

import Syntax;
import ParseTree;

public start[Module] parseVeriLang(str src, loc origin) = parse(#start[Module], src, origin);
public start[Module] parseVeriLang(loc origin) = parse(#start[Module], origin);