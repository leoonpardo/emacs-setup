
(use-package cape
  :ensure t)

(use-package company
  :ensure t
  :config
  (global-company-mode)

  ;; solo usar CAPF (donde está cape)
  (setq company-backends '(company-capf) 
        
        company-require-match nil
	
        company-idle-delay nil
        company-minimum-prefix-length 1))

;; SOLO palabras del buffer
(setq completion-at-point-functions
      (list #'cape-dabbrev))

;; forzar popup
(global-set-key (kbd "1") #'company-manual-begin)

;; ocultar con espacio
;(with-eval-after-load 'company
;  (define-key company-active-map (kbd "SPC") #'company-abort))
;; reemplazar CAPF en emacs-lisp-mode
(add-hook 'emacs-lisp-mode-hook
          (lambda ()
            (setq-local completion-at-point-functions
                        (list #'cape-dabbrev))))

(setq-default completion-at-point-functions
              (list #'cape-dabbrev))

(defun my-dynamic-word-suggestions ()
  "Muestra palabras del buffer en un buffer temporal sin bloquear la edición."
  (interactive)
  (let* ((bounds (bounds-of-thing-at-point 'word))
         (prefix (if bounds 
                     (buffer-substring-no-properties (car bounds) (cdr bounds))
                   ""))
         (candidates (let ((words '()))
                       (save-excursion
                         (goto-char (point-min))
                         (while (re-search-forward "\\w+" nil t)
                           (let ((w (match-string-no-properties 0)))
                             (unless (string= w prefix) (push w words))))
                         (delete-dups (sort words 'string<)))))
         (matches (cl-remove-if-not
                   (lambda (c) (string-prefix-p prefix c))
                   candidates)))
    
    (if (not matches)
        (message "No hay coincidencias para '%s'" prefix)
      ;; Creamos y mostramos un buffer temporal con las opciones
      (with-output-to-temp-buffer "*Sugerencias*"
        (with-current-buffer "*Sugerencias*"
          (dolist (m matches)
            (insert m "\n"))))
      (message "Opciones mostradas en *Sugerencias*. Sigue escribiendo..."))))

