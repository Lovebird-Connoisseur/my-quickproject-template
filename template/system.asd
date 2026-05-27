;;;; (#| TMPL_VAR name |#).asd(#| TMPL_IF copyright |#)
;;
;;;; (#| TMPL_VAR copyright |#)(#| /TMPL_IF |#)

(asdf:defsystem #:(#| TMPL_VAR name |#)
  :description "Describe (#| TMPL_VAR name |#) here"
  :author "(#| TMPL_VAR author |#)"
  :license "(#| TMPL_VAR license |#)"
  :version "0.0.1"
  :serial t(#| TMPL_IF depends-on |#)
  :depends-on (#| TMPL_VAR dependencies-string |#)(#| /TMPL_IF |#)
  :in-order-to ((asdf:test-op (asdf:test-op #:(#| TMPL_VAR name |#)/test)))
  :components ((:file "package")
               (:file "(#| TMPL_VAR name |#)")))

(asdf:defsystem #:(#| TMPL_VAR name |#)/test
  :description "Test suite for (#| TMPL_VAR name |#)"
  :author "(#| TMPL_VAR author |#)"
  :license "(#| TMPL_VAR license |#)"
  :serial t
  :depends-on (#:(#| TMPL_VAR name |#)
               #:fiveam)
  :components ((:file "tests"))
  :perform (asdf:test-op (o s) (uiop:symbol-call :fiveam '#:run! 'tests:all-tests)))
