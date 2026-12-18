# Pure-Janet JetBrains-style language intelligence for nim.

(def- nim-keywords ["addr" "and" "as" "asm" "bind" "block" "break" "case" "cast" "concept" "const" "continue" "converter" "defer" "discard" "distinct" "div" "do" "elif" "else" "end" "enum" "except" "export" "finally" "for" "from" "func" "if" "import" "in" "include" "interface" "is" "isnot" "iterator" "let" "macro" "method" "mixin" "mod" "nil" "not" "notin" "object" "of" "or" "out" "proc" "ptr" "raise" "ref" "return" "shl" "shr" "static" "template" "try" "tuple" "type" "using" "var" "when" "while" "xor" "yield"])
(def- nim-stdlib ["echo" "len" "add" "seq" "Table" "Option" "Result" "fmt" "strutils" "sequtils"])
(def- nim-symbol-rules [["proc " "function"] ["func " "function"] ["method " "method"] ["macro " "function"] ["template " "function"] ["iterator " "function"]])
(def- nim-import-prefixes ["import " "include " "from "])

(lang-intel/define "nim"
  {:keywords nim-keywords
    :completions (janet-intel/context-completions "nim" nim-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "nim" buf path text nim-symbol-rules nim-import-prefixes))
    :hover (janet-intel/hover-with-ast "nim")
    :inspections [(janet-intel/todo-inspection "nim")
                  (janet-intel/trailing-ws-inspection "nim")]
    :intentions [(janet-intel/flip-eq-intention "nim")
                 (janet-intel/doc-comment-intention "nim" "#")]})
