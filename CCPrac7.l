%{
#include <stdio.h>

int num_count = 0;
int op_count = 0;
int invalid = 0;

int last = 0;
int first = 1;
%}

%%

[ \t\n]+ ;

[0-9]+ {
    num_count++;
    last = 0;
    first = 0;
}

[+\-*/%] {
    if (first || last) {invalid = 1;}
    op_count++;
    last = 1;
    first = 0;
}

. ;

%%

int main() {
    printf("Enter an expression: ");
    yylex();

    if (last)
        invalid = 1;

    if (invalid) {
        printf("Invalid\n");
    } else {
        printf("Operators: %d\n", op_count);
        printf("Numbers: %d\n", num_count);
    }

    return 0;
}

int yywrap() {
    return 1;
}
