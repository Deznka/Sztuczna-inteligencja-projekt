;;; ============================================================
;;; Galaz: gry strategiczne o tematyce science fiction
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-star-wars-fan
   (answer (question favorite-theme) (value science-fiction))
   (not (answer (question star-wars-fan)))
   =>
   (assert (question (id star-wars-fan) (selection single)
                     (options yes no))))

(defrule ask-star-wars-style
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-wars-fan) (value yes))
   (not (answer (question star-wars-style)))
   =>
   (assert (question (id star-wars-style) (selection single)
                     (options grand-adventure space-combat))))

(defrule ask-star-trek-fan
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-wars-fan) (value no))
   (not (answer (question star-trek-fan)))
   =>
   (assert (question (id star-trek-fan) (selection single)
                     (options yes no))))

(defrule ask-play-mode-star-trek
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-trek-fan) (value yes))
   (not (answer (question play-mode)))
   =>
   (assert (question (id play-mode) (selection single)
                     (options cooperative competitive))))

(defrule ask-battlestar-galactica-fan
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-trek-fan) (value no))
   (not (answer (question battlestar-galactica-fan)))
   =>
   (assert (question (id battlestar-galactica-fan) (selection single)
                     (options yes no))))

(defrule ask-four-x
   (answer (question favorite-theme) (value science-fiction))
   (answer (question battlestar-galactica-fan) (value no))
   (not (answer (question four-x)))
   =>
   (assert (question (id four-x) (selection single)
                     (options yes no))))

(defrule ask-game-length-four-x
   (answer (question favorite-theme) (value science-fiction))
   (answer (question four-x) (value yes))
   (not (answer (question game-length)))
   =>
   (assert (question (id game-length) (selection single)
                     (options long short))))

(defrule ask-alien-race
   (answer (question favorite-theme) (value science-fiction))
   (answer (question four-x) (value no))
   (not (answer (question alien-race)))
   =>
   (assert (question (id alien-race) (selection single)
                     (options yes no))))

(defrule ask-alien-battleground
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value yes))
   (not (answer (question alien-battleground)))
   =>
   (assert (question (id alien-battleground) (selection multiple)
                     (options in-space galactic-centre for-earth))))

(defrule ask-game-format-sci-fi
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value no))
   (not (answer (question game-format)))
   =>
   (assert (question (id game-format) (selection single)
                     (options board-game card-game))))

(defrule ask-deckbuilder-sci-fi
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value no))
   (answer (question game-format) (value card-game))
   (not (answer (question deckbuilder)))
   =>
   (assert (question (id deckbuilder) (selection single)
                     (options yes no))))

(defrule ask-living-card-game
   (answer (question favorite-theme) (value science-fiction))
   (answer (question game-format) (value card-game))
   (answer (question deckbuilder) (value no))
   (not (answer (question living-card-game)))
   =>
   (assert (question (id living-card-game) (selection single)
                     (options yes no))))

(defrule ask-sci-fi-role
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value no))
   (answer (question game-format) (value board-game))
   (not (answer (question sci-fi-role)))
   =>
   (assert (question (id sci-fi-role) (selection single)
                     (options athlete galactic-corporation space-crew merchant))))

(defrule ask-crew-success
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value space-crew))
   (not (answer (question crew-success)))
   =>
   (assert (question (id crew-success) (selection single)
                     (options high-speed-planning dexterity))))

(defrule ask-merchant-attitude
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value merchant))
   (not (answer (question merchant-attitude)))
   =>
   (assert (question (id merchant-attitude) (selection single)
                     (options serious-business just-a-giggle))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-star-wars-lcg
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-wars-fan) (value yes))
   (answer (question star-wars-style) (value grand-adventure))
   =>
   (assert (recommendation (game star-wars-lcg))))

(defrule recommend-star-wars-x-wing
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-wars-fan) (value yes))
   (answer (question star-wars-style) (value space-combat))
   =>
   (assert (recommendation (game star-wars-x-wing))))

(defrule recommend-star-trek-fleet-captains
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-trek-fan) (value yes))
   (answer (question play-mode) (value competitive))
   =>
   (assert (recommendation (game star-trek-fleet-captains))))

(defrule recommend-star-trek-expeditions
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-trek-fan) (value yes))
   (answer (question play-mode) (value cooperative))
   =>
   (assert (recommendation (game star-trek-expeditions))))

(defrule recommend-battlestar-galactica
   (answer (question favorite-theme) (value science-fiction))
   (answer (question star-trek-fan) (value no))
   (answer (question battlestar-galactica-fan) (value yes))
   =>
   (assert (recommendation (game battlestar-galactica))))

(defrule recommend-twilight-imperium-3rd-edition
   (answer (question favorite-theme) (value science-fiction))
   (answer (question four-x) (value yes))
   (answer (question game-length) (value long))
   =>
   (assert (recommendation (game twilight-imperium-3rd-edition))))

(defrule recommend-eclipse
   (answer (question favorite-theme) (value science-fiction))
   (answer (question four-x) (value yes))
   (answer (question game-length) (value short))
   =>
   (assert (recommendation (game eclipse))))

(defrule recommend-cosmic-encounter
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value yes))
   (answer (question alien-battleground) (value in-space))
   =>
   (assert (recommendation (game cosmic-encounter))))

(defrule recommend-rex-final-days-of-an-empire
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value yes))
   (answer (question alien-battleground) (value galactic-centre))
   =>
   (assert (recommendation (game rex-final-days-of-an-empire))))

(defrule recommend-conquest-of-planet-earth
   (answer (question favorite-theme) (value science-fiction))
   (answer (question alien-race) (value yes))
   (answer (question alien-battleground) (value for-earth))
   =>
   (assert (recommendation (game conquest-of-planet-earth))))

(defrule recommend-core-worlds
   (answer (question favorite-theme) (value science-fiction))
   (answer (question game-format) (value card-game))
   (answer (question deckbuilder) (value yes))
   =>
   (assert (recommendation (game core-worlds))))

(defrule recommend-android-netrunner
   (answer (question favorite-theme) (value science-fiction))
   (answer (question deckbuilder) (value no))
   (answer (question living-card-game) (value yes))
   =>
   (assert (recommendation (game android-netrunner))))

(defrule recommend-race-for-the-galaxy
   (answer (question favorite-theme) (value science-fiction))
   (answer (question deckbuilder) (value no))
   (answer (question living-card-game) (value no))
   =>
   (assert (recommendation (game race-for-the-galaxy))))

(defrule recommend-dreadball
   (answer (question favorite-theme) (value science-fiction))
   (answer (question game-format) (value board-game))
   (answer (question sci-fi-role) (value athlete))
   =>
   (assert (recommendation (game dreadball))))

(defrule recommend-phantom-league
   (answer (question favorite-theme) (value science-fiction))
   (answer (question game-format) (value board-game))
   (answer (question sci-fi-role) (value galactic-corporation))
   =>
   (assert (recommendation (game phantom-league))))

(defrule recommend-space-alert
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value space-crew))
   (answer (question crew-success) (value high-speed-planning))
   =>
   (assert (recommendation (game space-alert))))

(defrule recommend-space-cadets
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value space-crew))
   (answer (question crew-success) (value dexterity))
   =>
   (assert (recommendation (game space-cadets))))

(defrule recommend-merchant-of-venus
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value merchant))
   (answer (question merchant-attitude) (value serious-business))
   =>
   (assert (recommendation (game merchant-of-venus))))

(defrule recommend-galaxy-trucker
   (answer (question favorite-theme) (value science-fiction))
   (answer (question sci-fi-role) (value merchant))
   (answer (question merchant-attitude) (value just-a-giggle))
   =>
   (assert (recommendation (game galaxy-trucker))))
