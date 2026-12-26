;;; init-editing.el --- Editing enhancements -*- lexical-binding: t; -*-

(setq kill-do-not-save-duplicates t
      mark-ring-max 32
      global-mark-ring-max 64
      set-mark-command-repeat-pop t
      enable-recursive-minibuffers t
      minibuffer-depth-indicate-mode t)

;; Modal editing
(use-package evil
  :demand t
  :init
  (setq evil-want-C-u-scroll t
        evil-want-C-i-jump nil
        evil-want-integration t
        evil-want-keybinding nil
        evil-undo-system 'undo-redo)
  :config
  (evil-mode 1))
  ;; Predefine for Evil on Emacs 31; avoids void-variable in emacsclient
  ;; fix: https://github.com/emacs-evil/evil/issues/1983
  (defvar evil-mode-buffers '())

;; God mode
(use-package god-mode
  :disabled t
  :after evil
  :demand t
  :config
  (evil-define-key '(normal visual) 'global
    (kbd "SPC") #'god-execute-with-current-bindings))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

(use-package avy
  :after evil
  :bind
  (:map evil-normal-state-map
        ("s" . avy-goto-char)
        ("g s" . avy-goto-char-timer)
        ("g l" . avy-goto-line)))

(use-package expand-region
  :bind (("C-=" . er/expand-region)))

(use-package multiple-cursors
  :bind (("C-S-c C-S-c" . mc/edit-lines)
         ("C->" . mc/mark-next-like-this)
         ("C-<" . mc/mark-previous-like-this)))

(use-package yasnippet
  :init
  (yas-global-mode 1))

(use-package yasnippet-snippets
  :after yasnippet)

(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))

(use-package xclip
  :demand t
  :config
  (xclip-mode 1))

(provide 'init-editing)
;;; init-editing.el ends here
