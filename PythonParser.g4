parser grammar PythonParser;

options {
    tokenVocab=PythonLexer;
}

program: NEWLINE? statement* EOF;


statement
    : simplestmnt (NEWLINE | EOF)
    | ifHead block1 (elifHead block1)* (elseHead block1)?
    | (whileHead | forHead) block1
    ;


block1: (TAB statement1)+;
statement1
    : simplestmnt NEWLINE?
    | ifHead block2 (TAB elifHead block2)* (TAB elseHead block2)?
    | (whileHead | forHead) block2
    ;


block2: (TAB TAB statement2)+;
statement2
    : simplestmnt (NEWLINE | EOF)
    | ifHead block3 (TAB TAB elifHead block3)* (TAB TAB elseHead block3)?
    | (whileHead | forHead) block3
    ;


block3: (TAB TAB TAB simplestmnt (NEWLINE | EOF))+;

ifHead:    IF conditional COLON NEWLINE;
elifHead:  ELSEIF conditional COLON NEWLINE;
elseHead:  ELSE COLON NEWLINE;
whileHead: WHILE conditional COLON NEWLINE;
forHead:   FOR ID IN expression COLON NEWLINE;

simplestmnt
    : ID assignmentOperator expression
    | expression                          
    ;

assignmentOperator
    : ASSIGN
    | PLUS_ASSIGN
    | MINUS_ASSIGN
    | MULT_ASSIGN
    | DIV_ASSIGN
    ;

conditional
    : NOT conditional
    | conditional AND conditional
    | conditional OR conditional
    | LPAREN conditional RPAREN
    | expression compare expression
    | expression
    ;

compare: GREATER | LESSER | GREATEREQUALTO | LESSEREQUALTO | EQUALTO | NOTEQUALTO;

expression
    : MINUS expression
    | expression (MULT | DIV | MOD) expression
    | expression (PLUS | MINUS) expression
    | LPAREN expression RPAREN
    | ID LPAREN arguments? RPAREN         
    | listliteral
    | NUMBER
    | STRING
    | TRIPLE_STRING
    | BOOLEAN
    | ID
    ;

listliteral: LBRACKET arguments? RBRACKET;

arguments: expression (COMMA expression)*;
