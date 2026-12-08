(in-package #:tprt-aoc-2026)

(defun day-1 (input-filename)
  "Advent of code 2026 day 1 solution."
  (let ((i (mapcar #'parse-integer (uiop:read-file-lines input-filename))))
    (labels ((take-first (n s) (subseq s 0 (min n (length s))))
	     (hash-table-to-alist (ht)
	       (let (al) (maphash (lambda (k v) (push (cons k v) al)) ht) al))
	     (to-frequency-hash-table (s)
	       (reduce
	        (lambda (ht e) (incf (gethash e ht 0)) ht)
	        s
	        :initial-value (make-hash-table)))
	     (top-frequent (n p)
	       (mapcar
		#'car
		(take-first
		 n
		 (sort
		  (hash-table-to-alist (to-frequency-hash-table i))
		  p
		  :key #'cdr))))
	     (collect-result (p) (reduce #'* (top-frequent 3 p)))
	     (part-one () (collect-result #'>))
	     (part-two () (collect-result #'<)))
      (format t "Part 1: ~a~%" (part-one))
      (format t "Part 2: ~a~%" (part-two)))))
