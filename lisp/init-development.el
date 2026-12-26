;;; init-development.el --- Development tools -*- lexical-binding: t; -*-

(setq compilation-scroll-output 'first-error
      compilation-always-kill t
      compilation-ask-about-save nil)

(add-hook 'prog-mode-hook #'flymake-mode)

(setq flymake-no-changes-timeout 0.5
      flymake-show-diagnostics-at-end-of-line t)

(use-package editorconfig
  :init
  (editorconfig-mode 1))

(use-package diff-hl
  :hook ((prog-mode . diff-hl-mode)
         (vc-dir-mode . diff-hl-dir-mode))
  :init
  (global-diff-hl-mode 1))

(provide 'init-development)
;;; init-development.el ends here
