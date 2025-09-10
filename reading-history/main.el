;;; org-reading-history.el --- Log .org file visits to CSV

(defvar org-reading-history-file "~/org-roam/reading-history/it.csv"
  "Path to the CSV file for logging .org file visits.")

(defun log-org-file-visit ()
  "Log the current buffer's file path and timestamp to CSV file if it's an .org file."
  (when (and (buffer-file-name)
             (string-match-p "\\.org$" (buffer-file-name)))
    (let* ((filepath (buffer-file-name))
           (current-time (current-time))
           (timestamp (format-time-string "%Y-%m-%d %H:%M" current-time))
           ;; Quote filepath if it contains commas
           (quoted-filepath (if (string-match-p "," filepath)
                                (format "\"%s\"" filepath)
                              filepath))
           (log-entry (format "%s,%s\n" quoted-filepath timestamp))
           (should-write t))

      ;; Check if file exists and has content
      (when (and (file-exists-p org-reading-history-file)
                 (> (nth 7 (file-attributes org-reading-history-file)) 0))
        (with-temp-buffer
          (insert-file-contents org-reading-history-file)
          (goto-char (point-max))
          (when (re-search-backward "," nil t)
            (let* ((last-timestamp-str (buffer-substring (1+ (point)) (line-end-position)))
                   (last-time (date-to-time (concat last-timestamp-str " +0000")))
                   (time-diff (time-to-seconds (time-subtract current-time last-time))))
              (when (< time-diff 1.0)
                (setq should-write nil))))))

      ;; Write the entry if allowed
      (when should-write
        (append-to-file log-entry nil org-reading-history-file)))))

;; Hook to run when switching to any buffer
(add-hook 'buffer-list-update-hook 'log-org-file-visit)

(provide 'org-reading-history)
