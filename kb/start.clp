;;; ============================================================
;;; Poczatek dialogu: rodzaj gry i znaczenie tematyki
;;; ============================================================

(defrule ask-game-type
   (not (answer (question game-type)))
   =>
   (assert (question (id game-type) (selection single)
                     (options strategy-game wargame))))

(defrule ask-theme-matters
   (answer (question game-type) (value strategy-game))
   (not (answer (question theme-matters)))
   =>
   (assert (question (id theme-matters) (selection single)
                     (options yes no))))

(defrule ask-favorite-theme
   (answer (question game-type) (value strategy-game))
   (answer (question theme-matters) (value yes))
   (not (answer (question favorite-theme)))
   =>
   (assert (question (id favorite-theme) (selection single)
                     (options fantasy science-fiction horror city-building))))

(defrule ask-most-important
   (answer (question game-type) (value strategy-game))
   (answer (question theme-matters) (value no))
   (not (answer (question most-important)))
   =>
   (assert (question (id most-important) (selection single)
                     (options good-mechanics playing-with-non-gamers))))
