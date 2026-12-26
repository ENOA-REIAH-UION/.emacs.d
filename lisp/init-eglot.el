;;; init-eglot.el --- Language server integration -*- lexical-binding: t; -*-

(require 'eglot)

(setq eglot-autoshutdown t
      eglot-events-buffer-size 0
      eglot-sync-connect 3
      eglot-autoreconnect nil
      eglot-send-changes-idle-time 0.5)

(with-eval-after-load 'eglot
  (define-key eglot-mode-map (kbd "C-c l r") #'eglot-rename)
  (define-key eglot-mode-map (kbd "C-c l a") #'eglot-code-actions)
  (define-key eglot-mode-map (kbd "C-c l f") #'eglot-format)
  (define-key eglot-mode-map (kbd "C-c l q") #'eglot-show-workspace-configuration))

(provide 'init-eglot)
;;; init-eglot.el ends here
