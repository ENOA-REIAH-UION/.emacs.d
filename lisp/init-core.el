;;; init-core.el --- Core behavior -*- lexical-binding: t; -*-

;; Configure file saving and general editor behavior.
(setq make-backup-files t
      backup-by-copying t
      version-control t
      delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      create-lockfiles nil
      auto-save-default t
      auto-save-timeout 20
      auto-save-interval 200
      ring-bell-function #'ignore
      use-short-answers t
      confirm-kill-processes nil
      require-final-newline t
      sentence-end-double-space nil
      read-process-output-max (* 1024 1024)
      process-adaptive-read-buffering nil
      large-file-warning-threshold (* 20 1024 1024)
      inhibit-compacting-font-caches t
      scroll-conservatively 101
      scroll-margin 99999
      maximum-scroll-margin 0.5
      hscroll-margin 99999
      scroll-preserve-screen-position t
      mouse-wheel-scroll-amount '(1 ((shift) . 5))
      mouse-wheel-progressive-speed nil
      redisplay-skip-fontification-on-input t
      fast-but-imprecise-scrolling t)

;; Set default editing conventions.
(setq-default indent-tabs-mode nil
              tab-width 4
              fill-column 80)

(delete-selection-mode 1)
(global-auto-revert-mode 1)
(setq global-auto-revert-non-file-buffers t)
(save-place-mode 1)
(savehist-mode 1)
(recentf-mode 1)
(winner-mode 1)
(show-paren-mode 1)
(electric-pair-mode 1)
(column-number-mode 1)
(size-indication-mode 1)

;; Raise the garbage-collection threshold during startup, then restore it.
(setq gc-cons-threshold most-positive-fixnum
      gc-cons-percentage 0.6)
(add-hook 'emacs-startup-hook
          (lambda ()
            (setq gc-cons-threshold (* 32 1024 1024)
                  gc-cons-percentage 0.1)))

;; 禁止光标闪烁。
;; 闪烁不仅容易分散注意力，
;; 还可能干扰某些局部修改光标外观的次要模式，
;; 例如 Treemacs。
(when (bound-and-true-p blink-cursor-mode)
  (blink-cursor-mode -1))

(setq
 ;; 禁止与当前光标所在位置匹配的括号闪烁，
 ;; 避免产生不必要的视觉干扰。
 blink-matching-paren nil

 ;; 当窗口未获得焦点时，
 ;; 不绘制其中的光标和选区，从而减少界面渲染开销。
 highlight-nonselected-windows nil)


(provide 'init-core)
;;; init-core.el ends here