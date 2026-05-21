package pt.iade.compiladores;

%%

%class Scanner
%unicode
%line
%column
%public
%function nextToken
%type Token

%{
  public static class Token {
    public String type;
    public String value;
    public int line;
    public int column;

    public Token(String type, String value, int line, int column) {
      this.type = type;
      this.value = value;
      this.line = line;
      this.column = column;
    }
  }
%}

/* Keywords */
IF = "if"
ELSE = "else"
SWITCH = "switch"
CASE = "case"
DEFAULT = "default"
FOR = "for"
WHILE = "while"
DO = "do"
RETURN = "return"
INT = "int"
FLOAT = "float"
DOUBLE = "double"
CHAR = "char"
VOID = "void"

/* Identifiers and Literals */
IDENTIFIER = [a-zA-Z_][a-zA-Z0-9_]*
DEC_INT_LITERAL = [0-9]+

/* Operators */
PLUS = "+"
MINUS = "-"
MULT = "*"
DIV = "/"
MOD = "%"

GT = ">"
LT = "<"
LE = "<="
GE = ">="
EQ = "=="
NE = "!="

BIT_NOT = "~"
BIT_AND = "&"
BIT_OR = "|"
BIT_XOR = "^"
LSHIFT = "<<"
RSHIFT = ">>"

NOT = "!"
AND = "&&"
OR = "||"

ASSIGN = "="
PLUS_ASSIGN = "+="
MINUS_ASSIGN = "-="
MULT_ASSIGN = "*="
DIV_ASSIGN = "/="
MOD_ASSIGN = "%="
AND_ASSIGN = "&="
OR_ASSIGN = "|="
XOR_ASSIGN = "^="
LSHIFT_ASSIGN = "<<="
RSHIFT_ASSIGN = ">>="

TERNARY_Q = "?"
TERNARY_C = ":"

/* Punctuations */
LPAREN = "("
RPAREN = ")"
LBRACE = "{"
RBRACE = "}"
LBRACKET = "["
RBRACKET = "]"
COMMA = ","
SEMICOLON = ";"

/* Whitespace */
WHITE_SPACE = [ \t\r\n]

%%

<YYINITIAL> {
  {IF} { return new Token("IF", yytext(), yyline, yycolumn); }
  {ELSE} { return new Token("ELSE", yytext(), yyline, yycolumn); }
  {SWITCH} { return new Token("SWITCH", yytext(), yyline, yycolumn); }
  {CASE} { return new Token("CASE", yytext(), yyline, yycolumn); }
  {DEFAULT} { return new Token("DEFAULT", yytext(), yyline, yycolumn); }
  {FOR} { return new Token("FOR", yytext(), yyline, yycolumn); }
  {WHILE} { return new Token("WHILE", yytext(), yyline, yycolumn); }
  {DO} { return new Token("DO", yytext(), yyline, yycolumn); }
  {RETURN} { return new Token("RETURN", yytext(), yyline, yycolumn); }
  {INT} { return new Token("INT", yytext(), yyline, yycolumn); }
  {FLOAT} { return new Token("FLOAT", yytext(), yyline, yycolumn); }
  {DOUBLE} { return new Token("DOUBLE", yytext(), yyline, yycolumn); }
  {CHAR} { return new Token("CHAR", yytext(), yyline, yycolumn); }
  {VOID} { return new Token("VOID", yytext(), yyline, yycolumn); }

  {IDENTIFIER} { return new Token("ID", yytext(), yyline, yycolumn); }
  {DEC_INT_LITERAL} { return new Token("INT_LITERAL", yytext(), yyline, yycolumn); }

  {PLUS_ASSIGN} { return new Token("PLUS_ASSIGN", yytext(), yyline, yycolumn); }
  {MINUS_ASSIGN} { return new Token("MINUS_ASSIGN", yytext(), yyline, yycolumn); }
  {MULT_ASSIGN} { return new Token("MULT_ASSIGN", yytext(), yyline, yycolumn); }
  {DIV_ASSIGN} { return new Token("DIV_ASSIGN", yytext(), yyline, yycolumn); }
  {MOD_ASSIGN} { return new Token("MOD_ASSIGN", yytext(), yyline, yycolumn); }
  {AND_ASSIGN} { return new Token("AND_ASSIGN", yytext(), yyline, yycolumn); }
  {OR_ASSIGN} { return new Token("OR_ASSIGN", yytext(), yyline, yycolumn); }
  {XOR_ASSIGN} { return new Token("XOR_ASSIGN", yytext(), yyline, yycolumn); }
  {LSHIFT_ASSIGN} { return new Token("LSHIFT_ASSIGN", yytext(), yyline, yycolumn); }
  {RSHIFT_ASSIGN} { return new Token("RSHIFT_ASSIGN", yytext(), yyline, yycolumn); }

  {LSHIFT} { return new Token("LSHIFT", yytext(), yyline, yycolumn); }
  {RSHIFT} { return new Token("RSHIFT", yytext(), yyline, yycolumn); }
  {LE} { return new Token("LE", yytext(), yyline, yycolumn); }
  {GE} { return new Token("GE", yytext(), yyline, yycolumn); }
  {EQ} { return new Token("EQ", yytext(), yyline, yycolumn); }
  {NE} { return new Token("NE", yytext(), yyline, yycolumn); }
  {AND} { return new Token("AND", yytext(), yyline, yycolumn); }
  {OR} { return new Token("OR", yytext(), yyline, yycolumn); }

  {PLUS} { return new Token("PLUS", yytext(), yyline, yycolumn); }
  {MINUS} { return new Token("MINUS", yytext(), yyline, yycolumn); }
  {MULT} { return new Token("MULT", yytext(), yyline, yycolumn); }
  {DIV} { return new Token("DIV", yytext(), yyline, yycolumn); }
  {MOD} { return new Token("MOD", yytext(), yyline, yycolumn); }
  {GT} { return new Token("GT", yytext(), yyline, yycolumn); }
  {LT} { return new Token("LT", yytext(), yyline, yycolumn); }
  {BIT_NOT} { return new Token("BIT_NOT", yytext(), yyline, yycolumn); }
  {BIT_AND} { return new Token("BIT_AND", yytext(), yyline, yycolumn); }
  {BIT_OR} { return new Token("BIT_OR", yytext(), yyline, yycolumn); }
  {BIT_XOR} { return new Token("BIT_XOR", yytext(), yyline, yycolumn); }
  {NOT} { return new Token("NOT", yytext(), yyline, yycolumn); }
  {ASSIGN} { return new Token("ASSIGN", yytext(), yyline, yycolumn); }
  {TERNARY_Q} { return new Token("TERNARY_Q", yytext(), yyline, yycolumn); }
  {TERNARY_C} { return new Token("TERNARY_C", yytext(), yyline, yycolumn); }

  {LPAREN} { return new Token("LPAREN", yytext(), yyline, yycolumn); }
  {RPAREN} { return new Token("RPAREN", yytext(), yyline, yycolumn); }
  {LBRACE} { return new Token("LBRACE", yytext(), yyline, yycolumn); }
  {RBRACE} { return new Token("RBRACE", yytext(), yyline, yycolumn); }
  {LBRACKET} { return new Token("LBRACKET", yytext(), yyline, yycolumn); }
  {RBRACKET} { return new Token("RBRACKET", yytext(), yyline, yycolumn); }
  {COMMA} { return new Token("COMMA", yytext(), yyline, yycolumn); }
  {SEMICOLON} { return new Token("SEMICOLON", yytext(), yyline, yycolumn); }

  {WHITE_SPACE} { /* ignore */ }
}

[^] { throw new Error("Illegal character <" + yytext() + "> at line " + (yyline+1) + ", column " + (yycolumn+1)); }
