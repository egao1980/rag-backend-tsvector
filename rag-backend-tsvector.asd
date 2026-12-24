(defsystem "rag-backend-tsvector"
  :version "0.1.0"
  :description "Postgres tsvector / ts_rank store for rag-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("rag-protocol" "sql-protocol")
  :properties
  (:cl-repo
   (:ci (:with ("sql-backend-postgres" "cl-postgres")
         :load-before-test ("sql-backend-postgres"))))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "backend"))
  :in-order-to ((test-op (test-op "rag-backend-tsvector/tests"))))

(defsystem "rag-backend-tsvector/tests"
  :depends-on ("rag-backend-tsvector" "sql-backend-postgres" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "backend-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
