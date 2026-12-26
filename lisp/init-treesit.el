;;; init-treesit.el --- Tree-sitter configuration -*- lexical-binding: t; -*-

(when (and (fboundp 'treesit-available-p) (treesit-available-p))
  ;; Declare grammar sources without installing them during startup.
  (setq treesit-font-lock-level 4
        treesit-language-source-alist
        '((bash "https://github.com/tree-sitter/tree-sitter-bash")
          (c "https://github.com/tree-sitter/tree-sitter-c")
          (cpp "https://github.com/tree-sitter/tree-sitter-cpp")
          (css "https://github.com/tree-sitter/tree-sitter-css")
          (go "https://github.com/tree-sitter/tree-sitter-go")
          (html "https://github.com/tree-sitter/tree-sitter-html")
          (javascript "https://github.com/tree-sitter/tree-sitter-javascript")
          (json "https://github.com/tree-sitter/tree-sitter-json")
          (lua "https://github.com/tree-sitter-grammars/tree-sitter-lua")
          (python "https://github.com/tree-sitter/tree-sitter-python")
          (rust "https://github.com/tree-sitter/tree-sitter-rust")
          (toml "https://github.com/tree-sitter/tree-sitter-toml")
          (yaml "https://github.com/ikatyang/tree-sitter-yaml")))

  ;; Each entry contains the legacy mode, Tree-sitter mode, and grammar.
  (defconst init-treesit-mode-remaps
    '((bash-mode bash-ts-mode bash)
      (c-mode c-ts-mode c)
      (c++-mode c++-ts-mode cpp)
      (css-mode css-ts-mode css)
      (go-mode go-ts-mode go)
      (html-mode html-ts-mode html)
      (js-mode js-ts-mode javascript)
      (json-mode json-ts-mode json)
      (lua-mode lua-ts-mode lua)
      (python-mode python-ts-mode python)
      (rust-mode rust-ts-mode rust)
      (toml-mode toml-ts-mode toml)
      (yaml-mode yaml-ts-mode yaml))
    "Legacy major modes, Tree-sitter modes, and grammar names.")

  (defun init-treesit-enable-remap (language)
    "Enable the Tree-sitter mode remap for LANGUAGE when its grammar is available."
    (when (treesit-language-available-p language)
      (dolist (entry init-treesit-mode-remaps)
        (when (eq (nth 2 entry) language)
          (add-to-list 'major-mode-remap-alist
                       (cons (nth 0 entry) (nth 1 entry)))))))

  (defun init-treesit-install-grammar (language)
    "Install the Tree-sitter grammar for LANGUAGE."
    (interactive
     (list
      (intern
       (completing-read
        "Install grammar: "
        (mapcar (lambda (entry) (symbol-name (car entry)))
                treesit-language-source-alist)
        nil t))))
    (unless (treesit-language-available-p language)
      (treesit-install-language-grammar language))
    (init-treesit-enable-remap language))

  ;; Enable remapping only for grammars that are already installed.
  (dolist (entry init-treesit-mode-remaps)
    (init-treesit-enable-remap (nth 2 entry))))

(provide 'init-treesit)
;;; init-treesit.el ends here
