; extends
; Darcula distinguishes receivers from other parameters, and commas from brackets.
(method_declaration
  receiver: (parameter_list
    (parameter_declaration name: (identifier) @variable.parameter.receiver)))

["," ";"] @punctuation.special

; An import path is a string, even when gopls labels it as a namespace.
((import_spec path: (interpreted_string_literal) @string)
  (#set! priority 130))
