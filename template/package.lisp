;;;; package.lisp(#| TMPL_IF copyright |#)
;;
;;;; (#| TMPL_VAR copyright |#)(#| /TMPL_IF |#)

(defpackage #:(#| TMPL_VAR name |#)
            (:use #:cl))

(defpackage tests
  (:use #:cl
        #:fiveam)
  (:export #:all-tests))
