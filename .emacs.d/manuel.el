
(require 'json)

(defun leer-json (ruta)
    (with-temp-buffer 
	(insert-file-contents ruta)
	(json-parse-buffer :object-type 'alist)
    )
)
(defun get-set-branch ()
    (interactive)
    (let ((nombre (read-string "name branch : ")))
        (ejecutar-comando-buffer-dir (format "git checkout -b %s" nombre))
	(setq name_rama nombre)
	(git-add)
))

(defun git-add ()
  "Lee data_git.json y muestra si existe la clave files_path."
  (interactive)
  (cond
   ((y-or-n-p "asems add")
    (let* ((json-object-type 'alist) ;; importante para que sea un alist
           (json (json-read-file (concat default-directory "data_git.json")))
           (files (alist-get 'files_path json)))
      (if files
          (ejecutar-comando-buffer-dir
           (concat "git add " (mapconcat #'identity files " ")))
        (message "no existe valor %s" (concat default-directory "data_git.json"))))
    (git-commit)) ;; <- ahora está dentro de la misma rama
   (t
    (message "no add ,bye"))))


(defvar name_rama "manuel")        

(defun git-commit ()
  (interactive)
  (cond
   ((y-or-n-p (format "¿Hacemos commit con mensaje '%s'? " name_rama))
    (ejecutar-comando-buffer-dir (format "git commit -m \"%s\"" name_rama))
    (git-publicar-repo))
   (t
    (message "no commit, bye"))))

(defun git-publicar-repo ()
    (interactive)
    (cond
	((y-or-n-p "publicamos en git Hub")
	    (ejecutar-comando-buffer-dir (format "git push -u origin %s" name_rama))
            (delete-directory (concat default-directory ".git") t)
	    (message "publicado bye")
	    
	)
	(t (message "no push , bye"))
    )
    
)
(defun git-push()
  (interactive)    
     (let* ((json (leer-json (concat default-directory "data_git.json")))
	 (valor (alist-get 'url_push json)))
	 (if valor 
		  (cond
		     ((y-or-n-p "asemos push")
		      (ejecutar-comando-buffer-dir (format "git remote add origin %s" valor))
		      (get-set-branch))
		     (t   (message "no ardemos push")))	
        
	)))	
(defun git-init()
  (interactive)
  (let ((map (copy-keymap minibuffer-local-map)))
      (ejecutar-comando-buffer-dir "git init")
      (git-push)
   )
)
(defun git-master-push()
   (let ((archivo (expand-file-name "data_git.json"  default-directory)))
      (if (file-exists-p archivo)
          (git-init)
          (message "no file data_git.json")) ;
   )
)

(defun ejecutar-comando-buffer-dir (cmd)
  "Ejecuta CMD en la carpeta del buffer actual."
  (let ((default-directory
         (if buffer-file-name
             (file-name-directory buffer-file-name)
           default-directory)))
    (shell-command cmd)))		
