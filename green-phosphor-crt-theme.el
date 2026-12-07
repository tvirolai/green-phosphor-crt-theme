;;; green-phosphor-crt-theme.el --- Green phosphor CRT color theme -*- lexical-binding: t; -*-

;; Version: 0.1.0
;; Package-Requires: ((emacs "28.1") (modus-themes "5.2.0"))
;; URL: https://github.com/tvirolai/green-phosphor-crt-theme

;;; Commentary:

;; A Modus derivative based on Green Phosphor CRT:
;; https://terminalthemes.com/themes/green-phosphor-crt#colors
;; The terminal palette is also published in iTerm2-Color-Schemes:
;; https://github.com/mbadolato/iTerm2-Color-Schemes/blob/master/ghostty/Green%20Phosphor%20CRT

;;; Code:

;; Emacs may ship Modus in its theme directory, outside the load path.
(eval-and-compile
  (unless (and (or (require 'modus-themes nil t)
                   (and (fboundp 'require-theme)
                        (require-theme 'modus-themes t)))
               (fboundp 'modus-themes-theme))
    (error "Green Phosphor CRT requires Modus Themes 5.2 or newer")))

(defconst green-phosphor-crt-palette
  '((bg-main "#0b0f0b")
    (fg-main "#33ff33")
    (bg-dim "#111c11")
    (bg-inactive "#142514")
    (bg-active "#002200")
    (border "#0a5a0a")
    (fg-dim red)
    (fg-alt "#b6ffb6")
    (phosphor-white "#e6ffe6")

    ;; Modus hue names also identify the terminal's ANSI slots.
    (red "#00aa00")
    (red-warmer yellow)
    (red-cooler red-intense)
    (red-faint "#7dc67d")
    (red-intense "#19cc19")
    (green fg-main)
    (green-warmer green-intense)
    (green-cooler blue-intense)
    (green-faint "#89ce9a")
    (green-intense "#66ff66")
    (yellow green-intense)
    (yellow-warmer yellow-intense)
    (yellow-cooler fg-alt)
    (yellow-faint "#a2d9a2")
    (yellow-intense "#99ff99")
    (blue "#00cc44")
    (blue-warmer blue-intense)
    (blue-cooler magenta)
    (blue-faint "#76c69b")
    (blue-intense "#33ff77")
    (magenta "#00ff88")
    (magenta-warmer green-faint)
    (magenta-cooler magenta-intense)
    (magenta-faint "#9bd5b6")
    (magenta-intense cyan)
    (cyan "#66ffaa")
    (cyan-warmer fg-alt)
    (cyan-cooler cyan-intense)
    (cyan-faint "#a8ddc0")
    (cyan-intense "#99ffcc")

    (rust red-faint)
    (gold yellow-faint)
    (olive green-faint)
    (slate blue-faint)
    (indigo magenta-faint)
    (maroon red-intense)
    (pink cyan-faint)

    (bg-red-intense "#385238")
    (bg-red-subtle "#273927")
    (bg-red-nuanced "#1a281a")
    (bg-green-intense "#0a511e")
    (bg-green-subtle "#0b3920")
    (bg-green-nuanced "#10291a")
    (bg-yellow-intense "#2b5320")
    (bg-yellow-subtle "#233b1b")
    (bg-yellow-nuanced "#192c14")
    (bg-blue-intense "#075039")
    (bg-blue-subtle "#10392b")
    (bg-blue-nuanced "#10291f")
    (bg-magenta-intense "#17513f")
    (bg-magenta-subtle "#193b30")
    (bg-magenta-nuanced "#142922")
    (bg-cyan-intense "#26543d")
    (bg-cyan-subtle "#1b3c2c")
    (bg-cyan-nuanced "#142c20")

    (bg-clay bg-red-subtle)
    (fg-clay red-faint)
    (bg-ochre bg-yellow-subtle)
    (fg-ochre yellow-intense)
    (bg-lavender bg-magenta-subtle)
    (fg-lavender magenta-faint)
    (bg-sage bg-green-subtle)
    (fg-sage green-faint)

    (bg-graph-red-0 red-faint)
    (bg-graph-red-1 red)
    (bg-graph-green-0 green)
    (bg-graph-green-1 bg-green-intense)
    (bg-graph-yellow-0 yellow-intense)
    (bg-graph-yellow-1 yellow)
    (bg-graph-blue-0 blue-intense)
    (bg-graph-blue-1 blue)
    (bg-graph-magenta-0 magenta)
    (bg-graph-magenta-1 bg-magenta-intense)
    (bg-graph-cyan-0 cyan-intense)
    (bg-graph-cyan-1 cyan)

    (bg-completion bg-blue-subtle)
    (bg-hover bg-cyan-intense)
    (bg-hover-secondary bg-green-subtle)
    (bg-hl-line bg-dim)
    (bg-region "#0a3a0a")
    ;; The terminal's gray selection foreground has low contrast.
    (fg-region fg-main)
    (bg-mode-line-active bg-active)
    (fg-mode-line-active fg-main)
    (border-mode-line-active border)
    (bg-mode-line-inactive bg-inactive)
    (fg-mode-line-inactive fg-dim)
    (border-mode-line-inactive bg-inactive)
    (modeline-err red-faint)
    (modeline-warning yellow-intense)
    (modeline-info cyan)
    (bg-tab-bar bg-dim)
    (bg-tab-current bg-main)
    (bg-tab-other bg-inactive)
    (bg-paren-match bg-blue-intense)
    (bg-paren-expression bg-blue-nuanced)
    (bg-search-current yellow-intense)
    (fg-search-current bg-main)

    (bg-added bg-green-subtle)
    (bg-added-faint bg-green-nuanced)
    (bg-added-refine bg-green-intense)
    (bg-added-fringe blue)
    (fg-added cyan)
    (fg-added-intense cyan-intense)
    (bg-changed bg-yellow-subtle)
    (bg-changed-faint bg-yellow-nuanced)
    (bg-changed-refine bg-yellow-intense)
    (bg-changed-fringe yellow)
    (fg-changed yellow-intense)
    (fg-changed-intense phosphor-white)
    (bg-removed bg-red-subtle)
    (bg-removed-faint bg-red-nuanced)
    (bg-removed-refine bg-red-intense)
    (bg-removed-fringe red)
    (fg-removed red-faint)
    (fg-removed-intense fg-alt)
    (bg-diff-context bg-dim)

    (keyword yellow-intense)
    (string cyan-intense)
    (type cyan)
    (variable fg-main)

    ;; Preserve all 16 ANSI foreground and background colors.
    (bg-term-black bg-active)
    (fg-term-black bg-active)
    (bg-term-black-bright border)
    (fg-term-black-bright border)
    (bg-term-red-bright red-intense)
    (fg-term-red-bright red-intense)
    (bg-term-green-bright green-intense)
    (fg-term-green-bright green-intense)
    (bg-term-yellow-bright yellow-intense)
    (fg-term-yellow-bright yellow-intense)
    (bg-term-blue-bright blue-intense)
    (fg-term-blue-bright blue-intense)
    (bg-term-magenta-bright magenta-intense)
    (fg-term-magenta-bright magenta-intense)
    (bg-term-cyan-bright cyan-intense)
    (fg-term-cyan-bright cyan-intense)
    (bg-term-white fg-alt)
    (fg-term-white fg-alt)
    (bg-term-white-bright phosphor-white)
    (fg-term-white-bright phosphor-white))
  "Palette for the Green Phosphor CRT theme.")

(defcustom green-phosphor-crt-palette-overrides nil
  "Palette overrides for Green Phosphor CRT.
Set these before loading the theme, or reload it after changing them."
  :type '(repeat (list symbol (choice symbol string)))
  :group 'modus-themes)

(defconst green-phosphor-crt-custom-variables
  '(`(ansi-color-names-vector
      [,fg-term-black ,fg-term-red ,fg-term-green ,fg-term-yellow
       ,fg-term-blue ,fg-term-magenta ,fg-term-cyan ,fg-term-white]))
  "Theme variables that use the Green Phosphor CRT terminal palette.")

(modus-themes-theme
 'green-phosphor-crt
 'green-phosphor-crt
 "Bright green phosphor on a near-black background."
 'dark
 'modus-themes-vivendi-palette
 'green-phosphor-crt-palette
 'green-phosphor-crt-palette-overrides
 nil
 'green-phosphor-crt-custom-variables)

;;;###autoload
(when load-file-name
  (add-to-list 'custom-theme-load-path (file-name-directory load-file-name)))

(provide 'green-phosphor-crt-theme)
;;; green-phosphor-crt-theme.el ends here
