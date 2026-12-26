;;; init-org.el --- Org workflow -*- lexical-binding: t; -*-

(require 'org)
(require 'org-capture)

;; Org files are user data, not generated runtime cache.
(setq org-directory (expand-file-name "org/" (or (getenv "HOME") "~"))
      org-default-notes-file (expand-file-name "inbox.org" org-directory)
      org-agenda-files (list org-directory)
      org-startup-indented t
      org-hide-emphasis-markers t
      org-ellipsis "…"
      org-log-done 'time
      org-return-follows-link t
      org-src-window-setup 'current-window
      org-edit-src-content-indentation 0
      org-confirm-babel-evaluate t
      org-use-fast-todo-selection t
      org-todo-keywords
      '((sequence "TODO(t)" "NEXT(n)" "WAIT(w@)" "|" "DONE(d!)" "CANCELLED(c@)")))

(make-directory org-directory t)

;; Capture templates.
(setq org-capture-templates
      '(("t" "Task" entry
         (file+headline org-default-notes-file "Tasks")
         "* TODO %?\n  %U\n")
        ("n" "Note" entry
         (file+headline org-default-notes-file "Notes")
         "* %?\n  %U\n")))

;; Org key bindings.
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

;; Enable Babel languages.
(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((emacs-lisp . t)
     (shell . t)
     (python . t))))

;; Keep Org tables aligned.
(setq org-table-automatic-realign t
      org-startup-align-all-tables t)

;; Modernize Org buffers.
(use-package org-modern
  :hook (org-mode . org-modern-mode)
  :custom
  (org-modern-star 'replace)
  (org-modern-list '((43 . "•") (45 . "–") (42 . "◦")))
  (org-modern-table nil)
  (org-modern-block-fringe nil))

;; ETAF installer and Org application.
(use-package etaf-install
  :ensure t
  :pin etaf
  :config
  (etaf-install-ensure '(etaf-org)))

(use-package etaf-org
  :ensure t
  :pin etaf
  :commands (etaf-org-open
             etaf-org-preview))

;; Org-roam knowledge base.
(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory (expand-file-name "roam/" org-directory))
  (org-roam-db-location (expand-file-name "var/org-roam.db" user-emacs-directory))
  (org-roam-completion-everywhere t)
  (org-roam-node-display-template
   (concat "${title:*} "
           (propertize "${tags:10}" 'face 'org-tag)))
  :bind (("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n c" . org-roam-capture)
         ("C-c n g" . org-roam-graph))
  :config
  (make-directory org-roam-directory t)
  (org-roam-db-autosync-mode))

(use-package org-novelist
  :vc (:url "https://github.com/sympodius/org-novelist.git"
       :rev :newest)  ; Use the latest commit, rather than the latest release. For latest release, remove ":rev :newest"
  :custom
    (org-novelist-author "John Urquhart Ferguson")  ; The default author name to use when exporting a story. Each story can also override this setting
    (org-novelist-author-email "mail@johnurquhartferguson.info")  ; The default author contact email to use when exporting a story. Each story can also override this setting
    (org-novelist-automatic-referencing-p nil)  ; Set this variable to 't' if you want Org Novelist to always keep note links up to date. This may slow down some systems when operating on complex stories. It defaults to 'nil' when not set
  :bind (("C-c n n s" . org-novelist-new-story)
          :map org-novelist-mode-map
          ("C-c n n c" . org-novelist-new-chapter)
          ("C-c n d c" . org-novelist-destroy-chapter)
          ("C-c n r c" . org-novelist-rename-chapter)
          ("C-c n n a" . org-novelist-new-character)
          ("C-c n d a" . org-novelist-destroy-character)
          ("C-c n r a" . org-novelist-rename-character)
          ("C-c n n p" . org-novelist-new-prop)
          ("C-c n d p" . org-novelist-destroy-prop)
          ("C-c n r p" . org-novelist-rename-prop)
          ("C-c n n l" . org-novelist-new-place)
          ("C-c n d l" . org-novelist-destroy-place)
          ("C-c n r l" . org-novelist-rename-place)
          ("C-c n u"   . org-novelist-update-references)
          ("C-c n r s" . org-novelist-rename-story)
          ("C-c n e"   . org-novelist-export-story)
          ("C-c n l l" . org-novelist-link-to-story)
          ("C-c n l u" . org-novelist-unlink-from-story)
          ("C-c n t"   . org-novelist-toggle-automatic-referencing)))

(provide 'init-org)
;;; init-org.el ends here
