;; Add personal Lisp libraries to the load-path.
(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))

;; Add third-party packages to the load-path.
(add-to-list 'load-path
	     (expand-file-name "site-lisp/neotree" user-emacs-directory))

;; Load personal configurations.
(require 'init-neotree)

;; --------------------------------
;; Font configuration for Emacs GUI
;; --------------------------------
;;
;; Emacs can run in two modes:
;;   1. GUI (emacs, emacsclient -c)
;;      - Font is set here.
;;   2. Terminal (emacs -nw, emacsclient -t)
;;      - Font comes from terminal emulator settings.
;;
;; To keep things consistent, set the same font family/size in both.

(defgroup exz nil
  "Personal settings."
  :group 'faces)

(defcustom exz:font "Monospace"
  "Default font family."
  :type 'string
  :group 'exz)

(defcustom exz:font-size 10
  "Default font size in points."
  :type 'integer
  :group 'exz)

(defun exz:use-default-font ()
  "Set the default font for selected and future frames."
  (set-face-attribute 'default nil
		      :family exz:font
		      :height (* 10 exz:font-size))
  (setq default-frame-alist
	(cons (cons 'font (format "%s-%d" exz:font exz:font-size))
	                  (assq-delete-all 'font default-frame-alist))))

(when (display-graphic-p)
  (exz:use-default-font))

;; Theme files go here:
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")

;; Set color scheme.
(load-theme 'vs-light t)

;; Disable GUI elements in terminal Emacs.
(unless (display-graphic-p)
  ;; Disable the startup screen.
  (setq inhibit-startup-screen t)

  ;; Disable the menu-bar.
  (menu-bar-mode -1)

  ;; Disable the tool-bar.
  (tool-bar-mode -1)

  ;; Disable the vertical scroll-bars.
  (scroll-bar-mode -1)

  ;; Disable cursor blinking when running Emacs in a terminal.
  (setq visible-cursor nil)
)

;; Highlight the active region.
(transient-mark-mode t)

;; Show column numbers.
(column-number-mode t)

;; Highlight trailing whitespace.
(setq-default show-trailing-whitespace t)

;; Highlight matching parentheses.
(show-paren-mode t)

;; In GUI frames, use a box cursor for consisteny with terminal Emacs.
(setq-default cursor-type 'box)

;; In GUI frames, disable cursor blinking for consistency with terminal Emacs.
(when (display-graphic-p)
  (blink-cursor-mode 0))

;; Keep autosave and backup files under the Emacs configuration directory.
(let ((autosave-dir (expand-file-name "autosaves/" user-emacs-directory))
      (backup-dir (expand-file-name "backups/" user-emacs-directory)))
  ;; Emacs does not create these directories for you.
  (make-directory autosave-dir t)
  (make-directory backup-dir t)

  (setq auto-save-file-name-transforms `((".*" ,autosave-dir t))
	backup-directory-alist `((".*" . ,backup-dir))))

;; Prefer UTF-8 to ISO-8859-1.
(prefer-coding-system 'utf-8)

;; Customize how Emacs labels the current end-of-line convention in the
;; mode line:
;;   LF    -> "LF"    (Unix / GNU/Linux)
;;   CRLF  -> "CRLF"  (Windows / DOS)
;;   CR    -> "CR"    (classic Mac)
;;
;; Without these overrides, Emacs uses the default mode-line labels:
;;   ":" for LF, "(DOS)" for CRLF, and "(Mac)" for CR.
(setq eol-mnemonic-unix "LF")
(setq eol-mnemonic-dos "CRLF")
(setq eol-mnemonic-mac "CR")
