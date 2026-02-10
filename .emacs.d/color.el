;edicion de colores para emacs

(defface my-dot-face
  '((t (:foreground "#B6A0FF")))
  "Face for highlighting dots.")

(set-face-attribute 'my-dot-face nil :foreground "#B6A0FF")

(defun highlight-dots ()
  (font-lock-add-keywords
   nil
   '(("\\." . 'my-dot-face))
   'append)
  (font-lock-flush)
  (font-lock-ensure))

(add-hook 'emacs-lisp-mode-hook #'highlight-dots)
(add-hook 'python-mode-hook #'highlight-dots)			;
(add-hook 'web-mode-hook #'highlight-dots)
(add-hook 'typescript-mode-hook #'highlight-dots)

(add-hook 'c++-mode-hook #'highlight-dots)
(add-hook 'js-mode-hook #'highlight-dots)


(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))


(custom-set-faces
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#6AE4B9")))) ; azul
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#B6A0FF")))) ; violeta
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#6AE4B9")))) ; turquesa
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#D0BC00")))) ; verde
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#FEACD0")))) ; rosado
 '(rainbow-delimiters-depth-6-face ((t (:foreground "#D0BC00")))) ; amarillo
 '(rainbow-delimiters-depth-7-face ((t (:foreground "#C6D0E9")))))
