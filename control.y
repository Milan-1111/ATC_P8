%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int yylex();
void yyerror(const char *s);

typedef struct node {
    char *name;
    struct node *left, *right;
} node;
%}

%union {
    int num;
    char* id;
    struct node* ptr;
}

%token <id> ID
%token <num> NUMBER
%token IF ELSE WHILE FOR TYPE
%token RELOP ADDOP

%type <ptr> stmt stmt_list expr

%%

program:
      stmt_list
    ;

stmt_list:
      stmt_list stmt
    | stmt
    ;

stmt:
      TYPE ID ';'                     { printf("Declaration: %s\n", $2); }
    | ID '=' expr ';'                 { printf("Assignment: %s\n", $1); }
    | IF '(' expr ')' stmt            { printf("If statement\n"); }
    | IF '(' expr ')' stmt ELSE stmt  { printf("If-Else statement\n"); }
    | WHILE '(' expr ')' stmt         { printf("While loop\n"); }
    | FOR '(' ID '=' expr ';' expr ';' ID ADDOP expr ')' stmt { printf("For loop\n"); }
    | '{' stmt_list '}'               { /* block */ }
    ;

expr:
      expr ADDOP expr
    | expr RELOP expr
    | '(' expr ')'
    | NUMBER
    | ID
    ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter program:\n");
    yyparse();
    return 0;
}