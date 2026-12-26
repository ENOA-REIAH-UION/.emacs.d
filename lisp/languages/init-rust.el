;;; init-rust.el --- Rust language support -*- lexical-binding: t; -*-

(use-package rust-ts-mode
  :mode "\\.rs\\'"
  :hook (rust-ts-mode . eglot-ensure))

(provide 'init-rust)
;;; init-rust.el ends here
