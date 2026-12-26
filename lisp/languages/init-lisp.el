;;; init-lisp.el --- Lisp language support -*- lexical-binding: t; -*-

(add-hook 'emacs-lisp-mode-hook #'eldoc-mode)
(add-hook 'lisp-interaction-mode-hook #'eldoc-mode)
(add-hook 'scheme-mode-hook #'eglot-ensure)

(use-package paredit
  :hook ((emacs-lisp-mode . paredit-mode)
         (lisp-mode . paredit-mode)
         (scheme-mode . paredit-mode)))

(provide 'init-lisp)
;;; init-lisp.el ends here
