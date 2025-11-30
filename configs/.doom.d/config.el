;; -*- lexical-binding: t; -*-

;; Who am I
(setq user-full-name  "Levi Hackett"
      user-mail-address "levihackett@gmail.com")

;; -------------------------------------------------
;; Fonts – use system default for proportional
;; -------------------------------------------------
(setq doom-font (font-spec :family "JetBrainsMono NF" :size 10 :weight 'semi-bold)
      doom-variable-pitch-font (font-spec :family "sans-serif" :size 13))

;; -------------------------------------------------
;; Look & feel
;; -------------------------------------------------
(setq doom-theme 'doom-dracula
      display-line-numbers-type t
      delete-by-moving-to-trash t
      auto-save-default t)

;; Custom greeting on the dashboard
(add-hook! '+doom-dashboard-functions :append
  (insert "\n" (+doom-dashboard--center +doom-dashboard--width "Welcome Home, Mumeez. 🦂")))

;; -------------------------------------------------
;; LSP – useful features ON, heavy stuff OFF
;; -------------------------------------------------
(after! lsp-mode
  (setq lsp-idle-delay 0.3
        lsp-log-io nil
        lsp-completion-provider :capf
        lsp-enable-file-watchers nil
        lsp-enable-folding nil
        lsp-enable-text-document-color nil
        lsp-enable-on-type-formatting nil
        ;; keep the helpful bits
        lsp-enable-snippet t
        lsp-enable-symbol-highlighting t
        lsp-enable-links t
        ;; Go tweaks
        lsp-go-hover-kind "Synopsis"
        lsp-go-analyses '((fieldalignment . t)
                          (nilness . t)
                          (unusedwrite . t)
                          (unusedparams . t))
        lsp-gopls-completeUnimported t
        lsp-gopls-staticcheck t
        lsp-gopls-analyses '((unusedparams . t)
                             (unusedwrite . t))))

(after! lsp-ui
  (setq lsp-ui-doc-enable t
        lsp-ui-doc-position 'bottom   ; less intrusive
        lsp-ui-doc-delay 0.2
        lsp-ui-sideline-enable nil
        lsp-ui-peek-enable t))

;; -------------------------------------------------
;; Mail
;; -------------------------------------------------
(after! mu4e
  (setq mu4e-mu-binary "/usr/bin/mu"
        mu4e-update-interval (* 10 60))
  (load (expand-file-name "private/mu4e-config.el" doom-private-dir)))

;; -------------------------------------------------
;; Browser
;; -------------------------------------------------
(after! browse-url
  (setq browse-url-browser-function
        (lambda (url &optional _)
          (start-process "zen-browser-process" nil "zen-browser" url))))

;; -------------------------------------------------
;; Global goodies
;; -------------------------------------------------
;; Save cursor position in files
(save-place-mode 1)

;; Which-key – discover bindings quickly
(use-package! which-key
  :init (which-key-mode)
  :config (setq which-key-idle-delay 0.2))

;; ESC to dismiss almost anything in evil
(map! :map evil-normal-state-map [escape] #'keyboard-quit)

;; Blinking cursor
(blink-cursor-mode 1)

;; -------------------------------------------------
;; Org-mode – productivity powerhouse
;; -------------------------------------------------
(after! org
  (setq org-directory "~/org/"
        org-agenda-files '("~/org/agenda.org")
        org-default-notes-file "~/org/notes.org"
        org-log-done 'time
        org-todo-keywords
        '((sequence "TODO(t)" "IN-PROGRESS(i)" "WAITING(w)" "|" "DONE(d)" "CANCELLED(c)"))
        org-todo-keyword-faces
        '(("TODO" :foreground "#ff6c6b" :weight bold)
          ("IN-PROGRESS" :foreground "#98be65" :weight bold)
          ("WAITING" :foreground "#ECBE7B" :weight bold)
          ("DONE" :foreground "#51afef" :weight bold)
          ("CANCELLED" :foreground "#ff6c6b" :weight bold))
        org-hide-emphasis-markers t
        org-fontify-whole-heading-line t
        org-fontify-done-headline t
        org-fontify-quote-and-verse-blocks t))

;; Org-roam setup
(after! org-roam
  (setq org-roam-directory "~/org/roam"
        org-roam-dailies-directory "daily/"
        org-roam-completion-everywhere t))

;; Better org-capture templates
(setq org-capture-templates
      '(("t" "Todo" entry (file+headline "~/org/agenda.org" "Tasks")
         "* TODO %?\n  %i\n  %a")
        ("n" "Note" entry (file+headline "~/org/notes.org" "Notes")
         "* %?\n  %i\n  %a")
        ("j" "Journal" entry (file+datetree "~/org/journal.org")
         "* %?\n  %i\n  %a")))

;; -------------------------------------------------
;; Quality of life improvements
;; -------------------------------------------------
;; Better scrolling
(setq scroll-conservatively 101
      scroll-margin 0
      hscroll-margin 2
      hscroll-step 1)

;; Auto-revert buffers when files change
(global-auto-revert-mode 1)

;; Better backup handling
(setq backup-directory-alist `(("." . ,(expand-file-name "backups" user-emacs-directory)))
      backup-by-copying t
      delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      version-control t)

;; Disable minimap for performance
(after! minimap
  (minimap-mode -1))