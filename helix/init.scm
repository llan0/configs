; init.scm - run after helix.scm
(require (only-in "helix/keymaps.scm" keymap))
(require (only-in "helix/ext.scm" evalp eval-buffer))
(require "helix/configuration.scm")

;; Steel language server for editing these .scm files
(define-lsp "steel-language-server" (command "steel-language-server") (args '()))
(define-language "scheme" (language-servers '("steel-language-server")))

;; vim.hx - Vim keybindings (replaces evil-helix's evil mode)
(require "vim-hx/init.scm")
(set-vim-keybindings!)

;; forest.hx - file tree explorer
(require "forest/forest.scm")
(forest-configure! 'left #:ignore (list ".git" "target" "__pycache__" "node_modules"))
(forest-set-style! 'snacks)
(forest-snack-circular-keybinds #t)
;; colors from the fleet_dark palette
(forest-set-sidebar-bg! #:focused "#1F1F1F" #:unfocused "#181818")
(forest-set-search-color! #:focused "#6daaf7" #:unfocused "#484848")

(keymap (global)
        (normal (space (e ":forest-open"))))

;; scooter.hx - search & replace (:scooter / :scooter-new)
(require "scooter/scooter.scm")
