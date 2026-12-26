;;; init-completion.el --- Completion framework -*- lexical-binding: t; -*-

;; Vertico displays completion candidates in the minibuffer.
(use-package vertico
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t)
  (vertico-count 12))

;; Orderless provides flexible, space-separated matching.
(use-package orderless
  :init
  (setq completion-styles '(orderless basic)
        completion-category-defaults nil
        completion-category-overrides
        '((file (styles basic partial-completion)))))

;; Marginalia adds contextual annotations to completion candidates.
(use-package marginalia
  :init
  (marginalia-mode 1))

;; Consult provides commands for buffers, lines, symbols, projects, and ripgrep.
(use-package consult
  :bind (("C-s" . consult-line)
         ("C-x b" . consult-buffer)
         ("M-y" . consult-yank-pop)
         ("M-g g" . consult-goto-line)
         ("M-g i" . consult-imenu)
         ("C-c s" . consult-ripgrep))
  :custom
  (consult-preview-key '(:debounce 0.25 any)))

;; Embark provides contextual actions for completion candidates.
(use-package embark
  :bind (("C-." . embark-act)
         ("C-;" . embark-dwim)
         ("C-h B" . embark-bindings)))

(use-package embark-consult
  :after (embark consult)
  :hook (embark-collect-mode . consult-preview-at-point-mode))

;; Corfu uses the built-in completion-at-point-functions interface.
(use-package corfu
  :init
  (global-corfu-mode 1)
  :custom
  (corfu-cycle t)
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (corfu-preselect 'prompt)
  (corfu-quit-no-match 'separator)
  :bind (:map corfu-map
              ("M-SPC" . corfu-insert-separator)))

;; Cape provides composable completion sources.
(use-package cape
  :init
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-dabbrev))

(use-package helpful
  :bind (("C-h f" . helpful-callable)
         ("C-h v" . helpful-variable)
         ("C-h k" . helpful-key)
         ("C-h x" . helpful-command)))

(provide 'init-completion)
;;; init-completion.el ends here
