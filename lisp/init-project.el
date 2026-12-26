;;; init-project.el --- Project management -*- lexical-binding: t; -*-

(require 'project)

(setq project-switch-commands
      '((project-find-file "Find file")
        (project-find-regexp "Find regexp")
        (project-dired "Dired")
        (project-vc-dir "VC")
        (project-shell "Shell")))

(global-set-key (kbd "C-c p") project-prefix-map)

(use-package consult
  :after project
  :bind (:map project-prefix-map
              ("b" . consult-project-buffer)
              ("r" . consult-ripgrep)))

(provide 'init-project)
;;; init-project.el ends here
