%{
#include <stdio.h>
int id = 0;
int key = 0;
int word_count = 0;
int space = 0;
int comment = 0;
int lines = 0;
%}
%%
"//".*               {comment++;}
"/*"([^*]|\n)*"*/"   {comment++;}
 
"int"|"float"|"return"|"double"|"if"|"for"|"while"|"else"   {key++;}
[a-zA-Z_][a-zA-Z0-9_]* {id++;}
[a-zA-Z0-9_]+  {word_count++;}

[ \t]  {space++;}
\n    {lines++;}

.   { /* Ignore other characters */ }
%%
int main() {
    printf("Enter your code (Ctrl+D to end input):\n");
    yylex();
    printf("\nNumber of Identifiers: %d\n", id);
    printf("Number of Keywords: %d\n", key);
    printf("Number of Words: %d\n", word_count);
    printf("Number of Comments: %d\n", comment);
    printf("Number of Lines: %d\n", lines);
    printf("Number of Spaces: %d\n", space);
    return 0;
}

int yywrap() {
    return 1;
}

