;;; init-package.el --- Package management -*- lexical-binding: t; -*-

(require 'package)

;; Keep package archives and the GnuPG keyring under var/.
(setq package-user-dir
      (expand-file-name "var/elpa/" user-emacs-directory)
      package-gnupghome-dir
      (expand-file-name "gnupg/" package-user-dir))

(make-directory package-gnupghome-dir t)
(set-file-modes package-gnupghome-dir #o700)

(setq package-archives
      '(("gnu"    . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa"  . "https://mirrors.bfsu.edu.cn/elpa/melpa/")
        ("etaf"   . "https://etaf.top/packages/"))
      package-archive-priorities
      '(("gnu" . 20) ("nongnu" . 10) ("melpa" . 5))
      package-install-upgrade-built-in t
      package-native-compile t
      package-quickstart t)

(package-initialize)

;; use-package is built into Emacs 30 and later.
(require 'use-package)
(setq use-package-always-defer t
      use-package-always-ensure t
      use-package-expand-minimally t)

(provide 'init-package)
;;; init-package.el ends here