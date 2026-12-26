;;; init-c.el --- C and C++ language support -*- lexical-binding: t; -*-

(add-hook 'c-ts-mode-hook #'eglot-ensure)
(add-hook 'c++-ts-mode-hook #'eglot-ensure)

(provide 'init-c)
;;; init-c.el ends here
