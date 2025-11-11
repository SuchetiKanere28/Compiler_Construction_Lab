
%{
#include <stdio.h>
int count = 0;
%}

%%
[aA][a-zA-Z]*  {count++;}       
[a-zA-Z]*      { }
.              { }
%%

int main() {
    printf("Enter Sentence:");
    yylex();
    printf("\nNumber of words starting with A': %d\n", count);
    return 0;
}

int yywrap() {
    return 1;
}



