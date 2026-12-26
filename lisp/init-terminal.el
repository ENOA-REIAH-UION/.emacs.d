;;; init-terminal.el --- Terminal integration -*- lexical-binding: t; -*-

(setq eshell-history-size 10000
      eshell-hist-ignoredups t
      eshell-scroll-to-bottom-on-input 'this
      eshell-scroll-to-bottom-on-output 'this)

(use-package vterm
  :commands vterm
  :custom
  (vterm-max-scrollback 10000))

(use-package eat
  :commands eat)

(provide 'init-terminal)
;;; init-terminal.el ends here
