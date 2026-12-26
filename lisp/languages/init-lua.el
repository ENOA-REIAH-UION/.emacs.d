;;; init-lua.el --- Lua language support -*- lexical-binding: t; -*-

;; lua-ts-mode is built into Emacs 30 and later.
(add-to-list 'auto-mode-alist '("\\.lua\\'" . lua-ts-mode))
(add-hook 'lua-ts-mode-hook #'eglot-ensure)

(setq lua-ts-indent-offset 4)

(provide 'init-lua)
;;; init-lua.el ends here
