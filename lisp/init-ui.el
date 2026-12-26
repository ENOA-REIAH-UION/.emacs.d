;;; init-ui.el --- User interface -*- lexical-binding: t; -*-

(setq frame-title-format '("%b — Emacs")
      visible-bell nil
      use-dialog-box nil
      use-file-dialog nil
      initial-scratch-message nil
      initial-major-mode 'fundamental-mode
      cursor-in-non-selected-windows nil
      blink-cursor-mode -1
      display-line-numbers-type 'relative)

(setq-default display-line-numbers-type 'relative)

(global-display-line-numbers-mode 1)

;; Buffer tabs
(global-tab-line-mode 1)

(setq tab-line-exclude-buffers "\\`\\*")
(setq tab-line-tabs-window-buffers-filter-function
      #'tab-line-tabs-non-excluded)

;; 启用括号匹配高亮。
(show-paren-mode 1)

;; 启用终端鼠标支持。
;; 允许在终端环境下使用鼠标进行交互。
(xterm-mouse-mode 1)

;; 退出 Emacs 时要求用户确认。
(setq confirm-kill-emacs 'y-or-n-p)

(use-package which-key
  :custom
  (which-key-idle-delay 0.7)
  :config
  (which-key-mode 1))

(use-package modus-themes
  :disabled t
  :demand t
  :custom
  (modus-themes-italic-constructs nil)
  (modus-themes-bold-constructs t)
  (modus-themes-mixed-fonts t)
  :config
  (load-theme 'modus-vivendi t))

(use-package kanagawa-themes
  :ensure t
  :demand t
  :custom
  (kanagawa-themes-comment-italic nil)
  (kanagawa-themes-keyword-italic nil)
  :config
  (load-theme 'kanagawa-wave t))

(defun my/chinese-word-count ()
  (save-excursion
    (save-restriction
      (widen)
      (goto-char (point-min))
      (let ((count 0))
        (while (re-search-forward "\\cc\\|[A-Za-z]+\\|[0-9]+" nil t)
          (setq count (1+ count)))
        count))))

(defun my/chinese-word-count-mode-p ()
  (derived-mode-p 'org-mode 'markdown-mode 'text-mode))

(defun my/doom-modeline-buffer-size (result)
  (if (and (my/chinese-word-count-mode-p)
           size-indication-mode
           (stringp result)
           (string-match "%I" result))
      (let* ((start (match-beginning 0))
             (end (match-end 0))
             (properties (text-properties-at start result))
             (count (apply #'propertize
                           (number-to-string (my/chinese-word-count))
                           properties)))
        (concat (substring result 0 start)
                count
                (substring result end)))
    result))

(use-package doom-modeline
  :ensure t
  :init
  (doom-modeline-mode 1)
  (size-indication-mode 1)
  :config
  (advice-add 'doom-modeline-segment--matches
              :filter-return
              #'my/doom-modeline-buffer-size))

(provide 'init-ui)
;;; init-ui.el ends here
