(setq user-full-name "Abdellah Azarfane"
      user-mail-address "abdellahazarfane@proton.me")

(setq display-line-numbers-type t     ; Change to 'relative if you prefer relative numbers
      confirm-kill-emacs nil          ; Don't prompt on exit
      initial-buffer-choice 'eshell   ; Start in eshell
      scroll-margin 2
      auto-save-default t)

;; Use bash for internal Emacs subprocesses (faster & POSIX-safe)
(setq shell-file-name (executable-find "bash"))

;; Interactive terminal shell (change to fish if you prefer fish inside vterm)
(setq-default vterm-shell "/run/current-system/sw/bin/zsh"
              explicit-shell-file-name "/run/current-system/sw/bin/zsh")

;; Load local Ember theme
(add-to-list 'custom-theme-load-path (concat doom-user-dir "themes/ember/"))
(setq doom-theme 'ember)

;; Frame transparency (0-100)
(add-to-list 'default-frame-alist '(alpha-background . 94))
(set-frame-parameter nil 'alpha-background 94)

;; Typography

;; Coding (monospace) & Reading (variable-pitch)
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 12.0 :weight 'regular)
      doom-variable-pitch-font (font-spec :family "Merriweather" :size 13.0))

;; Use Merriweather for prose and JetBrainsMono for code blocks in Org-mode
(add-hook 'org-mode-hook #'mixed-pitch-mode)

;; Explicit Arabic & Math fallbacks for Emacs
(add-hook! 'after-setting-font-hook
  (set-fontset-font t 'arabic (font-spec :family "IBM Plex Sans Arabic" :size 14.0))
  (set-fontset-font t 'mathematical (font-spec :family "JuliaMono")))

;; PGTK + daemon font reload nudge
(add-hook 'server-after-make-frame-hook #'doom/reload-font)

(map! :leader
      :desc "Comment line" "-" #'comment-line)

(map! :leader
      (:prefix ("t" . "toggle")
       :desc "Toggle eshell split"            "e" #'+eshell/toggle
       :desc "Toggle line highlight in frame" "h" #'hl-line-mode
       :desc "Toggle line highlight globally" "H" #'global-hl-line-mode
       :desc "Toggle line numbers"            "l" #'doom/toggle-line-numbers
       :desc "Toggle markdown-view-mode"      "m" #'ix/toggle-markdown-view-mode
       :desc "Toggle truncate lines"          "t" #'toggle-truncate-lines
       :desc "Toggle treemacs"                "T" #'+treemacs/toggle
       :desc "Toggle vterm split"             "v" #'+vterm/toggle))

(map! :leader
      (:prefix ("o" . "open here")
       :desc "Open eshell here"    "e" #'+eshell/here
       :desc "Open vterm here"     "v" #'+vterm/here
       :desc "Open agenda"         "a" #'org-agenda
       :desc "Quick capture"       "c" #'org-capture
       :desc "Start Pomodoro"      "p" #'org-pomodoro
       :desc "Ollama chat"         "g" #'gptel
       :desc "Ollama rewrite"      "r" #'gptel-rewrite
       :desc "MySQL prompt"        "s" #'sql-mysql))

(setq read-process-output-max (* 3 1024 1024)   ; 3 MB chunks from LSP servers
      gcmh-high-cons-threshold (* 64 1024 1024)) ; Raise GC ceiling for LSP sessions

(after! lsp-mode
  (setq lsp-clients-clangd-executable "clangd"
        lsp-clients-clangd-args
        '("-j=4"
          "--background-index"
          "--clang-tidy"
          "--completion-style=detailed"
          "--header-insertion=iwyu"
          "--pch-storage=memory")

        lsp-idle-delay 0.2
        lsp-log-io nil
        lsp-headerline-breadcrumb-enable t))

(after! lsp-mode
  (setq lsp-rust-analyzer-cargo-watch-enable t
        lsp-rust-analyzer-cargo-load-out-dirs-from-check t
        lsp-rust-analyzer-proc-macro-enable t
        lsp-rust-analyzer-display-parameter-hints t
        lsp-rust-analyzer-display-chaining-hints t))

(after! rustic
  (setq rustic-lsp-client 'lsp-mode
        rustic-analyzer-command '("rust-analyzer")))

(after! lsp-nix-nil
  (setq lsp-nix-nil-server-path "nil"
        lsp-nix-nil-formatter '("nixfmt")))

(setq js-indent-level 2
      css-indent-offset 2
      web-mode-markup-indent-offset 2
      web-mode-css-indent-offset 2
      web-mode-code-indent-offset 2)

(after! lsp-mode
  (setq lsp-javascript-display-inlay-hints nil))

(after! python
  (setq python-indent-offset 4
        python-shell-interpreter "python3"))

(after! sql
  ;; Default dialect for .sql files (change to 'postgres or 'sqlite anytime via `sql-set-product')
  (sql-set-product 'mysql)

  ;; Force clean ASCII tables & prompt behavior inside Emacs *SQL* buffer
  (setq sql-mysql-options '("-C" "-t" "-f" "-n"))

  ;; Pre-configured local connections (use `M-x sql-connect' to pick one)
  (setq sql-connection-alist
        '((local-mysql
           (sql-product 'mysql)
           (sql-server "127.0.0.1")
           (sql-user "root")
           (sql-database "school_db")
           (sql-port 3306))))

  ;; Keep wide query tables on single horizontal lines instead of wrapping
  (add-hook 'sql-interactive-mode-hook
            (lambda ()
              (toggle-truncate-lines 1))))

;; Smart SQL indentation
(use-package! sql-indent
  :hook (sql-mode . sqlind-minor-mode))

(after! org
  (org-babel-do-load-languages
   'org-babel-load-languages
   (append org-babel-load-languages
           '((python   . t)
             (C        . t)
             (shell    . t)
             (sql      . t)
             (js       . t)
             (java     . t)
             (rust     . t)
             (lua      . t)
             (plantuml . t)
             (latex    . t))))
  ;; Don't ask for confirmation every time you press C-c C-c on a code block
  (setq org-confirm-babel-evaluate nil))

(setq org-directory "~/documents/org/"
      org-agenda-files (list org-directory)
      org-modern-table-vertical 1
      org-modern-table t
      org-return-follows-link t)

(add-hook 'org-mode-hook #'org-modern-mode)
(add-hook 'org-mode-hook #'hl-todo-mode)

(custom-theme-set-faces!
  'ember
  '(org-level-8 :inherit outline-3 :height 1.0)
  '(org-level-7 :inherit outline-3 :height 1.0)
  '(org-level-6 :inherit outline-3 :height 1.1)
  '(org-level-5 :inherit outline-3 :height 1.2)
  '(org-level-4 :inherit outline-3 :height 1.3)
  '(org-level-3 :inherit outline-3 :height 1.4)
  '(org-level-2 :inherit outline-2 :height 1.5)
  '(org-level-1 :inherit outline-1 :height 1.6)
  '(org-document-title :height 1.8 :bold t :underline nil))

(after! org
  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "IN_PROGRESS(i)" "|" "DONE(d)" "CANCELLED(c)")))

  (setq org-todo-keyword-faces
        '(("TODO"        . (:foreground "#fb4934" :weight bold))
          ("NEXT"        . (:foreground "#fabd2f" :weight bold))
          ("IN_PROGRESS" . (:foreground "#83a598" :weight bold))
          ("DONE"        . (:foreground "#b8bb26" :weight bold))
          ("CANCELLED"   . (:foreground "#928374" :weight bold))))

  (setq org-capture-templates
        '(("t" "Task" entry (file+headline "inbox.org" "Inbox")
           "* TODO %?\n%i\n%a" :prepend t)
          ("n" "Quick note" entry (file+headline "inbox.org" "Notes")
           "* %?\n%U\n%i" :prepend t)
          ("j" "Journal" entry (file+olp+datetree "journal.org")
           "* %U %?\n%i"))))

(after! org-roam
  (setq org-roam-directory (concat org-directory "roam/")
        org-roam-dailies-directory "journal/"
        org-roam-completion-everywhere t
        org-roam-capture-templates
        '(("d" "default" plain "%?"
           :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+filetags: :\n")
           :unnarrowed t))
        org-roam-dailies-capture-templates
        '(("d" "default" entry "* %?"
           :target (file+head "%<%Y-%m-%d>.org"
                              "#+title: %<%Y-%m-%d>\n")))))

(after! citar
  (setq citar-bibliography '("~/documents/org/references.bib")
        citar-library-paths '("~/documents/academic/docs/")
        citar-notes-paths '("~/documents/org/roam/")))

(use-package! citar-org-roam
  :after citar
  :config
  (citar-org-roam-mode 1))

(after! org-pomodoro
  (setq org-pomodoro-length 120
        org-pomodoro-short-break-length 10
        org-pomodoro-long-break-length 30))

(use-package! org-super-agenda
  :after org-agenda
  :init
  (setq org-super-agenda-groups
        '((:name "In progress" :todo "IN_PROGRESS")
          (:name "Next up"     :todo "NEXT")
          (:name "Overdue"     :deadline past)
          (:name "Due soon"    :deadline future)
          (:name "Tasks"       :todo "TODO")))
  :config
  (org-super-agenda-mode))

(after! plantuml-mode
  (setq plantuml-default-exec-mode 'executable
        plantuml-executable-path "plantuml"
        org-plantuml-exec-mode 'plantuml))

(after! ispell
  (setq ispell-program-name "hunspell"
        ispell-dictionary "fr-toutesvariantes,en_US"
        ispell-local-dictionary-alist
        '(("fr-toutesvariantes,en_US"
           "[[:alpha:]]"
           "[^[:alpha:]]"
           "[']"
           nil
           ("-d" "fr-toutesvariantes,en_US")
           nil
           utf-8))))

(custom-set-faces!
  '(markdown-header-face   :inherit font-lock-function-name-face :weight bold :family "variable-pitch")
  '(markdown-header-face-1 :inherit markdown-header-face :height 1.6)
  '(markdown-header-face-2 :inherit markdown-header-face :height 1.5)
  '(markdown-header-face-3 :inherit markdown-header-face :height 1.4)
  '(markdown-header-face-4 :inherit markdown-header-face :height 1.3)
  '(markdown-header-face-5 :inherit markdown-header-face :height 1.2)
  '(markdown-header-face-6 :inherit markdown-header-face :height 1.1))

(defun ix/toggle-markdown-view-mode ()
  "Toggle between `markdown-mode' and `markdown-view-mode'."
  (interactive)
  (if (eq major-mode 'markdown-view-mode)
      (markdown-mode)
    (markdown-view-mode)))

(after! gptel
  (setq gptel-default-mode 'org-mode
        gptel-model 'qwen2.5-coder:7b
        gptel-backend
        (gptel-make-ollama "Ollama"
          :host "localhost:11434"
          :stream t
          :models '(qwen2.5-coder:7b
                    qwen2.5-coder:14b
                    llama3.2:latest
                    deepseek-coder-v2:latest))))

(after! dired
  ;; Group directories first and use human-readable sizes
  (setq dired-listing-switches "-agho --group-directories-first"
        ;; Prevent Dired from spawning a new buffer for every visited directory
        dired-kill-when-opening-new-dired-buffer t))
