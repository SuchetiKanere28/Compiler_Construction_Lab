%{
#include<stdio.h>

int to_int(char *str)
{
    int i, num = 0;
    for(i = 0; str[i] != '\0'; i++){
        num= num * 10 + (str[i] - '0');
    }
    return num;
}

void hex(int num) {
    char hex[20];
    int i = 0, rem=0;

    if(num == 0) {
        printf("0");
    }

    while(num > 0) {
        int rem = num % 16;
        if(rem < 10)
            hex[i++] = rem + '0';
        else
            hex[i++] = rem - 10 + 'A';
        num = num / 16;
    }

    for(int j = i - 1; j >= 0; j--)
        printf("%c",hex[j]);
}
%}

%%

[0-9]+    {hex(to_int(yytext));}

%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}

