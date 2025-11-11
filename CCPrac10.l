%{
#include "y.tab.h"
%}

%%
[0-9]+        { return NUM; }
[a-zA-Z]      { return ID; }
[\n]          { return '\n'; }
[ \t]         ;
.             { return yytext[0]; }
%%

int yywrap() {
    return 1;
}

