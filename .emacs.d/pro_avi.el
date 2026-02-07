;; 
(use-package avy
  :ensure t
  :bind
  (("C-:" . avy-goto-char)        ;; saltar a un carácter
   ("C-'" . avy-goto-char-2)      ;; saltar a dos caracteres
   ("M-g f" . avy-goto-line)      ;; saltar a una línea
   ("M-g w" . avy-goto-word-1)))  ;; saltar a palabra
(defvar x-search "def")       
(defvar accion-buscar nil)
(defun pro-searh () 
    (interactive)
    (setq my-toggle-var 0)
    (define-key minibuffer-local-map (kbd "TAB")
        (lambda ()
	    (interactive)
	    (setq my-toggle-var 4))
	) 
    (define-key minibuffer-local-map (kbd "SPC")
	(lambda ()
	    (interactive)
	    (setq my-toggle-var 3)
	    (messages-mode my-toggle-var)
	    (setq accion-buscar 'buscar-on)
	    (exit-minibuffer)
	)
    )
    (let* ((name (read-string "buscar : ")))
	(pcase accion-buscar 
	    ('buscar-on 
	      (setq x-search name)
	      (message "buscando : %s" x-search)
	    )
	)
	)
)
(defvar xbuscar "g"
  "Carácter por defecto para `my-avy-goto-char-input`.")

(defun pro-avi ()
  (interactive)
  ;; Definimos la tecla directamente en el mapa del minibuffer
  (setq my-toggle-var 0)
  (define-key minibuffer-local-map (kbd "TAB")
    (lambda ()
      (interactive)
      (setq my-toggle-var 4)))
  ;; Pedimos un input al usuario
  (let ((name (read-string "caracter : ")))
    (setq xbuscar name)
    (my-avy-goto-char-input)
    ))

(defun my-set-xbuscar ()
  "Pide un carácter y lo guarda en `xbuscar`."
  (interactive)
  (setq xbuscar (string (read-char "Nuevo carácter: "))))

(defun my-avy-goto-char-input ()
  "Salta con avy usando el carácter guardado en `xbuscar`."
  (interactive)
  (avy-goto-char (string-to-char xbuscar)))
