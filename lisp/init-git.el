;;; init-git.el --- Git integration -*- lexical-binding: t; -*-

(use-package magit
  :bind (("C-x g" . magit-status))
  :custom
  (magit-display-buffer-function
   #'magit-display-buffer-same-window-except-diff-v1)
  (magit-save-repository-buffers 'dontask))

(use-package git-commit
  :ensure nil
  :demand t
  :config
  (defun init-git-commit-setup ()
    "Configure the appearance of Git commit message buffers."
    (setq-local fill-column 72)
    (visual-line-mode 1))

  (add-hook 'git-commit-setup-hook #'init-git-commit-setup))

(use-package git-rebase
  :ensure nil
  :after magit
  :hook
  (git-rebase-mode . hl-line-mode)
  :custom
  (git-rebase-show-instructions t))

(use-package magit-diff
  :ensure nil
  :after magit
  :custom
  (magit-diff-refine-hunk 'all)
  (magit-diff-paint-whitespace nil))

(use-package magit-log
  :ensure nil
  :after magit
  :custom
  (magit-log-margin '(t age-abbreviated))
  (magit-log-show-refname-after-summary t))

(use-package git-timemachine
  :commands git-timemachine)

(use-package diff-hl
  :hook
  (magit-pre-refresh . diff-hl-magit-pre-refresh)
  (magit-post-refresh . diff-hl-magit-post-refresh)
  :config
  (global-diff-hl-mode 1)
  (diff-hl-flydiff-mode 1))

(provide 'init-git)
;;; init-git.el ends here