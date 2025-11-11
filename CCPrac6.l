%{
#include <stdio.h>
int count = 0;
%}

%%
.*com$     {count++;}
.*       { }
%%

int main() {
    printf("Input String: ");
    yylex();
    printf("Lines ending with com: %d\n", count);
    return 0;
}

int yywrap(){
    return 1;
}

