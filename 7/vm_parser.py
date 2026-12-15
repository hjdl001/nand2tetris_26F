'''
N2T VM Translator, Project 7, Parser
stough F26

Parser class and the CommandType constants
follow the API specified in N2T Ch 7.

my approach:
i clean up the vm file first, then read one command at a time.
i save the command type and the arguments the translator needs.
'''

from enum import Enum

class CommandType(Enum):
    C_ARITMETIC = 0
    C_PUSH = 1
    C_POP = 2
    C_LABEL = 3
    C_GOTO = 4
    C_IF = 5
    C_FUNCTION = 6
    C_RETURN = 7
    C_CALL = 8
    C_NONE = 9


arithmetic_all = ['add', 'sub', 'neg', 'eq', 'gt', 'lt', 'and', 'or', 'not']
arithmetic_comp = ['eq', 'gt', 'lt']
arithmetic_unary = ['neg', 'not']
arithmetic_binary = ['add', 'sub', 'and', 'or']


class Parser(object):
    def __init__(self, inputfile):
        self._inputfile = inputfile
        self._lines = []
        self._preprocessFile()
        # i start at -1 so the first advance takes me to line 0.
        self._cur = -1
        self._ctype = CommandType.C_NONE
        self._carg1 = None
        self._carg2 = None

    def hasMoreLines(self):
        return self._cur < len(self._lines) - 1

    def advance(self) -> None:
        # i move to the next command and read it.
        if self.hasMoreLines():
            self._cur += 1
            self._interpretLine()

    def curLine(self):
        assert self._cur >= 0, 'Parser error curLine: no current line.\n'
        return self._lines[self._cur]

    def commandType(self):
        assert self._ctype != CommandType.C_NONE, \
            f'Parser Error: no current line at #{self._cur}.\n'
        return self._ctype

    def arg1(self):
        assert self._ctype != CommandType.C_RETURN, \
            f'Parser Error: no arg1 for {self._lines[self._cur]}.\n'
        return self._carg1

    def arg2(self):
        assert self._ctype in (
            CommandType.C_PUSH, CommandType.C_POP,
            CommandType.C_FUNCTION, CommandType.C_CALL,
        ), f'Parser Error: no arg2 for {self._lines[self._cur]}.\n'
        return self._carg2

    def _interpretLine(self) -> None:
        tokens = self.curLine().split()
        operation = tokens[0]

        if operation in arithmetic_all:
            # for add or sub, i only save the operation.
            self._ctype = CommandType.C_ARITMETIC
            self._carg1 = operation
            self._carg2 = None
        elif operation in ('push', 'pop'):
            # for push local 2, i save local and the number 2.
            self._ctype = CommandType.C_PUSH if operation == 'push' else CommandType.C_POP
            self._carg1 = tokens[1]
            self._carg2 = int(tokens[2])
        else:
            raise ValueError(f'Unsupported VM command: {operation}')

    def _preprocessFile(self) -> None:
        # i remove comments and skip blank lines before reading commands.
        with open(self._inputfile, 'r') as source:
            for line in source:
                command = line.split('//', 1)[0].strip()
                if command:
                    self._lines.append(command)