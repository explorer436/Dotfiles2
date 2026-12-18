;; https://github.com/alphapapa/org-super-agenda

(use-package org-super-agenda
  :ensure t
  :after org-agenda
  :config
  (org-super-agenda-mode 1)
  (setq org-super-agenda-groups
	'(
	  (:name "Today's Schedule"
		 :time-grid t
		 :scheduled today)
	  (:name "High Priority / Blocker"
		 :priority "A")
	  (:name "In Progress"
		 :todo "NEXT")
	  (:name "Backlog (Refine Me)"
		 :todo "BACKLOG"
		 :order 9)
	  (:name "Programming"
		 :tag ("programming")
	  )
	  (:name "Health"
		 :tag ("food" "dinner" "exercise" "health")
	  )
	  (:name "Important Money related"
		 :tag ("finance" "money" "bills")
	  )
	  (:name "Balance ledgers for 30 minutes"
		 :tag ("ledgers")
	  )
	  (:name "Notes from Youtube"
		 :tag ("notesfromyoutube")
	  )
	  (:name "Update notes"
		 :tag ("notes")
	  )
	  (:name "Birthdays"
		 :tag ("birthdays")
	  )
  )
))
;; Hides unscheduled, low-priority noise

;; Verifying It Is Active in -nw
;; If your agenda looks completely flat (no grouping at all) in emacs -nw, check that org-super-agenda-mode is actually enabled in that session—for instance, if your init.el wraps UI packages inside a (when (display-graphic-p) ...) block, org-super-agenda-mode will be skipped when launching in -nw.
;; Run M-x describe-variable RET org-super-agenda-mode RET inside emacs -nw to confirm its value is t.
