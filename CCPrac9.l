%{
#include "y.tab.h"
%}

%%
for             { return FOR; }
\(              { return LP; }
\)              { return RP; }
\;              { return SC; }
\<|>|<=|>=|==|!=  { return RELOP; }
[0-9]+          { return NUM; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }
\=              { return ASSIGN; }
\+\+|--         { return INC; }
[ \t\n]         { ; }
.               { return yytext[0]; }
%%
int yywrap() { return 1; }
