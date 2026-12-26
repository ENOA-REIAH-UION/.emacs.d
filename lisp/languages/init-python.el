;;; init-python.el --- Python language support -*- lexical-binding: t; -*-

(add-hook 'python-ts-mode-hook #'eglot-ensure)
(setq python-indent-offset 4)

(provide 'init-python)
;;; init-python.el ends here
