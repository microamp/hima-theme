;;; hima-dark-theme.el --- A minimal dark theme with pretty colors -*- lexical-binding: t -*-

;; URL: https://github.com/meain/hima-theme
;; Keywords: faces
;; SPDX-License-Identifier: Apache-2.0
;; Package-Requires: ((emacs "25.1"))
;; Version: 0.1

;;; Commentary:
;; This is a minimal dark theme that only colors function definitions,
;; string and comments.  The idea is to have very minimal syntax
;; highlighting so as to help users concentrate more on the syntax
;; than the colors.

;;; Code:
(defgroup hima-dark nil "Custom faces for more stuff." :prefix "hima-dark-" :group 'faces)
(defvar hima-dark-use-italics nil "Decides weather to use italics.")

(deftheme hima-dark "A minimal dark theme with pretty colors.")

(let* ((white "#FFFFFF")
       (light-white "#F5F5F5")
       (black "#000000")
       (light-black "#1C1C1C")

       (darker-gray "#1C1C1C")
       (dark-gray "#242424")
       (medium-gray "#5F5F5F")
       (light-gray "#AFAFAF")

       (barely-orange "#3D3020")
       (lighter-orange "#8B6F47")
       ;; (light-orange "#FFAF00")
       (dark-orange "#FFA500")

       (lighter-blue "#87CEEB")
       (light-blue "#6FA8DC")
       (blue "#64B5F6")
       (dark-blue "#90CAF9")
       (green-blue "#4DB8A8")

       (light-green "#90EE90")
       (almost-light-green "#76EE76")
       (dark-green "#7FD87F")
       (light-red "#FF6B6B")
       (almost-light-red "#FF8787")
       (dark-red "#FF69B4")

       (pink "#FF1493")

       (default-layer `((t (:foreground ,light-gray))))
       (commentary-layer `((t (:foreground ,medium-gray :italic ,hima-dark-use-italics))))
       (string-layer `((t (:foreground ,light-blue))))
       (definition-layer `((t (:foreground ,dark-orange))))
       (bold-layer `((t (:foreground ,light-gray :weight bold))))
       (underline-layer `((t (:underline t))))
       (almost-invisible-layer `((t (:foreground ,dark-gray))))
       (disabled-layer `((t (:foreground ,medium-gray))))
       (tooltip-layer `((t (:background ,dark-gray :foreground ,light-gray))))
       (tooltip-selected-layer `((t (:background ,medium-gray :foreground ,light-gray))))
       (all-black-layer `((t (:background ,black :foreground ,black))))
       (all-white-layer `((t (:background ,white :foreground ,white))))
       (green-light-green-layer `((t (:foreground ,dark-green :background ,dark-gray))))
       (greener-light-green-layer `((t (:foreground ,dark-green :background ,darker-gray))))
       (red-light-red-layer `((t (:foreground ,dark-red :background ,dark-gray))))
       (reder-light-red-layer `((t (:foreground ,dark-red :background ,darker-gray)))))

  (defface hima-dark-simple-gray `((t (:foreground ,medium-gray)))
    "Simple gray color for use outside comments"
    :group 'hima-dark)
  (defface hima-dark-all-white `,all-white-layer
    "Simple gray color for use outside comments"
    :group 'hima-dark)

  (custom-theme-set-faces 'hima-dark
                          ;; Basic items
                          `(default ((t (:background ,darker-gray :foreground ,light-gray))))
                          `(nobreak-space ((t (:background ,darker-gray :foreground ,light-gray))))
                          `(underline ,underline-layer)
                          `(cursor ((t (:background ,light-gray))))
                          `(fringe ((t (:background ,darker-gray :foreground ,medium-gray))))
                          `(highlight ((t (:background ,medium-gray))))
                          `(lazy-highlight ((t (:background ,barely-orange))))
                          `(region ((t (:background ,medium-gray :foreground ,light-gray))))
                          `(tooltip ((t (:background ,dark-gray :foreground ,light-gray))))
                          `(vertical-border ((t (:background ,dark-gray :foreground ,dark-gray))))
                          `(widget-button ((t (:foreground ,light-blue))))

                          ;; Gui items
                          `(header-line ((t (:foreground ,light-gray :box (:line-width 1 :color ,dark-gray :style nil)))))
                          `(mode-line-inactive ((t (:background ,dark-gray))))
                          `(mode-line-buffer-id ((t (:weight bold))))
                          `(mode-line ((t (:background ,green-blue :foreground ,black))))
                          `(minibuffer-prompt ((t (:foreground ,light-blue))))

                          ;; Basic font lock entries
                          `(font-lock-keyword-face ((t (:foreground ,light-gray))))
                          `(font-lock-warning-face ((t (:foreground ,light-gray))))
                          `(font-lock-function-name-face ,definition-layer)
                          `(font-lock-type-face ((t (:foreground ,light-gray))))
                          `(font-lock-preprocessor-face ((t (:foreground ,light-gray))))
                          `(font-lock-builtin-face ((t (:foreground ,light-gray))))
                          `(font-lock-variable-name-face ((t (:foreground ,light-gray))))
                          `(font-lock-string-face ,string-layer)
                          `(font-lock-constant-face ((t (:foreground ,light-gray))))
                          `(font-lock-doc-face ,commentary-layer)
                          `(font-lock-comment-face ,commentary-layer)

                          ;; evil-mode
                          `(evil-ex-substitute-matches ((t (:background ,barely-orange))))
                          `(evil-ex-substitute-replacement ((t (:background ,lighter-orange))))

                          ;; show-paren
                          `(show-paren-mismatch ,red-light-red-layer)
                          `(show-paren-match ,tooltip-selected-layer)

                          ;; hl-line
                          `(hl-line ((t (:background ,dark-gray))))

                          ;; linum
                          `(linum ((t (:foreground ,light-gray))))

                          ;; company
                          `(company-tooltip ,tooltip-layer)
                          `(company-tooltip-annotation ,tooltip-layer)
                          `(company-tooltip-common ((t (:foreground ,light-gray))))
                          `(company-tooltip-selection ,tooltip-selected-layer)
                          `(company-tooltip-annotation-selection ,tooltip-selected-layer)
                          `(company-tooltip-common-selection ,tooltip-selected-layer)
                          `(company-preview ((t (:foreground ,medium-gray :background ,(face-attribute 'default :background)))))
                          `(company-preview-common ((t (:foreground ,medium-gray :background ,(face-attribute 'default :background)))))
                          `(company-scrollbar-bg ,all-black-layer)
                          `(company-scrollbar-fg ,all-white-layer)

                          ;; flyspell
                          `(flyspell-duplicate ((t (:underline (:style wave :color ,light-green)))))
                          `(flyspell-incorrect ((t (:underline (:style wave :color ,dark-orange)))))

                          ;; isearch
                          `(isearch ((t (:background ,medium-gray :foreground ,light-gray))))

                          ;; vterm (need a lot more colors)
                          `(vterm-color-black ((t (:foreground "#111111" :background "#333333"))))
                          `(vterm-color-red ((t (:foreground "#FF6B6B" :background "#FF1493"))))
                          `(vterm-color-green ((t (:foreground "#90EE90" :background "#76EE76"))))
                          `(vterm-color-yellow ((t (:foreground "#FFD700" :background "#FFA500"))))
                          `(vterm-color-blue ((t (:foreground "#87CEEB" :background "#64B5F6"))))
                          `(vterm-color-magenta ((t (:foreground "#DDA0DD" :background "#DA70D6"))))
                          `(vterm-color-cyan ((t (:foreground "#87CEEB" :background "#4DB8A8"))))
                          `(vterm-color-white ((t (:foreground "#E8E8E8" :background "#F5F5F5"))))
                          `(vterm-color-underline ,underline-layer)

                          ;; term
                          `(term-color-black ((t (:foreground "#111111" :background "#333333"))))
                          `(term-color-red ((t (:foreground "#FF6B6B" :background "#FF1493"))))
                          `(term-color-green ((t (:foreground "#90EE90" :background "#76EE76"))))
                          `(term-color-yellow ((t (:foreground "#FFD700" :background "#FFA500"))))
                          `(term-color-blue ((t (:foreground "#87CEEB" :background "#64B5F6"))))
                          `(term-color-magenta ((t (:foreground "#DDA0DD" :background "#DA70D6"))))
                          `(term-color-cyan ((t (:foreground "#87CEEB" :background "#4DB8A8"))))
                          `(term-color-white ((t (:foreground "#E8E8E8" :background "#F5F5F5"))))
                          `(term-color-underline ,underline-layer)

                          ;; eat
                          `(eat-term-color-0 ((t (:foreground "#333333" :background "#333333"))))
                          `(eat-term-color-1 ((t (:foreground "#FF6B6B" :background "#FF6B6B"))))
                          `(eat-term-color-2 ((t (:foreground "#90EE90" :background "#90EE90"))))
                          `(eat-term-color-3 ((t (:foreground "#FFD700" :background "#FFD700"))))
                          `(eat-term-color-4 ((t (:foreground "#87CEEB" :background "#87CEEB"))))
                          `(eat-term-color-5 ((t (:foreground "#DDA0DD" :background "#DDA0DD"))))
                          `(eat-term-color-6 ((t (:foreground "#4DB8A8" :background "#4DB8A8"))))
                          `(eat-term-color-7 ((t (:foreground "#CCCCCC" :background "#CCCCCC"))))
                          `(eat-term-color-8 ((t (:foreground "#666666" :background "#666666"))))
                          `(eat-term-color-9 ((t (:foreground "#FF8787" :background "#FF8787"))))
                          `(eat-term-color-10 ((t (:foreground "#76EE76" :background "#76EE76"))))
                          `(eat-term-color-11 ((t (:foreground "#FFA500" :background "#FFA500"))))
                          `(eat-term-color-12 ((t (:foreground "#64B5F6" :background "#64B5F6"))))
                          `(eat-term-color-13 ((t (:foreground "#DA70D6" :background "#DA70D6"))))
                          `(eat-term-color-14 ((t (:foreground "#87CEEB" :background "#87CEEB"))))
                          `(eat-term-color-15 ((t (:foreground "#FFFFFF" :background "#FFFFFF"))))

                          ;; magit
                          `(diff-refine-removed ,reder-light-red-layer)
                          `(diff-refine-added ,greener-light-green-layer)
                          `(magit-diff-context ((t (:background ,darker-gray))))
                          `(magit-diff-context-highlight ((t (:background ,dark-gray))))
                          `(magit-diff-hunk-heading ((t (:background ,medium-gray))))
                          `(magit-diff-hunk-heading-highlight ((t (:background ,light-gray :foreground ,black))))
                          `(magit-diff-removed ,red-light-red-layer)
                          `(magit-diff-added ,green-light-green-layer)
                          `(magit-diff-removed-highlight ,red-light-red-layer)
                          `(magit-diff-added-highlight ,green-light-green-layer)
                          `(magit-section-heading ((t (:foreground ,light-blue))))
                          `(magit-section-highlight ((t (:foreground ,pink))))

                          ;; tree-sitter
                          `(tree-sitter-hl-face:comment ,commentary-layer)
                          `(tree-sitter-hl-face:doc ((t (:foreground ,light-green))))
                          `(tree-sitter-hl-face:string ,string-layer)
                          `(tree-sitter-hl-face:punctuation.delimiter ((t (:foreground ,light-gray))))
                          `(tree-sitter-hl-face:keyword ((t (:foreground ,light-gray))))
                          `(tree-sitter-hl-face:property ((t (:foreground ,light-gray))))
                          `(tree-sitter-hl-face:method.call ((t (:foreground ,light-gray))))
                          `(tree-sitter-hl-face:function.call ((t (:foreground ,light-gray))))
                          `(tree-sitter-hl-face:function.method ,definition-layer)
                          `(tree-sitter-hl-face:constructor ,definition-layer)

                          ;; sh-mode
                          `(sh-quoted-exec ,string-layer)

                          ;; fancy-narrow
                          `(fancy-narrow-blocked-face ,almost-invisible-layer)

                          ;; dired
                          `(dired-directory ((t (:weight bold :foreground ,light-gray))))
                          `(dired-ignored ,disabled-layer)

                          ;; shr
                          `(shr-link ,underline-layer)

                          ;; variable-pitch
                          `(variable-pitch ((t nil)))

                          ;; strips-mode
                          `(stripe-highlight ((t (:background ,medium-gray))))
                          `(stripe-hl-line ((t (:background ,barely-orange))))

                          ;; eldoc
                          ;; https://github.com/purcell/package-lint/issues/187
                          (list 'eldoc-highlight-function-argument `((t (:foreground ,light-blue))))

                          ;; denote
                          `(denote-faces-date ((t :foreground ,medium-gray)))
                          `(denote-faces-time ((t :foreground ,medium-gray)))
                          `(denote-faces-title ((t :foreground ,light-gray)))
                          `(denote-faces-extension ,commentary-layer)
                          `(denote-faces-keywords ((t :foreground ,medium-gray)))

                          ;; diff-hl
                          `(diff-hl-change ((t (:background ,barely-orange))))
                          `(diff-hl-insert ((t (:background ,darker-gray))))
                          `(diff-hl-delete ((t (:background ,dark-gray))))

                          ;; keycast
                          `(keycast-key ((t (:background ,medium-gray))))

                          ;; scopeline
                          `(scopeline-face ((t  (:foreground ,medium-gray))))

                          ;; window-stool
                          `(window-stool-face ((t  (:background ,dark-gray))))

                          ;; auto-highlight-symbol
                          `(ahs-plugin-default-face ((t (:background ,dark-gray))))
                          `(ahs-definition-face ((t (:background ,dark-gray))))
                          `(ahs-face ((t (:background ,dark-gray))))
                          `(ahs-plugin-default-face-unfocused ((t (:background ,dark-gray))))
                          `(ahs-definition-face-unfocused ((t (:background ,dark-gray))))
                          `(ahs-face-unfocused ((t (:background ,dark-gray))))

                          ;; ledger
                          `(ledger-font-xact-highlight-face ((t (:background ,dark-gray))))))

;;;###autoload
(when load-file-name
  (add-to-list
   'custom-theme-load-path
   (file-name-as-directory (file-name-directory load-file-name))))

;;;###autoload
(defun hima-dark-theme()
  "Load `hima-dark-theme'."
  (interactive)
  (load-theme 'hima-dark t))

(provide-theme 'hima-dark)
;;; hima-dark-theme.el ends here
