;;; init-font.el --- Font configuration -*- lexical-binding: t; -*-

;;
;; Emacs can run in two modes:
;;   1. GUI (emacs, emacsclient -c)
;;      - Font is set here.
;;   2. Terminal (emacs -nw, emacsclient -t)
;;      - Font comes from terminal emulator settings.
;;
;; To keep things consistent, set the same font family/size in both.
;;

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

(provide 'init-font)
;;; init-font.el ends here
