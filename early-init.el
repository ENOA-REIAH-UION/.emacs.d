;;; early-init.el --- Early startup configuration -*- lexical-binding: t; -*-

;; Keep generated runtime data under var/.
(defconst init-var-directory
  (expand-file-name "var/" user-emacs-directory)
  "Directory for generated runtime data.")

(make-directory init-var-directory t)

(defun init-var-file (name)
  "Return the absolute path for NAME inside the runtime directory."
  (expand-file-name name init-var-directory))

(dolist (directory '("backups" "auto-save" "eln-cache" "url" "transient"
                     "auto-save-list" "snippets"))
  (make-directory (init-var-file directory) t))

;; Redirect the native compilation cache when supported.
(when (boundp 'startup-redirect-eln-cache)
  (startup-redirect-eln-cache (init-var-file "eln-cache/")))

;; Keep generated files and package data in var/.
(setq auto-save-list-file-prefix
      (init-var-file "auto-save-list/.saves-")
      yas-snippet-dirs
      (list (init-var-file "snippets/"))
      backup-directory-alist
      `(("." . ,(init-var-file "backups")))
      auto-save-file-name-transforms
      `((".*" ,(init-var-file "auto-save/") t))
      recentf-save-file (init-var-file "recentf")
      savehist-file (init-var-file "savehist")
      save-place-file (init-var-file "places")
      bookmark-default-file (init-var-file "bookmarks")
      url-history-file (init-var-file "url/history")
      transient-history-file-name (init-var-file "transient/history.el")
      project-list-file (init-var-file "projects")
      tramp-persistency-file-name (init-var-file "tramp")
      custom-file (init-var-file "custom.el")
      package-quickstart-file (init-var-file "package-quickstart.el"))

;; Prevent package.el from initializing before init.el.
(setq package-enable-at-startup nil
      frame-inhibit-implied-resize t
      inhibit-startup-screen t
      inhibit-startup-message t
      inhibit-startup-echo-area-message user-login-name
      gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)

;; Disable unused graphical interface elements before the first frame.
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Use UTF-8 by default.
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8-unix)

;;; early-init.el ends here
