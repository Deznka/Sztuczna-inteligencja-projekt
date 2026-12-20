;;; ============================================================
;;; Galaz: gry strategiczne o tematyce fantasy
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-dungeon-crawl
   (answer (question favorite-theme) (value fantasy))
   (not (answer (question dungeon-crawl)))
   =>
   (assert (question (id dungeon-crawl) (selection single)
                     (options yes no))))

;;; --- przygoda w podziemiach ---

(defrule ask-serious-dungeon
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-crawl) (value yes))
   (not (answer (question serious-dungeon)))
   =>
   (assert (question (id serious-dungeon) (selection single)
                     (options yes no))))

(defrule ask-dungeon-players
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-crawl) (value yes))
   (answer (question serious-dungeon) (value yes))
   (not (answer (question dungeon-players)))
   =>
   (assert (question (id dungeon-players) (selection single)
                     (options two more-than-two))))

(defrule ask-two-player-style
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value two))
   (not (answer (question two-player-style)))
   =>
   (assert (question (id two-player-style) (selection single)
                     (options fight maneuver))))

(defrule ask-play-mode-dungeon-group
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (not (answer (question play-mode)))
   =>
   (assert (question (id play-mode) (selection single)
                     (options cooperative competitive))))

(defrule ask-playing-with-kids
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value cooperative))
   (not (answer (question playing-with-kids)))
   =>
   (assert (question (id playing-with-kids) (selection single)
                     (options yes no))))

(defrule ask-campaign
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value competitive))
   (not (answer (question campaign)))
   =>
   (assert (question (id campaign) (selection single)
                     (options yes one-game))))

;;; --- bez przygody w podziemiach ---

(defrule ask-manage-dungeon
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-crawl) (value no))
   (not (answer (question manage-dungeon)))
   =>
   (assert (question (id manage-dungeon) (selection single)
                     (options yes no))))

(defrule ask-questing
   (answer (question favorite-theme) (value fantasy))
   (answer (question manage-dungeon) (value no))
   (not (answer (question questing)))
   =>
   (assert (question (id questing) (selection single)
                     (options yes no))))

(defrule ask-questing-style
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing) (value yes))
   (not (answer (question questing-style)))
   =>
   (assert (question (id questing-style) (selection single)
                     (options competitive cooperative-with-backstabbing cooperative))))

(defrule ask-random-events
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing-style) (value competitive))
   (not (answer (question random-events)))
   =>
   (assert (question (id random-events) (selection single)
                     (options strategy-matters experience-counts))))

(defrule ask-storytelling
   (answer (question favorite-theme) (value fantasy))
   (answer (question random-events) (value experience-counts))
   (not (answer (question storytelling)))
   =>
   (assert (question (id storytelling) (selection single)
                     (options yes no))))

(defrule ask-game-format-fantasy-quest
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing-style) (value cooperative))
   (not (answer (question game-format)))
   =>
   (assert (question (id game-format) (selection single)
                     (options board-game card-game))))

(defrule ask-deckbuilder-fantasy
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing) (value no))
   (not (answer (question deckbuilder)))
   =>
   (assert (question (id deckbuilder) (selection single)
                     (options yes no))))

(defrule ask-play-mode-fantasy-deckbuilder
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing) (value no))
   (answer (question deckbuilder) (value yes))
   (not (answer (question play-mode)))
   =>
   (assert (question (id play-mode) (selection single)
                     (options cooperative competitive))))

(defrule ask-lord-of-the-rings-fan
   (answer (question favorite-theme) (value fantasy))
   (answer (question deckbuilder) (value no))
   (not (answer (question lord-of-the-rings-fan)))
   =>
   (assert (question (id lord-of-the-rings-fan) (selection single)
                     (options yes no))))

(defrule ask-castle-defense
   (answer (question favorite-theme) (value fantasy))
   (answer (question lord-of-the-rings-fan) (value no))
   (not (answer (question castle-defense)))
   =>
   (assert (question (id castle-defense) (selection single)
                     (options yes no))))

(defrule ask-play-mode-castle-defense
   (answer (question favorite-theme) (value fantasy))
   (answer (question castle-defense) (value yes))
   (not (answer (question play-mode)))
   =>
   (assert (question (id play-mode) (selection single)
                     (options cooperative competitive))))

(defrule ask-fantasy-conquest
   (answer (question favorite-theme) (value fantasy))
   (answer (question castle-defense) (value no))
   (not (answer (question fantasy-conquest)))
   =>
   (assert (question (id fantasy-conquest) (selection single)
                     (options yes no))))

(defrule ask-game-length-fantasy-conquest
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value yes))
   (not (answer (question game-length)))
   =>
   (assert (question (id game-length) (selection single)
                     (options long short))))

(defrule ask-everyday-life
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value no))
   (not (answer (question everyday-life)))
   =>
   (assert (question (id everyday-life) (selection multiple)
                     (options running-a-business relaxing-after-work
                              annihilating-business-rivals))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-munchkin
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-crawl) (value yes))
   (answer (question serious-dungeon) (value no))
   =>
   (assert (recommendation (game munchkin))))

(defrule recommend-claustrophobia
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value two))
   (answer (question two-player-style) (value fight))
   =>
   (assert (recommendation (game claustrophobia))))

(defrule recommend-dungeon-twister-2-prison
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value two))
   (answer (question two-player-style) (value maneuver))
   =>
   (assert (recommendation (game dungeon-twister-2-prison))))

(defrule recommend-mice-and-mystics
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value cooperative))
   (answer (question playing-with-kids) (value yes))
   =>
   (assert (recommendation (game mice-and-mystics))))

(defrule recommend-legend-of-drizzt
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value cooperative))
   (answer (question playing-with-kids) (value no))
   =>
   (assert (recommendation (game legend-of-drizzt))))

(defrule recommend-descent-2nd-edition
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value competitive))
   (answer (question campaign) (value yes))
   =>
   (assert (recommendation (game descent-2nd-edition))))

(defrule recommend-dungeon-run
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-players) (value more-than-two))
   (answer (question play-mode) (value competitive))
   (answer (question campaign) (value one-game))
   =>
   (assert (recommendation (game dungeon-run))))

(defrule recommend-dungeon-lords
   (answer (question favorite-theme) (value fantasy))
   (answer (question dungeon-crawl) (value no))
   (answer (question manage-dungeon) (value yes))
   =>
   (assert (recommendation (game dungeon-lords))))

(defrule recommend-shadows-over-camelot
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing) (value yes))
   (answer (question questing-style) (value cooperative-with-backstabbing))
   =>
   (assert (recommendation (game shadows-over-camelot))))

(defrule recommend-mage-knight
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing-style) (value competitive))
   (answer (question random-events) (value strategy-matters))
   =>
   (assert (recommendation (game mage-knight))))

(defrule recommend-tales-of-the-arabian-nights
   (answer (question favorite-theme) (value fantasy))
   (answer (question random-events) (value experience-counts))
   (answer (question storytelling) (value yes))
   =>
   (assert (recommendation (game tales-of-the-arabian-nights))))

(defrule recommend-talisman
   (answer (question favorite-theme) (value fantasy))
   (answer (question random-events) (value experience-counts))
   (answer (question storytelling) (value no))
   =>
   (assert (recommendation (game talisman))))

(defrule recommend-defenders-of-the-realm
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing-style) (value cooperative))
   (answer (question game-format) (value board-game))
   =>
   (assert (recommendation (game defenders-of-the-realm))))

(defrule recommend-lord-of-the-rings-lcg
   (answer (question favorite-theme) (value fantasy))
   (answer (question questing-style) (value cooperative))
   (answer (question game-format) (value card-game))
   =>
   (assert (recommendation (game lord-of-the-rings-lcg))))

(defrule recommend-thunderstone-advance
   (answer (question favorite-theme) (value fantasy))
   (answer (question deckbuilder) (value yes))
   (answer (question play-mode) (value competitive))
   =>
   (assert (recommendation (game thunderstone-advance))))

(defrule recommend-rune-age
   (answer (question favorite-theme) (value fantasy))
   (answer (question deckbuilder) (value yes))
   (answer (question play-mode) (value cooperative))
   =>
   (assert (recommendation (game rune-age))))

(defrule recommend-war-of-the-ring
   (answer (question favorite-theme) (value fantasy))
   (answer (question deckbuilder) (value no))
   (answer (question lord-of-the-rings-fan) (value yes))
   =>
   (assert (recommendation (game war-of-the-ring))))

(defrule recommend-dragon-rampage
   (answer (question favorite-theme) (value fantasy))
   (answer (question castle-defense) (value yes))
   (answer (question play-mode) (value competitive))
   =>
   (assert (recommendation (game dragon-rampage))))

(defrule recommend-castle-panic
   (answer (question favorite-theme) (value fantasy))
   (answer (question castle-defense) (value yes))
   (answer (question play-mode) (value cooperative))
   =>
   (assert (recommendation (game castle-panic))))

(defrule recommend-runewars
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value yes))
   (answer (question game-length) (value long))
   =>
   (assert (recommendation (game runewars))))

(defrule recommend-small-world
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value yes))
   (answer (question game-length) (value short))
   =>
   (assert (recommendation (game small-world))))

(defrule recommend-dungeon-petz
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value no))
   (answer (question everyday-life) (value running-a-business))
   =>
   (assert (recommendation (game dungeon-petz))))

(defrule recommend-red-dragon-inn
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value no))
   (answer (question everyday-life) (value relaxing-after-work))
   =>
   (assert (recommendation (game red-dragon-inn))))

(defrule recommend-mage-wars
   (answer (question favorite-theme) (value fantasy))
   (answer (question fantasy-conquest) (value no))
   (answer (question everyday-life) (value annihilating-business-rivals))
   =>
   (assert (recommendation (game mage-wars))))
