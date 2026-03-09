;edicion de colores para emacs
(defface my-dot-face
  '((t (:foreground "#000000" :weight bold)))
  "Face for highlighting dots.")
(set-face-attribute 'my-dot-face nil :foreground "#000000")
(defun highlight-dots ()
  (font-lock-add-keywords
   nil
      '(("-" . 'my-dot-face)
      ("*" . 'my-dot-face)
      ("!" . 'my-dot-face)
      ("<" . 'my-dot-face)
      ("&" . 'my-dot-face)
      (">" . 'my-dot-face)
      ("[.=+]" . 'my-dot-face))
   'append)
  (font-lock-flush)
  (font-lock-ensure))
(add-hook 'emacs-lisp-mode-hook #'highlight-dots)
(add-hook 'python-mode-hook #'highlight-dots)			
(add-hook 'web-mode-hook #'highlight-dots)
(add-hook 'typescript-mode-hook #'highlight-dots)

(add-hook 'c++-mode-hook #'highlight-dots)
(add-hook 'js-mode-hook #'highlight-dots)


(use-package rainbow-delimiters
  :hook (prog-mode . rainbow-delimiters-mode))


(custom-set-faces
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#000000")))) ; azul
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#000000")))) ; violeta
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#000000")))) ; turquesa
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#000000")))) ; verde
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#000000")))) ; rosado
 '(rainbow-delimiters-depth-6-face ((t (:foreground "#000000")))) ; amarillo
 '(rainbow-delimiters-depth-7-face ((t (:foreground "#000000")))))
