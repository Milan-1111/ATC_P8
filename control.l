%{
#include "y.tab.h"
#include <stdlib.h>
%}
%%

"if"           { return IF; }
"else"         { return ELSE; }
"while"        { return WHILE; }
"for"          { return FOR; }

"int"|"float"|"char"  { return TYPE; }

[0-9]+         { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { yylval.id = strdup(yytext); return ID; }

"=="|"<="|">="|"!="|"="|"<"|">"  { return RELOP; }
"\\+"|"-"|"\\*"|"/"              { return ADDOP; }
";"         { return ';'; }
"\\("       { return '('; }
"\\)"       { return ')'; }
"\\{"       { return '{'; }
"\\}"       { return '}'; }

[ \t\n]+    ;  // ignore whitespace
.           { return yytext[0]; }

%%

int yywrap() { return 1; }