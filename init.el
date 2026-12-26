;;; init.el --- Main configuration entry point -*- lexical-binding: t; -*-

(when (or (string-match-p "/fish$" shell-file-name)
          (string-match-p "/nu$" shell-file-name))
  (setq shell-file-name (executable-find "bash")))

(defconst init-directory
  (file-name-directory (or load-file-name user-init-file))
  "Directory containing the main configuration.")

(let ((lisp-directory (expand-file-name "lisp" init-directory))
      (language-directory (expand-file-name "lisp/languages" init-directory)))
  (add-to-list 'load-path lisp-directory)
  (add-to-list 'load-path language-directory)

  ;; Load core modules in dependency order.
  (mapc #'require
        '(init-core
          init-package
          init-ui
          init-completion
          init-editing
          init-development
          init-treesit
          init-eglot
          init-project
          init-git
          init-org
          init-terminal))

  ;; Load all language modules automatically.
  (mapc (lambda (file)
          (require (intern (file-name-base file))))
        (directory-files language-directory t "\\`init-.*\\.el\\'")))

;;; init.el ends here