%{
#include <stdio.h>
int status = 1;  
%}

%%
[a-zA-Z] {
    char ch = yytext[0];
    if (status && ch >= 'a' && ch <= 'z') {
        ch = ch - 32; 
    }
    putchar(ch);
    status = 0;
}

[ \t\n] {
          putchar(yytext[0]); 
          status = 1;  
        } 

. {
    putchar(yytext[0]); 
  }
%%

int main() {
    printf("Enter your input:\n");
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}

