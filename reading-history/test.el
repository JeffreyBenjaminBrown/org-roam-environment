;;; test.el --- Test suite for org-reading-history
;;; Can test with
;;;   emacs --batch -l test.el

(require 'org)

;; Load the main code
(load-file "main.el")

(defvar test-dir "org-reading-history-test-data"
  "Directory for test files.")

(defvar test-log-file "test-visited.csv"
  "Test CSV file for logging visits.")

(defun setup-test-environment ()
  "Set up test environment with test files."
  (message "Setting up test environment...")
  
  ;; Create test directory if it doesn't exist
  (unless (file-directory-p test-dir)
    (make-directory test-dir))
  
  ;; Create test files
  (with-temp-file (expand-file-name "test-data-1.org" test-dir)
    (insert ":PROPERTIES:\n")
    (insert ":ID: test-1\n")
    (insert ":END:\n")
    (insert "#+title: Test Data 1\n\n")
    (insert "This is test file 1.\n"))
  
  (with-temp-file (expand-file-name "test-data-2.org" test-dir)
    (insert ":PROPERTIES:\n")
    (insert ":ID: test-2\n")
    (insert ":END:\n")
    (insert "#+title: Test Data 2\n\n")
    (insert "This is test file 2.\n"))
  
  ;; Set up test log file
  (setq org-reading-history-file (expand-file-name test-log-file))
  
  ;; Clean up existing log
  (when (file-exists-p org-reading-history-file)
    (delete-file org-reading-history-file))
  
  (message "Test environment ready"))

(defun run-visit-test ()
  "Run the visit test sequence."
  (message "Running visit test sequence...")
  
  ;; Visit test-data-1.org
  (message "Visiting test-data-1.org...")
  (find-file (expand-file-name "test-data-1.org" test-dir))
  (sit-for 1)  ; Wait 1 second
  
  ;; Visit test-data-2.org
  (message "Visiting test-data-2.org...")
  (find-file (expand-file-name "test-data-2.org" test-dir))
  (sit-for 1)  ; Wait 1 second
  
  ;; Visit *Messages* buffer
  (message "Visiting *Messages* buffer...")
  (switch-to-buffer "*Messages*")
  (sit-for 1)  ; Wait 1 second
  
  ;; Visit test-data-1.org again
  (message "Visiting test-data-1.org again...")
  (find-file (expand-file-name "test-data-1.org" test-dir))
  (sit-for 1)  ; Wait 1 second to ensure timestamp difference
  
  (message "Visit sequence completed"))

(defun verify-log-results ()
  "Verify the log file contains expected results."
  (message "Verifying log results...")
  
  (if (not (file-exists-p org-reading-history-file))
      (message "✗ Log file was not created")
    (with-temp-buffer
      (insert-file-contents org-reading-history-file)
      (let* ((content (buffer-string))
             (lines (split-string content "\n" t))
             (line-count (length lines)))
        
        (message "Log file contains %d lines" line-count)
        (message "Log content:")
        (dolist (line lines)
          (message "  %s" line))
        
        ;; Should have exactly 3 lines (3 .org file visits, *Messages* doesn't count)
        (if (= line-count 3)
            (message "✓ Correct number of log entries (3)")
          (message "✗ Expected 3 log entries, found %d" line-count))
        
        ;; Check that all entries are for .org files
        (let ((all-org t))
          (dolist (line lines)
            (unless (string-match-p "\\.org," line)
              (setq all-org nil)))
          (if all-org
              (message "✓ All entries are for .org files")
            (message "✗ Some entries are not for .org files")))
        
        ;; Check timestamp format
        (let ((valid-timestamps t))
          (dolist (line lines)
            (unless (string-match-p "[0-9]\\{4\\}-[0-9]\\{2\\}-[0-9]\\{2\\} [0-9]\\{2\\}:[0-9]\\{2\\}:[0-9]\\{2\\}\\.[0-9]\\{3\\}$" line)
              (setq valid-timestamps nil)))
          (if valid-timestamps
              (message "✓ All timestamps have correct format with milliseconds")
            (message "✗ Some timestamps have incorrect format")))))))

(defun run-all-tests ()
  "Run the complete test suite."
  (message "Starting org-reading-history test suite...\n")
  
  (setup-test-environment)
  (run-visit-test)
  (verify-log-results)
  
  (message "\nTest suite completed!")
  (message "Check the test log file at: %s" org-reading-history-file))

;; Run tests if this file is executed directly
(when (and load-file-name
           (equal (file-name-nondirectory load-file-name) "test.el"))
  (run-all-tests))
