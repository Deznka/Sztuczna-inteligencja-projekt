;;; ============================================================
;;; Galaz: gry strategiczne o tematyce horroru
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-favorite-monster
   (answer (question favorite-theme) (value horror))
   (not (answer (question favorite-monster)))
   =>
   (assert (question (id favorite-monster) (selection single)
                     (options zombies cthulhu classic-movie-monsters))))

(defrule ask-game-format-zombies
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value zombies))
   (not (answer (question game-format)))
   =>
   (assert (question (id game-format) (selection single)
                     (options board-game card-game))))

(defrule ask-zombie-conflict
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value zombies))
   (answer (question game-format) (value board-game))
   (not (answer (question zombie-conflict)))
   =>
   (assert (question (id zombie-conflict) (selection single)
                     (options survival-of-the-fittest zombies-vs-humans))))

(defrule ask-play-as-zombies
   (answer (question favorite-theme) (value horror))
   (answer (question zombie-conflict) (value zombies-vs-humans))
   (not (answer (question play-as-zombies)))
   =>
   (assert (question (id play-as-zombies) (selection single)
                     (options yes no))))

(defrule ask-cthulhu-side
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value cthulhu))
   (not (answer (question cthulhu-side)))
   =>
   (assert (question (id cthulhu-side) (selection single)
                     (options maybe-a-little humanity))))

(defrule ask-investigation-scale
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value cthulhu))
   (answer (question cthulhu-side) (value humanity))
   (not (answer (question investigation-scale)))
   =>
   (assert (question (id investigation-scale) (selection single)
                     (options epic-investigation gateway-game))))

(defrule ask-monster-encounter
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value classic-movie-monsters))
   (not (answer (question monster-encounter)))
   =>
   (assert (question (id monster-encounter) (selection single)
                     (options card-combat mystery))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-resident-evil-deckbuilding-game
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value zombies))
   (answer (question game-format) (value card-game))
   =>
   (assert (recommendation (game resident-evil-deckbuilding-game))))

(defrule recommend-city-of-horror
   (answer (question favorite-theme) (value horror))
   (answer (question game-format) (value board-game))
   (answer (question zombie-conflict) (value survival-of-the-fittest))
   =>
   (assert (recommendation (game city-of-horror))))

(defrule recommend-zombicide
   (answer (question favorite-theme) (value horror))
   (answer (question zombie-conflict) (value zombies-vs-humans))
   (answer (question play-as-zombies) (value no))
   =>
   (assert (recommendation (game zombicide))))

(defrule recommend-last-night-on-earth
   (answer (question favorite-theme) (value horror))
   (answer (question zombie-conflict) (value zombies-vs-humans))
   (answer (question play-as-zombies) (value yes))
   =>
   (assert (recommendation (game last-night-on-earth))))

(defrule recommend-mansions-of-madness
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value cthulhu))
   (answer (question cthulhu-side) (value maybe-a-little))
   =>
   (assert (recommendation (game mansions-of-madness))))

(defrule recommend-arkham-horror
   (answer (question favorite-theme) (value horror))
   (answer (question cthulhu-side) (value humanity))
   (answer (question investigation-scale) (value epic-investigation))
   =>
   (assert (recommendation (game arkham-horror))))

(defrule recommend-elder-sign
   (answer (question favorite-theme) (value horror))
   (answer (question cthulhu-side) (value humanity))
   (answer (question investigation-scale) (value gateway-game))
   =>
   (assert (recommendation (game elder-sign))))

(defrule recommend-nightfall
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value classic-movie-monsters))
   (answer (question monster-encounter) (value card-combat))
   =>
   (assert (recommendation (game nightfall))))

(defrule recommend-betrayal-at-house-on-the-hill
   (answer (question favorite-theme) (value horror))
   (answer (question favorite-monster) (value classic-movie-monsters))
   (answer (question monster-encounter) (value mystery))
   =>
   (assert (recommendation (game betrayal-at-house-on-the-hill))))
