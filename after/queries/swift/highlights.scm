; extends

; Extra captures so xcodelight can colour Swift like Xcode does.
; Other themes fall back to the general group (@variable.member, @type...).

; struct ContentView, protocol Name
(class_declaration
  name: (type_identifier) @type.declaration)

(protocol_declaration
  name: (type_identifier) @type.declaration)

; var name, let budget (type properties)
(class_body
  (property_declaration
    (pattern
      (simple_identifier) @variable.member.declaration)))

; text:, value:, format:
(value_argument
  name: (value_argument_label
    (simple_identifier) @variable.member.label))

; .disabled(), .insert()
(call_expression
  (navigation_expression
    (navigation_suffix
      (simple_identifier) @function.method.call)))

; Text(), Button(): calls starting with an uppercase letter
((call_expression
  (simple_identifier) @function.call.type)
  (#lua-match? @function.call.type "^[A-Z]"))
