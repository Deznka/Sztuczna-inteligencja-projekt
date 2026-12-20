;;; ============================================================
;;; Galaz: gry strategiczne o budowaniu miast
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-tile-placement
   (answer (question favorite-theme) (value city-building))
   (not (answer (question tile-placement)))
   =>
   (assert (question (id tile-placement) (selection single)
                     (options yes no))))

(defrule ask-elections
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value yes))
   (not (answer (question elections)))
   =>
   (assert (question (id elections) (selection single)
                     (options yes no))))

(defrule ask-city-development
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value no))
   (not (answer (question city-development)))
   =>
   (assert (question (id city-development) (selection single)
                     (options from-scratch urban-renewal))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-urban-sprawl
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value yes))
   (answer (question elections) (value yes))
   =>
   (assert (recommendation (game urban-sprawl))))

(defrule recommend-suburbia
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value yes))
   (answer (question elections) (value no))
   =>
   (assert (recommendation (game suburbia))))

(defrule recommend-urbanization
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value no))
   (answer (question city-development) (value from-scratch))
   =>
   (assert (recommendation (game urbanization))))

(defrule recommend-urbania
   (answer (question favorite-theme) (value city-building))
   (answer (question tile-placement) (value no))
   (answer (question city-development) (value urban-renewal))
   =>
   (assert (recommendation (game urbania))))
