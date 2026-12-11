lexer grammar PythonLexer;

IF: 'if';
ELSEIF: 'elif';
ELSE: 'else';
WHILE: 'while';
FOR: 'for';
IN: 'in';
AND: 'and';
OR: 'or';
NOT: 'not';

BOOLEAN: 'True' | 'False';

ID: [a-zA-Z_][a-zA-Z_0-9]*;

NUMBER: [0-9]+ ('.' [0-9]+)?;

TRIPLE_STRING: '\'\'\'' .*? '\'\'\''
             | '"""' .*? '"""';

STRING: '"' (~["\r\n])* '"'
      | '\'' (~['\r\n])* '\'';

ASSIGN: '=';

PLUS: '+';
MINUS: '-';
MULT: '*';
DIV: '/';
MOD: '%';

PLUS_ASSIGN: '+=';
MINUS_ASSIGN: '-=';
MULT_ASSIGN: '*=';
DIV_ASSIGN: '/=';

LBRACKET: '[';
RBRACKET: ']';
COMMA: ',';

LPAREN: '(';
RPAREN: ')';

COLON: ':';

GREATER: '>';
LESSER: '<';
GREATEREQUALTO: '>=';
LESSEREQUALTO: '<=';
EQUALTO: '==';
NOTEQUALTO: '!=';


NEWLINE: ([ \t]* ('#' ~[\r\n]*)? '\r'? '\n')+;

TAB: '\t';

COMMENT: '#' ~[\r\n]* -> skip;

WS: ' '+ -> skip;
