;;; -*- lexicalinding: t -*-

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(column-number-mode t)
 '(custom-enabled-themes '(modus-vivendi))
 '(custom-safe-themes
   '("9b9d7a851a8e26f294e778e02c8df25c8a3b15170e6f9fd6965ac5f2544ef2a9"
     "456697e914823ee45365b843c89fbc79191fdbaff471b29aad9dcbe0ee1d5641"
     "77fff78cc13a2ff41ad0a8ba2f09e8efd3c7e16be20725606c095f9a19c24d3d"
     "d97ac0baa0b67be4f7523795621ea5096939a47e8b46378f79e78846e0e4ad3d"
     "e8bd9bbf6506afca133125b0be48b1f033b1c8647c628652ab7a2fe065c10ef0"
     "e4a702e262c3e3501dfe25091621fe12cd63c7845221687e36a79e17cf3a67e0"
     "7771c8496c10162220af0ca7b7e61459cb42d18c35ce272a63461c0fc1336015"
     "5c8a1b64431e03387348270f50470f64e28dfae0084d33108c33a81c1e126ad6"
     "4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
     "7ec8fd456c0c117c99e3a3b16aaf09ed3fb91879f6601b1ea0eeaee9c6def5d9"
     "02d422e5b99f54bd4516d4157060b874d14552fe613ea7047c4a5cfa1288cf4f"
     default))
 '(display-line-numbers-type 'relative)
 '(font-use-system-font t)
 '(global-display-line-numbers-mode t)
 '(package-selected-packages
   '(avy cape company exec-path-from-shell f fzf google-translate ht
	 jsonrpc lv markdown-mode nerd-icons-dired outline-indent
	 project pyvenv rainbow-delimiters spinner theme-buffet tide
	 yasnippet))
 '(safe-local-variable-values '((lexicalinding . t)))
 '(tab-bar-mode t)
 '(tool-bar-mode nil))




 ;; custom-set-face  s was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;;  ;; If there is more than one, they won't work right.
(load "~/.emacs.d/lsp_info.el")
(load "~/.emacs.d/pro_avi.el")
(load "~/.emacs.d/manuel.el") 
(load "~/.emacs.d/autocomplete.el")
(load "~/.emacs.d/color.el")
(add-hook 'dired-mode-hook 'dired-hide-details-mode)
(use-package nerd-icons
  :ensure t)
(use-package nerd-icons-dired
  :ensure t
  :hook (dired-mode . nerd-icons-dired-mode))
(use-package outline-indent
  :ensure t
  :hook (prog-mode . outline-indent-minor-mode))

(setq visible-bell t)

(setq ring-bell-function 'ignore)

;; 


(defun messages-mode (name)
  (setq-default mode-line-format
                (list
                 (format " M %s | " name)   ;; Aquí sí se inserta el valor
			 	
                 " "
                 mode-line-position
                 " "
                 mode-line-modes)))

;; Barra activa en negro con texto blanco
(set-face-attribute 'mode-line nil
                    :background "black"
                    :foreground "white"
                    :box nil)

(setq outline-indent-ellipsis " ▼ ") ; O usa " " para que sea invisible
(setq-default truncate-lines t)
;; iostrar números de línea
(global-display-line-numbers-mode 1)


 

;; Quitar barra de herramihentas
(tool-bar-mode -1)
;; Quitar menoú
;; 
(menu-bar-mode -1)
;; Quitar scroll
(scroll-bar-mode -1)
    
(setq inhibit-startup-screen t)
    
        
;; Habilitar repositorios
(require 'package)
(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))
;(package-initialize)
    

(use-package exec-path-from-shell
  :ensure t
  :config
  (exec-path-from-shell-initialize)
  (exec-path-from-shell-copy-envs '("PATH" "NODE_PATH")))

(defun cerrar-otros-buffers ()
  "Cierra todos los buffers excepto el actual."
  (interactive)
  (let ((actual (current-buffer)))
    (dolist (buf (buffer-list))
      (unless (eq buf actual)
        (kill-buffer buf)))))


(defvar mi-salto-busqueda nil)
(defvar mi-linea-guardada nil
  "Linea guardada para volver luego.")
(defun guardar-linea-actual ()
  "Guarda la linea actual del cursor."
  (interactive)
  (setq mi-linea-guardada (line-number-at-pos)))

(defun ir-a-linea-guardada ()
  "Salta a la linea previamente guardada."
  (interactive)
  (if mi-linea-guardada
      (progn
        (goto-char (point-min))
        (forward-line (1- mi-linea-guardada)))
    (message "No hay linea guardada")))


(defun ir-a-def-o-class ()
  "Busca funcion (RET) o clase (SPC) por nombre."
  (interactive)
  (let ((map (copy-keymap minibuffer-local-map))
        (modo nil))

    ;; TAB cambia variable (modo especial)
    (define-key map (kbd "<tab>")
      (lambda ()
        (interactive)
        (setq my-toggle-var 4)))

    ;; Tn cambia variable (modo especial)
    (define-key map (kbd ";")
      (lambda ()
        (interactive)
        (yank)))
    ;; SPACE -> buscar class
    (define-key map (kbd "SPC")
      (lambda ()
        (interactive)
        (setq modo 'class)
        (exit-minibuffer)))

    ;; ENTER -> buscar def
    (define-key map (kbd "RET")
      (lambda ()
        (interactive)
        (setq modo 'def)
        (exit-minibuffer)))

    ;; Leer nombre
    (let ((nombre (read-from-minibuffer "Nombre > " nil map)))

      ;; Por defecto si no se camfbio
      (unless modo
        (setq modo 'def))

      (let ((regex
             (pcase modo
               ('def   (format "^\\s-*def\\s-+%s\\s-*(" nombre))
               ('class (format "^\\s-*class\\s-+%s\\b" nombre)))))

        (goto-char (point-min))

        (if (re-search-forward regex nil t)
            (beginning-of-line)
          (message "No se encontro %s %s" modo nombre))))))

    
;; Variable global para controlar el modo
(defvar my-toggle-var 0
  "0 = normal, 1 = navegación, 2 = visual/selección.")
;; Habilitar recentf
(require 'recentf)
(recentf-mode 1 )

;; Opcional: aumentar el número de archivos recordados
(setq recentf-max-saved-items  10 )
(global-set-key (kbd "C-c 1") 'execute-extended-command)



;; Guardar la lista cada vez que cierras un archivo o sales de Emacs
(add-hook 'kill-emacs-hook #'recentf-save-list)
(setq lsp-enable-symbol-highlighting nil)


(defvar mi-accion-salto nil)

(defun mi-salto-personalizado ()
  (interactive)
  (setq mi-salto-busqueda 0)
  (let ((map (copy-keymap minibuffer-local-map))
        (mi-accion-salto nil))

    ;; bajar
    (define-key map (kbd ";")
      (lambda () (interactive)
        (setq mi-accion-salto 'abajo)
        (setq my-toggle-var 1)
        (exit-minibuffer)))
    ;; subir
    (define-key map (kbd "SPC")
      (lambda () (interactive)		
        (setq mi-accion-salto 'arriba)
        (setq my-toggle-var 1)
        (exit-minibuffer)))
    (define-key map (kbd "h")
        (lambda () (interactive)
	(guardar-linea-actual)
	(setq mi-accion-salto 'abajo)
	(setq mi-salto-busqueda 1)
	(exit-minibuffer)))
       
    (define-key map (kbd "q")
        (lambda () (interactive)
	(guardar-linea-actual)
	(setq mi-accion-salto 'arriba)
	(setq mi-salto-busqueda 2)
	(exit-minibuffer)))
	
    ;; absoluto
    (define-key map (kbd "TAB")
      (lambda () (interactive)
        (setq mi-accion-salto 'absoluto)
       (setq my-toggle-var 1)
        (exit-minibuffer)))

    ;; seleccionar arriba (lineas completas)
    (define-key map (kbd "w")
      (lambda () (interactive)
        (setq mi-accion-salto 'sel-arriba)
        (setq my-toggle-var 2)
        (exit-minibuffer)))

    ;; seleccionar abajo (lineas completas)
    (define-key map (kbd "e")
      (lambda () (interactive)
        (setq mi-accion-salto 'sel-abajo)
        (setq my-toggle-var 2)
        (exit-minibuffer)))

    ;; leer numero
    (let* ((num (string-to-number
                 (read-from-minibuffer "Numero: " nil map)))
           (line-start (line-beginning-position))
           (line-end (line-end-position)))

      (pcase mi-accion-salto
        ('abajo
         (forward-line num))

        ('arriba
         (forward-line (- num)))

        ('absoluto
         (goto-char (point-min))
         (forward-line (1- num)))
	 
         ('sel-arriba
         (goto-char line-start)
         (forward-line (- num))
         (set-mark (line-end-position))
         (goto-char line-end)
         (activate-mark))
	 
        ('sel-abajo	
         (goto-char line-start)	
         (set-mark line-start)
         (forward-line num)
         (goto-char (line-end-position))
         (activate-mark))		

        (_ (message "No se eligioi accion")))))
	(cond
          ((= mi-salto-busqueda 1)	    
	   (setq my-toggle-var 0)
	   (mi-busqueda-personalizada))
	   ((= mi-salto-busqueda 2)
	    (setq my-toggle-var 0)
	    (mi-busqueda-personalizada))
	   (t  (message "no Buscar"))
	 )
	)

(defun my-open-dired-left ()
  "Abre Dired en una ventana vertical estrecha a la izquierda estilo Neotree."
  (interactive)
  (let ((window (split-window (selected-window) 100 'left))) ;; ancho reducido a 25 columnas
    (select-window window)
    (dired default-directory)
    (set-window-dedicated-p window t)))

(defun mi-busqueda-personalizada ()
  "Busca palabra con isearch y permite cambiar `my-toggle-var` con TAB o ;."
  (interactive)
  ;; Definir keys en isearch temporalmenbte
  (messages-mode 0)
  (let ((isearch-map (copy-keymap isearch-mode-map)))
    (define-key isearch-map (kbd "<tab>")
      (lambda ()
        (interactive)
        (setq my-toggle-var 4)))
    (define-key isearch-map (kbd ";")	
      (lambda ()
        (interactive)
        (setq my-toggle-var 5)))
	
    ;; SPC → aceptar búsqueda (como RET) y además my-toggle-var = 3
    (define-key isearch-map (kbd "SPC")	
      (lambda ()
        (interactive)
        (setq my-toggle-var 3)
        ;; terminar búsqueda como si fuera RET
	(messages-mode 3)
        (isearch-exit)))
    ;; Activar isearch con el keymap temporal
    (isearch-mode t nil nil nil)
    (setq isearch-mode-map isearch-map)))
;; Alternar entre normal y navegación con ';'
(defun my-toggle ()
  (interactive)
  (cond
   ;; Si estamos en modo visual, copiar selección y volver a navegación
   ((= my-toggle-var 5)
    (setq my-toggle-var 0))
   ((= my-toggle-var 6)
       
     (scroll-up-command (/ (window-height) 2)))
   ((= my-toggle-var 3) (my-next-match))
   ((= my-toggle-var 4)
    (forward-char)
    (setq my-toggle-var 0))
   ((= my-toggle-var 7)
    (progn
    (if (fboundp 'undo-redo)
	(undo-redo)
	(message "redo mo disponible"))
	(message "Redo")))
   ((= my-toggle-var 1)
    (setq my-toggle-var 0))
   (t
    (deactivate-mark)
    (setq my-toggle-var 1)))
   (messages-mode my-toggle-var))
  
;; Activar modo visual con SPACE (solo desde navegación)
(defun my-space-function ()
  (interactive)
  (cond
  ((= my-toggle-var 1)
      (progn
        (setq my-toggle-var 2)
        (set-mark (point)) ;; fija la marca una vez
	(activate-mark)
        (messages-mode my-toggle-var)))
  ((= my-toggle-var 2)
 (progn
   (indent-rigidly (region-beginning) (region-end) -4)))
    ((= my-toggle-var 4)
    (let ((indent (current-indentation)))
      (end-of-line)
      (newline)
      (indent-to indent)
      (indent-to (+ indent 4))
    (setq my-toggle-var 0)(messages-mode my-toggle-var)))
   ((= my-toggle-var 7)
    (progn (undo)))
   ((= my-toggle-var 3) (my-prev-match))
   ((= my-toggle-var 6)
       
    (scroll-down-command (/ (window-height) 2)))
   (t	
    (insert " ")))) ;; de lo contrario, espacio normal
    

;; Funciones para q y w (scroll)

(defun my-q-function ()
  (interactive)
  (cond
   ;; Si estamos en modo visual, copiar selección y volver a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (kill-ring-save (region-beginning) (region-end)) ; copia al portapapeles
      (deactivate-mark))                                ; desactiva selección
    (setq my-toggle-var 1)
    (messages-mode my-toggle-var))
   ;; Si estamos en modo navegación, hacer scroll
   ((or(= my-toggle-var 7)(= my-toggle-var 1))
    (outline-hide-subtree)
    (message "fold"))
    
   ((= my-toggle-var 4)
    (insert "#")
    (setq my-toggle-var 0))
    
   ((= my-toggle-var 3)
    (outline-hide-other)
    (message "fold all")
    (setq my-toggle-var 1))
   (t
    (insert "q")(company-manual-begin))))


(defun my-w-function ()
  (interactive)
  (cond
   ;; Modo njavegación: pegar
   ((= my-toggle-var 1)
       (let ((indent (current-indentation)))
      (newline)
      (yank)
      (indent-to (+ indent))
    (message "Texto pegado")))
  ((= my-toggle-var 3)
      (setq my-toggle-var 0)
      (git-master-push))
  ((= my-toggle-var 2)
      (deactivate-mark)                                ; desactiva selección
      (back-to-indentation)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var))
  ((= my-toggle-var 6) 
      (call-interactively 'kmacro-start-macro)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var)
  )      
  ((= my-toggle-var 4)
    (insert ",")
    (setq my-toggle-var 0))
   (t
    (insert "w")(company-manual-begin) )))
;; Movimiento con j k l y

(defun my-next-match ()
  (interactive)
  (if (and isearch-string (not (string-empty-p isearch-string)))
      (search-forward isearch-string nil t)
    (message "No hay búsqueda activa")))

(defun my-prev-match ()
  (interactive)
  (if (and isearch-string (not (string-empty-p isearch-string)))
      (search-backward isearch-string nil t)
    (message "No hay búsqueda activa")))


(defun my-p ()
  (interactive)
  (cond
   ;; Modo 1 → como "e" en Vim (final de la palabra siguiente)
   ((= my-toggle-var 4)
    (insert "[]")       ; inserta dos comillas dobles
    (backward-char)
        (setq my-toggle-var 0))
        
   ((= my-toggle-var 6)
    (dired-previous-line 1))
     
   ((= my-toggle-var 5)
    (insert "4"))
   ;; Otros modos → insertar "o"
   (t
    (insert "p") )))
    

(defun my-o ()
  (interactive)
  (cond
      
   ((or (= my-toggle-var 6)(= my-toggle-var 1))
    (setq my-toggle-var 7)
    (messages-mode my-toggle-var))
   ;; Modo búsqueda (3) → siguiente coincidencia
   ;;             
   ((= my-toggle-var 5)
    (insert "5"))
   ((= my-toggle-var 4)
    (insert "@")
        (setq my-toggle-var 0))
   ;; Otros modos → insertar "p"
   (t
    (insert "o")(company-manual-begin) )))


(defun my-j ()
  (interactive)
  (cond
 
  ((= my-toggle-var 4)
    (insert "``")
        (setq my-toggle-var 0))
   ((= my-toggle-var 6)
    ;(call-interactively 'dired)
   (my-open-dired-left))
   ((= my-toggle-var 5)
    (insert "3"))

   ;; Normal → escribir "j"
   (t (insert "j")(company-manual-begin)) ))

(defun my-k ()
  (interactive)
  (cond
   ((= my-toggle-var 3)   
    (setq my-toggle-var 1)
    (end-of-buffer)
    (messages-mode my-toggle-var)
    (message "Salto al final del buffer")) 
   ((= my-toggle-var 4)
    (insert "_")       ; inserta dos comillas dobles
        (setq my-toggle-var 0))
   ;; Modo navegación → mover cursor hacia arriba
   ((= my-toggle-var 1)
    (backward-char))
   ((= my-toggle-var 2)
        (call-interactively 'fzf-recentf)
        (setq my-toggle-var 1)(messages-mode my-toggle-var))
   ((= my-toggle-var 5)
    (insert "0"))
   ;; Normal → escribir "k"
   (t (insert "k")(company-manual-begin)) ))
(defun my-y ()
  (interactive)
  (cond
   ((= my-toggle-var 4)
    (insert "%")
    (setq my-toggle-var 0))
    
   ((= my-toggle-var 6)
    (my-treemacs-open-current-dir)
    (setq my-toggle-var 1))    
   ((= my-toggle-var 5)
    (insert "4"))
   ((= my-toggle-var 3 )
    (outline-show-all)
    (message "unfold all")
    (setq my-toggle-var 1))
   ((or(= my-toggle-var 7)(= my-toggle-var 1 ))
    (outline-show-entry)
    (message "unfold"))
    
    (t (insert "y")(company-manual-begin) )))

(defun my-l ()
  (interactive)
  (cond
   ((= my-toggle-var 1) (forward-char))
   ((= my-toggle-var 4)
    (insert "''")       ; inserta dos comillas dobles
    (backward-char)
    (setq my-toggle-var 0))
   ((= my-toggle-var 5)
    (insert "1"))
   ((= my-toggle-var 2)
    (tab-close))
   (t (insert "l")(company-manual-begin))))

(defun my-h ()				;
  (interactive)
  (cond

   ((= my-toggle-var 5)
    (insert "1"))
   ((= my-toggle-var 4)
    (insert "?")
    (setq my-toggle-var 0))
   ((= my-toggle-var 1) (backward-char))
   ((= my-toggle-var 2)   
      (deactivate-mark)
      (let ((word (thing-at-point 'symbol t)))
      (setq my-toggle-var 3)
      (if word
          (progn
            (isearch-mode t)
            (isearch-yank-string word)
            (message "Buscando palabra: %s (my-toggle-var = 3)" word))
      (message "No hay palabra bajo el cursor"))))
      
   (t (insert "h")(company-manual-begin))))

(defun my-v-function ()
  (interactive)
  (cond
   ;; Modo 3: ejecutar fzf desde ~ y volver a normal
      ((= my-toggle-var 1)
      (tab-next))
   ((= my-toggle-var 3)
    (fzf (expand-file-name "~"))   ;; aquí le decimos que empiece en ~
    (setq my-toggle-var 1)
    (messages-mode  my-toggle-var))
;; Otros modos: insertar 'v'
    
   ((= my-toggle-var 4)
    (insert "*")
    (setq my-toggle-var 0))
   (t
    (insert "v")(company-manual-begin))))

(defun my-g-function ()
  (interactive)
  (cond
  
   ((= my-toggle-var 4)
    (insert "{}")
    (backward-char)
    (setq my-toggle-var 0))
   ((= my-toggle-var 3)
    (if (eq major-mode 'python-mode)
        (progn
          (outline-hide-sublevels 1)   ;; pliega todo excepto nivel superior
          (message "Python: todo plegado con outline"))
      ;; Otros lenguajes: usar hs
      (progn
        (hs-hide-all)
        (message "Todo plegado con hs")))
    (setq my-toggle-var 1))
   ;; Modo 1 → mostrar bloque
   ((= my-toggle-var 5)
    (insert "2"))
   ((or(= my-toggle-var 1)(= my-toggle-var 7))
     (setq my-toggle-var 6)
    (messages-mode my-toggle-var))

   ;; Otros modos → insertar "g"
   (t
    (insert "g")(company-manual-begin))))

(defun quitar-dos-guiones ()
  "Quita '--' al inicio de cada línea en la región seleccionada, si existen."
  (interactive)
  (save-excursion
    (let ((inicio (region-beginning))
          (fin (region-end)))
      (goto-char inicio)
      (while (< (point) fin)
        (beginning-of-line)
        (when (looking-at "^--")
          (delete-char 2)
          (setq fin (- fin 2))) ; ajustar el fin porque quitamos texto
        (forward-line 1)))))
   

(defun nuevo-file ()
  (interactive)
  (setq my-toggle-var 0)
  (let ((map (copy-keymap minibuffer-local-map)))
    (define-key map (kbd "<tab>")
      (lambda ()
        (interactive)
        (setq my-toggle-var 4)))
    (let* ((dir (dired-current-directory))
	(filename (read-from-minibuffer "nombre del nuevo archivo: " nil map))
	(fullpath (expand-file-name filename dir)))
      (if (file-exists-p fullpath)
	  (message "ya existe el archivo: %s" filename)
	  (write-region "" nil fullpath)
	  (revert-buffer)
	  (message "archivo creado: %s" filename)
	  (find-file fullpath)
    ))))

(defun seleccionar-simbolo-actual ()
  "Selecciona el simbolo completo donde esta el cursor."
  (interactive)
  (let ((inicio (bounds-of-thing-at-point 'symbol)))
    (when inicio
      (goto-char (car inicio))
      (set-mark (cdr inicio))
      (activate-mark))))


(defun my-dired-create-directory ()
  "Crea un nuevo directorio en el directorio actual de Dired."
  (interactive)
  (let* ((dir (dired-current-directory))
         (setq my-toggle-var 1) 
         (dirname (read-string "Nombre del nuevo directorio: "))
         (fullpath (expand-file-name dirname dir)))
    (make-directory fullpath)
    (revert-buffer)
    (message "Directorio creado: %s" dirname)))

(defun my-dired-open-right ()
  "Abre el archivo de Dired en la ventana derecha."
  (interactive)
  (let* ((file (dired-get-file-for-visit))
         (win (window-in-direction 'right)))
    (if win
        (progn
          (select-window win)
          (find-file file))
      (find-file file))))

(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "x") #'my-dired-delete)
  (define-key dired-mode-map (kbd "a") #'nuevo-file)
  (define-key dired-mode-map (kbd "d") #'my-dired-create-directory)
  (define-key dired-mode-map (kbd "q") #'close-direx)
  (define-key dired-mode-map (kbd "u") #'my-dired-open-right)
  (define-key dired-mode-map (kbd "SPC") #'my-dired-up)
  (define-key dired-mode-map (kbd ";") #'my-dired-down))

;; Asignar Ctrl+1 a copiar (kill-ring-save)
(global-set-key (kbd "<f1>") 'kill-ring-save)

(defun my-dired-delete ()
  "Subir una línea en Dired."
  (interactive)
  (setq my-toggle-var 0)
  (dired-do-delete))


(defun my-dired-up ()
  "Subir una línea en Dired."
  (interactive)
  (previous-line))

(defun my-dired-down ()
  "Bajar una línea en Dired."
  (interactive)
  (next-line))


(defun close-direx ()
  "Activa el modo 6 y muestra un mensaje."
  (interactive)
  (setq my-toggle-var 1)
  (delete-window))

(defun my-a-function ()
  (interactive)
  (cond
   ((or(= my-toggle-var 3)(= my-toggle-var 6)(= my-toggle-var 7)(= my-toggle-var 1))
       
    (pro-avi)
    (setq my-toggle-var 1)
    (forward-char)
    (messages-mode my-toggle-var)
   )     
   ((= my-toggle-var 2)
    (my-avy-goto-char-input)
    (setq my-toggle-var 1)
    (messages-mode my-toggle-var)
   ) 
   ((= my-toggle-var 4)
    (insert ":")
    (setq my-toggle-var 0))
   ;; 
   (t
    (insert "a")(company-manual-begin))))
    
(defun my-d-function ()
  (interactive)
  (cond
   ;; Modo 4: insertar "=" y volver a modo 0
   ((= my-toggle-var 4)
    (insert "=")
    (setq my-toggle-var 0))

   (t
    (insert "d")(company-manual-begin)  )))	
    
(defun my-e-function ()
  (interactive)
  (cond
   ;; Modo visual: cortar selección y cambiar a navegación
   
  ((= my-toggle-var 6) 
      (call-interactively 'kmacro-end-macro)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var)
  )      
   ((= my-toggle-var 2)
    (forward-char))
   ((= my-toggle-var 4)
    (insert "$")
    (setq my-toggle-var 0))

   ;; Modo navegación: borrar toda la línea
   ((= my-toggle-var 1)
    (forward-char))
   ((= my-toggle-var 3)
    (check-git-init))
   ;; Modo normal: insertar 'e'
   (t
    (insert "e")(company-manual-begin)  )))

(defun my-backspace-function ()
	  (interactive)
  (cond
   ;; Modo visual: nueva línea con indentación
   ((or(= my-toggle-var 1)(= my-toggle-var 3))
      (setq my-toggle-var 6)
      (messages-mode my-toggle-var))
      
   ;; Redo
   ((= my-toggle-var 6)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var))
      
   ;; Undo
   ((= my-toggle-var 7)
    (setq my-toggle-var 6)(messages-mode my-toggle-var))
   ;; Borrar región
   ((= my-toggle-var 2)
    (when (use-region-p)
      (delete-region (region-beginning) (region-end))
      (deactivate-mark))
    (setq my-toggle-var 1)
    (message "Selección borrada, my-toggle-var = %d" my-toggle-var))

   ;; Salto al final del buffer
   ((= my-toggle-var 3)
    (setq my-toggle-var 1)
    (end-of-buffer)
    (message "Salto al final del buffer")) 

   ;; Ejemplo de otro modo
   ((= my-toggle-var 4)
    (setq my-toggle-var 5)
    (messages-mode my-toggle-var)
    (message "Modo mensajes activado")) 

   ;; Por defecto: backspace normal
   (t
    (backward-delete-char-untabify 1)
    (message "Backspace normal"))))
         ;; Reemplaza el comportamiento de Backspace (DEL) en todos los buffers
(global-set-key [backspace] #'my-backspace-function)
(global-set-key (kbd "DEL") #'my-backspace-function)

(defun my-r-function ()
  (interactive)
  (cond
   
  ((= my-toggle-var 6) 
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var)
      (call-interactively 'kmacro-end-and-call-macro)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var)
  )      
   ;; Modo navegación: cerrar buffer como :q! en Vim
   ((= my-toggle-var 1)
    (kill-buffer (current-buffer))
    (message "Buffer cerrado"))
   
   ;; Modo visual: insertar 'r'
   ((= my-toggle-var 2)
    (insert "r"))
   ((= my-toggle-var 4)
    (insert "()")
    (backward-char)
    (setq my-toggle-var 0))

   ;; Modo normal: insertar 'r'
   (t
    (insert "r")(company-manual-begin)  )))
(defun my-s-function ()
  (interactive)
  (cond
   ;; Modo navegación: guardar buffer como :w! en Vim
   ((= my-toggle-var 1)
    (save-buffer)
    (message "Buffer guardado"))
   ((= my-toggle-var 4)
    (insert ".")
    (setq my-toggle-var 0))
   ((= my-toggle-var 2)
      (deactivate-mark)                                ; desactiva selección
      (end-of-line)
      (setq my-toggle-var 1)
      (messages-mode my-toggle-var))
   ((= my-toggle-var 6)
    (my-dired-create-directory))
   ((= my-toggle-var 3)
    (ir-a-linea-guardada)
    (setq my-toggle-var 1))
   ;; Modo normal: insertar 's'
   (t
    (insert "s")(company-manual-begin)  )))
(defun my-m-function ()
  (interactive)
  (cond
   ;; Modo navegación: buscar palabra bajo cursor
   ((= my-toggle-var 1)
    (seleccionar-simbolo-actual) 
     (setq my-toggle-var 2))
   ((= my-toggle-var 3)
       (split-window-right)
   )
   ((= my-toggle-var 2)
     (progn                          ;; Agregamos progn para agrupar
      (call-interactively 'other-window) ;; Agregamos la comilla '
      (deactivate-mark)
      (setq my-toggle-var 1))
      (messages-mode my-toggle-var))
   ((= my-toggle-var 5)
    (insert "8"))

   ((= my-toggle-var 4)
    (insert "\\")
    (setq my-toggle-var 0))
    
   (t
    (insert "m")(company-manual-begin)  )))

(defun my-t-function ()
  (interactive)
  (cond
   ;; Si estamos en modo navegación, cambiar a modo 3
   ((= my-toggle-var 1)
    (setq my-toggle-var 3)
    (messages-mode my-toggle-var))
   ((= my-toggle-var 4)
    (insert "-")
    (setq my-toggle-var 0))
   ((= my-toggle-var 2)
    (tab-bar-close-tab)
   (setq my-toggle-var 1))
 
   ((= my-toggle-var 3)
    (call-interactively 'fzf)
    (setq my-toggle-var 1)(messages-mode my-toggle-var))
 
   ;; Si estamos en otro modo, insertar 't'
   (t
    (insert "t")(company-manual-begin)  )))
 
(defun my-n-function ()
  (interactive)
  (cond
   ((= my-toggle-var 2)
       (delete-window)
       (setq my-toggle-var 1)
   )
   ((= my-toggle-var 1)
    (tab-bar-switch-to-next-tab))

   ((= my-toggle-var 5)
    (insert "7"))
   ((= my-toggle-var 4)
    (insert "|")
    (setq my-toggle-var 0))
   (t
    (insert "n")(company-manual-begin)  )))
(defun my-u-function ()
  (interactive)
  (cond
    
   ;; Si estamos en modo visual, copiar selección y volver a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (kill-ring-save (region-beginning) (region-end)) ; copia al portapapeles
      (deactivate-mark))                                ; desactiva selección
    (setq my-toggle-var 1)
    (messages-mode my-toggle-var))
   ;; Si estamos en modo navegación, hacer scroll
   ((= my-toggle-var 1)
    (kill-new (string-trim-right (thing-at-point 'line t)))
    (message "Línea copiada al portapapeles"))
  ((= my-toggle-var 5)
    (insert "6"))
  ((= my-toggle-var 4)
    (insert ";")
    (setq my-toggle-var 0))
   (t
    (insert "u")(company-manual-begin)  )))
(defun my-i ()
  (interactive)
  (cond
  
  ((or(= my-toggle-var 6)(= my-toggle-var 7)(= my-toggle-var 1))
    (setq my-toggle-var 5)
    (mi-salto-personalizado))
  ((= my-toggle-var 6)
    (call-interactively 'dired))
  ((= my-toggle-var 4)
    (insert "+")
    (setq my-toggle-var 0))
  ((= my-toggle-var 2)
    (setq my-toggle-var 1)
    (kill-buffer (current-buffer)))
  ((= my-toggle-var 3)
    (setq my-toggle-var 1)
    (cerrar-otros-buffers)
    (message "cerrado otros buffer"))
  ((= my-toggle-var 5)
    (insert "6"))
   (t
 (insert "i")(company-manual-begin))))

(defun my-tab-function ()
  (interactive)
  (cond
   ;; Caso: my-toggle-var = 2 → indentar región
   ((= my-toggle-var 2)
    (indent-rigidly (region-beginning) (region-end) 4))

   ;; Casos: my-toggle-var = 3, 6 o 7 → resetear y mostrar mensaje
   ((member my-toggle-var '(3 6 7))
    (setq my-toggle-var 1)
    (messages-mode my-toggle-var))

   ;; Caso: my-toggle-var = 0 → cambiar a 4
   ((= my-toggle-var 0)
    (setq my-toggle-var 4)
    (messages-mode my-toggle-var))
   ((= my-toggle-var 1)
    (setq my-toggle-var 7)
    (messages-mode my-toggle-var)
   )
   ;; Caso por defecto
   (t
    (messages-mode my-toggle-var))))

        
(defun my-b-function ()
  (interactive)
  (cond
   ((or(= my-toggle-var 7)(= my-toggle-var 6)(= my-toggle-var 1))
    (setq my-toggle-var 3)
    (messages-mode my-toggle-var))
   ((= my-toggle-var 5)
    (insert "9"))
   ((= my-toggle-var 2)
    (setq my-toggle-var 1)
    (tab-bar-new-tab)
     (messages-mode my-toggle-var))
   ((= my-toggle-var 4)
    (insert "!")
    (setq my-toggle-var 0))
  (t
    (insert "b")(company-manual-begin)  )))   ;; esto inserta un TAB real
(defun my-x-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
   
   ;; Modo visual: cortar selección y cambiar a navegación
   ((= my-toggle-var 2)
    (when (use-region-p)
      (kill-region (region-beginning) (region-end)) ; corta al portapapeles
      (deactivate-mark))
    (setq my-toggle-var 1)
    (message "Texto cortado, my-toggle-var = %d (navegación)" my-toggle-var))
      ;; Modo navegación: borrar toda la línea
   ((or(= my-toggle-var 7)(= my-toggle-var 1))
    (kill-whole-line)
    (message "Línea borrada")) 
   
   ((= my-toggle-var 4)
    (insert "&")
    (setq my-toggle-var 0))
   (t
    (insert "x")(company-manual-begin)  )))   ;; esto inserta un TAB real
(defun my-z-function ()
  (interactive)
  (cond
   ((= my-toggle-var 2)
       (revert-buffer)
   )
   (( = my-toggle-var 1)
    (call-interactively 'execute-extended-command)
   )
   ;; En cualquier otro modo → inserta un tabulador
   ((= my-toggle-var 4)
    (insert "<>")
    (backward-char)
    (setq my-toggle-var 0))
   (t
    (insert "z")(company-manual-begin)  )))   ;; esto inserta un TAB real
         
(defun my-f-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador

   ((or(= my-toggle-var 6)(= my-toggle-var 3)(= my-toggle-var 7)(= my-toggle-var 1))
    (guardar-linea-actual)
    (setq my-toggle-var 0)
    (mi-busqueda-personalizada))   
   ((= my-toggle-var 4)
    (insert "/")
    (setq my-toggle-var 0))
   (t
    (insert "f")(company-manual-begin)  )))   ;; esto inserta un TAB real

(defun my-enter-funcion ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
  ((= my-toggle-var 1)
    (setq my-toggle-var 5)
    (mi-salto-personalizado))
   ((= my-toggle-var 4)
    (let ((indent (current-indentation)))
      (newline)
      (newline)
      (indent-to (+ indent))
      (forward-line -1)
      (setq my-toggle-var 0)
      (indent-to (+ indent 4))
      (message "Saltos agregados, cursor arriba y movido 4 espacios")))
   ((= my-toggle-var 6)
      (guardar-linea-actual))
  (t
      (company-manual-begin))))

      

(defun my-c-function ()
  (interactive)
  (cond
   ;; En cualquier otro modo → inserta un tabulador
   
  ((= my-toggle-var 1)
    (setq my-toggle-var 6))
   
   ((= my-toggle-var 4)
    (insert "\"\"")
    (backward-char)
    (setq my-toggle-var 0))
   (t
   (insert "c") (company-manual-begin))))   ;; esto inserta un TAB real

(add-hook 'c++-mode-hook
          (lambda ()
            (local-set-key (kbd ";") #'my-toggle)))
;; Atajos de teclado
(global-set-key (kbd "TAB") #'my-tab-function)
(global-set-key (kbd "m") #'my-m-function)
(global-set-key (kbd "c") #'my-c-function)
(global-set-key (kbd "z") #'my-z-function)
(global-set-key (kbd "x") #'my-x-function)
(global-set-key (kbd "b") #'my-b-function)
(global-set-key (kbd "u") #'my-u-function)
(global-set-key (kbd "t") #'my-t-function)
(global-set-key (kbd "s") #'my-s-function)
(global-set-key (kbd "r") #'my-r-function)
(global-set-key (kbd "e") #'my-e-function)
(global-set-key (kbd "a") #'my-a-function)
(global-set-key (kbd "d") #'my-d-function)
(global-set-key (kbd "f") #'my-f-function)
(global-set-key (kbd "n") #'my-n-function)
(global-set-key (kbd ";") #'my-toggle)
(global-set-key (kbd "q") #'my-q-function)
(global-set-key (kbd "w") #'my-w-function)
(global-set-key (kbd "j") #'my-j)
(global-set-key (kbd "i") #'my-i)
(global-set-key (kbd "y") #'my-y)
(global-set-key (kbd "p") #'my-p)
(global-set-key (kbd "o") #'my-o)
(global-set-key (kbd "k") #'my-k)
(global-set-key (kbd "l") #'my-l)
(global-set-key (kbd "h") #'my-h)
(global-set-key (kbd "SPC") #'my-space-function)
(global-set-key (kbd "g") #'my-g-function)
(global-set-key (kbd "RET") #'my-enter-funcion)
(global-set-key (kbd "v") #'my-v-function)

(add-hook 'isearch-mode-hook
          (lambda ()
            (define-key isearch-mode-map (kbd "t") (lambda () (interactive) (t-buscar)))
            (define-key isearch-mode-map (kbd "w") (lambda () (interactive) (w-buscar)))
            (define-key isearch-mode-map (kbd "v") (lambda () (interactive) (v-buscar)))
            (define-key isearch-mode-map (kbd "u") (lambda () (interactive) (u-buscar)))
            (define-key isearch-mode-map (kbd "r") (lambda () (interactive) (r-buscar)))
            (define-key isearch-mode-map (kbd "a") (lambda () (interactive) (a-buscar)))
            (define-key isearch-mode-map (kbd "s") (lambda () (interactive) (s-buscar)))
            (define-key isearch-mode-map (kbd "f") (lambda () (interactive) (f-buscar)))
            (define-key isearch-mode-map (kbd "d") (lambda () (interactive) (d-buscar)))
            (define-key isearch-mode-map (kbd "z") (lambda () (interactive) (z-buscar)))
            (define-key isearch-mode-map (kbd "x") (lambda () (interactive) (x-buscar)))
            (define-key isearch-mode-map (kbd "c") (lambda () (interactive) (c-buscar)))
            (define-key isearch-mode-map (kbd "n") (lambda () (interactive) (n-buscar)))
            (define-key isearch-mode-map (kbd "m") (lambda () (interactive) (m-buscar)))
            (define-key isearch-mode-map (kbd "b") (lambda () (interactive) (b-buscar)))
            (define-key isearch-mode-map (kbd "o") (lambda () (interactive) (o-buscar)))
            (define-key isearch-mode-map (kbd "l") (lambda () (interactive) (l-buscar)))
            (define-key isearch-mode-map (kbd "g") (lambda () (interactive) (g-buscar)))
            (define-key isearch-mode-map (kbd "q") (lambda () (interactive) (q-buscar)))
            (define-key isearch-mode-map (kbd "j") (lambda () (interactive) (j-buscar)))
            (define-key isearch-mode-map (kbd "h") (lambda () (interactive) (h-buscar)))
            (define-key isearch-mode-map (kbd "y") (lambda () (interactive) (y-buscar)))
            (define-key isearch-mode-map (kbd "h") (lambda () (interactive) (h-buscar)))
            (define-key isearch-mode-map (kbd "k") (lambda () (interactive) (k-buscar)))
            (define-key isearch-mode-map (kbd "p") (lambda () (interactive) (p-buscar)))))


(defun k-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "_")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "k"))
    )
)
(defun h-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "?")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "h"))
    )
)	    	    
(defun y-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "%")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "y"))
    )
)	    	    
	    	    
(defun q-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "#")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "q"))
    )
)	    	    
	    
(defun j-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "``")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "j"))
    )
)	    	    
	    
(defun g-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "{}")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "g"))
    )
)	    	    
	    
(defun l-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "''")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "l"))
    )
)	    	    

(defun o-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "@")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "o"))
    )
)	    	    

(defun b-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "!")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "b"))
    )
)	    	    

(defun m-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "|")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "m"))
    )
)	    	    
(defun n-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "\\")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "n"))
    )
)
	    
(defun c-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "\"\"")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "c"))
    )
)

(defun x-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "&")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "x"))
    )
)

(defun z-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "<>")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "z"))
    )
)
(defun f-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "/")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "f"))
    )
)
(defun d-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "=")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "d"))
    )
)

(defun s-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string ".")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "s"))
    )
)	    	  
(defun a-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string ":")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "a"))
    )
)	    	    

(defun r-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "()")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "r"))
    )
)	    
(defun w-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string ",")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "w"))
    )
)	    
(defun e-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "$")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "e"))
    )
)	    
(defun p-buscar ()
  "Activa el modo 6 y muestra un mensaje."
  (interactive)
  (cond
   ((= my-toggle-var 4)
    (isearch-yank-string "[]")
    (setq my-toggle-var 0))
   ((= my-toggle-var 0)
   (isearch-yank-string "p")))
   )
(defun u-buscar ()
  (interactive)
  (cond
   ((= my-toggle-var 4)
    (isearch-yank-string ";")
    (setq my-toggle-var 0))
   ((= my-toggle-var 0)
   (isearch-yank-string "u")))
   )
(defun t-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "-")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "t"))
    )
)
(defun v-buscar ()
    (interactive)
        (cond
        ((= my-toggle-var 4)
        (isearch-yank-string "*")
        (setq my-toggle-var 0))
        ((= my-toggle-var 0)
        (isearch-yank-string "v"))
    )
)					
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(default ((t (:family "JetBrainsMono Nerd Font" :foundry "JB" :slant normal :weight medium :height 188 :width normal))))
 '(rainbow-delimiters-depth-1-face ((t (:foreground "#6AE4B9"))))
 '(rainbow-delimiters-depth-2-face ((t (:foreground "#B6A0FF"))))
 '(rainbow-delimiters-depth-3-face ((t (:foreground "#6AE4B9"))))
 '(rainbow-delimiters-depth-4-face ((t (:foreground "#D0BC00"))))
 '(rainbow-delimiters-depth-5-face ((t (:foreground "#FEACD0"))))
 '(rainbow-delimiters-depth-6-face ((t (:foreground "#D0BC00"))))
 '(rainbow-delimiters-depth-7-face ((t (:foreground "#C6D0E9")))))
