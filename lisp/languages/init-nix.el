;;; init-nix.el --- Nix language support -*- lexical-binding: t; -*-

(use-package nix-ts-mode
  :mode "\\.nix\\'"
  :hook (nix-ts-mode . eglot-ensure))

(provide 'init-nix)
;;; init-nix.el ends here
