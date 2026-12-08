(asdf:defsystem "tprt-aoc-2026"
  :author "Thomas Thorpe"
  :description "Advent of Code 2026 solutions"
  :components
  ((:module "src"
    :serial t
    :components
    ((:file "package")
     (:file "day-1")
     (:file "main"))))
  :license "GPL-3.0-or-later"
  :version "0.1.0")
