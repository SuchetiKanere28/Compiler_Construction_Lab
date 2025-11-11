%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int yylex(void);
int yyerror(const char *s);
%}

%token NUMBER
%token POWER         
%left '+' '-'
%left '*' '/'
%right POWER

%%
program:
    program expr '\n'   { printf("result: %d\n", $2); }
  |
  ;

expr:
    NUMBER                { $$ = $1; }
  | expr '+' expr         { $$ = $1 + $3; }
  | expr '-' expr         { $$ = $1 - $3; }
  | expr '*' expr         { $$ = $1 * $3; }
  | expr '/' expr         { $$ = $1 / $3; }
  | expr POWER expr       { $$ = (int)pow($1, $3); }
  ;
%%

int main() {
    return yyparse();
}

int yyerror(const char *s) {
    printf("\nError: %s\n", s);
    return 0;
}
