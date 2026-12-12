# ParserProject
Features supported
Arithmetic operators: + - * / %
Assignment operators: = += -= *= /=
if / elif / else blocks
Conditional statements: < <= > >= == !=, and, or, not
while and for loops (including range(...))
Nested structures (up to 3 levels of indentation)
Comments (# comments and ''' ''' blocks)

Team Members
    Ryan Burrow
    Owen Venker
    Ronald Moreland

Requirements
Java 11 or newer (needed by ANTLR)
Python 3.x (TODO: your version, e.g. 3.12)
ANTLR 4.13.2, installed through antlr4-tools

Files
PythonLexer.g4	Lexer grammar (tokens)
PythonParser.g4	Parser grammar (rules)
test.py	Test input covering all deliverables
parse_tree.png	Parse tree image for test.py

How to run
Clone or download this repo and open a terminal in its folder.
run below in terminal
antlr4-parse PythonParser.g4 PythonLexer.g4 program -gui test.py

A window opens with the parse tree.

Documentation video link: https://youtu.be/UXy4UgJWniU