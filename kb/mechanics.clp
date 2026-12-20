;;; ============================================================
;;; Galaz: liczy sie dobra mechanika, a nie tematyka
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-route-building
   (answer (question most-important) (value good-mechanics))
   (not (answer (question route-building)))
   =>
   (assert (question (id route-building) (selection single)
                     (options yes no))))

;;; --- pociagi i infrastruktura ---

(defrule ask-route-complexity
   (answer (question most-important) (value good-mechanics))
   (answer (question route-building) (value yes))
   (not (answer (question route-complexity)))
   =>
   (assert (question (id route-complexity) (selection single)
                     (options low medium heavy))))

(defrule ask-played-ticket-to-ride
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value low))
   (not (answer (question played-ticket-to-ride)))
   =>
   (assert (question (id played-ticket-to-ride) (selection single)
                     (options yes no))))

(defrule ask-customizable-difficulty
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value medium))
   (not (answer (question customizable-difficulty)))
   =>
   (assert (question (id customizable-difficulty) (selection single)
                     (options yes no))))

(defrule ask-trains-or-infrastructure
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value heavy))
   (not (answer (question trains-or-infrastructure)))
   =>
   (assert (question (id trains-or-infrastructure) (selection single)
                     (options trains infrastructure))))

(defrule ask-stock-market
   (answer (question most-important) (value good-mechanics))
   (answer (question trains-or-infrastructure) (value trains))
   (not (answer (question stock-market)))
   =>
   (assert (question (id stock-market) (selection single)
                     (options yes no))))

;;; --- budowanie cywilizacji ---

(defrule ask-civilization-building
   (answer (question most-important) (value good-mechanics))
   (answer (question route-building) (value no))
   (not (answer (question civilization-building)))
   =>
   (assert (question (id civilization-building) (selection single)
                     (options yes no))))

(defrule ask-technology-trees
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-building) (value yes))
   (not (answer (question technology-trees)))
   =>
   (assert (question (id technology-trees) (selection single)
                     (options yes no))))

(defrule ask-civilization-complexity
   (answer (question most-important) (value good-mechanics))
   (answer (question technology-trees) (value yes))
   (not (answer (question civilization-complexity)))
   =>
   (assert (question (id civilization-complexity) (selection single)
                     (options pretty-complex simpler))))

(defrule ask-world-on-map
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-complexity) (value pretty-complex))
   (not (answer (question world-on-map)))
   =>
   (assert (question (id world-on-map) (selection single)
                     (options yes no))))

;;; --- pozostale gry ---

(defrule ask-play-mode-mechanics
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-building) (value no))
   (not (answer (question play-mode)))
   =>
   (assert (question (id play-mode) (selection single)
                     (options cooperative competitive))))

(defrule ask-cooperative-difficulty
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-building) (value no))
   (answer (question play-mode) (value cooperative))
   (not (answer (question cooperative-difficulty)))
   =>
   (assert (question (id cooperative-difficulty) (selection single)
                     (options easy medium difficult very-difficult))))

(defrule ask-more-than-two-players
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-building) (value no))
   (answer (question play-mode) (value competitive))
   (not (answer (question more-than-two-players)))
   =>
   (assert (question (id more-than-two-players) (selection single)
                     (options yes no))))

(defrule ask-game-length-two-players
   (answer (question most-important) (value good-mechanics))
   (answer (question more-than-two-players) (value no))
   (not (answer (question game-length)))
   =>
   (assert (question (id game-length) (selection single)
                     (options long short))))

(defrule ask-explorer-or-builder
   (answer (question most-important) (value good-mechanics))
   (answer (question more-than-two-players) (value no))
   (answer (question game-length) (value short))
   (not (answer (question explorer-or-builder)))
   =>
   (assert (question (id explorer-or-builder) (selection single)
                     (options explorer builder))))

(defrule ask-rewrite-history
   (answer (question most-important) (value good-mechanics))
   (answer (question more-than-two-players) (value no))
   (answer (question game-length) (value long))
   (not (answer (question rewrite-history)))
   =>
   (assert (question (id rewrite-history) (selection single)
                     (options yes no))))

(defrule ask-must-be-new
   (answer (question most-important) (value good-mechanics))
   (answer (question more-than-two-players) (value yes))
   (not (answer (question must-be-new)))
   =>
   (assert (question (id must-be-new) (selection single)
                     (options yes no))))

(defrule ask-game-format-classics
   (answer (question most-important) (value good-mechanics))
   (answer (question must-be-new) (value no))
   (not (answer (question game-format)))
   =>
   (assert (question (id game-format) (selection single)
                     (options board-game card-game))))

(defrule ask-deckbuilder-classics
   (answer (question most-important) (value good-mechanics))
   (answer (question must-be-new) (value no))
   (answer (question game-format) (value card-game))
   (not (answer (question deckbuilder)))
   =>
   (assert (question (id deckbuilder) (selection single)
                     (options yes no))))

(defrule ask-development-scale
   (answer (question most-important) (value good-mechanics))
   (answer (question must-be-new) (value no))
   (answer (question game-format) (value board-game))
   (not (answer (question development-scale)))
   =>
   (assert (question (id development-scale) (selection single)
                     (options grand small))))

(defrule ask-worker-placement-twist
   (answer (question most-important) (value good-mechanics))
   (answer (question must-be-new) (value yes))
   (not (answer (question worker-placement-twist)))
   =>
   (assert (question (id worker-placement-twist) (selection single)
                     (options yes no))))

(defrule ask-empire-or-magic
   (answer (question most-important) (value good-mechanics))
   (answer (question worker-placement-twist) (value no))
   (not (answer (question empire-or-magic)))
   =>
   (assert (question (id empire-or-magic) (selection single)
                     (options empire magic))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-ticket-to-ride
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value low))
   (answer (question played-ticket-to-ride) (value no))
   =>
   (assert (recommendation (game ticket-to-ride))))

(defrule recommend-chicago-express
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value low))
   (answer (question played-ticket-to-ride) (value yes))
   =>
   (assert (recommendation (game chicago-express))))

(defrule recommend-steam-rails-to-riches
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value medium))
   (answer (question customizable-difficulty) (value yes))
   =>
   (assert (recommendation (game steam-rails-to-riches))))

(defrule recommend-thurn-and-taxis
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value medium))
   (answer (question customizable-difficulty) (value no))
   =>
   (assert (recommendation (game thurn-and-taxis))))

(defrule recommend-power-grid
   (answer (question most-important) (value good-mechanics))
   (answer (question route-complexity) (value heavy))
   (answer (question trains-or-infrastructure) (value infrastructure))
   =>
   (assert (recommendation (game power-grid))))

(defrule recommend-18xx-series
   (answer (question most-important) (value good-mechanics))
   (answer (question trains-or-infrastructure) (value trains))
   (answer (question stock-market) (value yes))
   =>
   (assert (recommendation (game 18xx-series))))

(defrule recommend-crayon-rails-games
   (answer (question most-important) (value good-mechanics))
   (answer (question trains-or-infrastructure) (value trains))
   (answer (question stock-market) (value no))
   =>
   (assert (recommendation (game crayon-rails-games))))

(defrule recommend-7-wonders
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-building) (value yes))
   (answer (question technology-trees) (value no))
   =>
   (assert (recommendation (game 7-wonders))))

(defrule recommend-clash-of-cultures
   (answer (question most-important) (value good-mechanics))
   (answer (question technology-trees) (value yes))
   (answer (question civilization-complexity) (value simpler))
   =>
   (assert (recommendation (game clash-of-cultures))))

(defrule recommend-sid-meiers-civilization
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-complexity) (value pretty-complex))
   (answer (question world-on-map) (value yes))
   =>
   (assert (recommendation (game sid-meiers-civilization))))

(defrule recommend-through-the-ages
   (answer (question most-important) (value good-mechanics))
   (answer (question civilization-complexity) (value pretty-complex))
   (answer (question world-on-map) (value no))
   =>
   (assert (recommendation (game through-the-ages))))

(defrule recommend-forbidden-island
   (answer (question most-important) (value good-mechanics))
   (answer (question play-mode) (value cooperative))
   (answer (question cooperative-difficulty) (value easy))
   =>
   (assert (recommendation (game forbidden-island))))

(defrule recommend-flash-point-fire-rescue
   (answer (question most-important) (value good-mechanics))
   (answer (question play-mode) (value cooperative))
   (answer (question cooperative-difficulty) (value medium))
   =>
   (assert (recommendation (game flash-point-fire-rescue))))

(defrule recommend-pandemic
   (answer (question most-important) (value good-mechanics))
   (answer (question play-mode) (value cooperative))
   (answer (question cooperative-difficulty) (value difficult))
   =>
   (assert (recommendation (game pandemic))))

(defrule recommend-ghost-stories
   (answer (question most-important) (value good-mechanics))
   (answer (question play-mode) (value cooperative))
   (answer (question cooperative-difficulty) (value very-difficult))
   =>
   (assert (recommendation (game ghost-stories))))

(defrule recommend-lost-cities
   (answer (question most-important) (value good-mechanics))
   (answer (question game-length) (value short))
   (answer (question explorer-or-builder) (value explorer))
   =>
   (assert (recommendation (game lost-cities))))

(defrule recommend-agricola-all-creatures-big-and-small
   (answer (question most-important) (value good-mechanics))
   (answer (question game-length) (value short))
   (answer (question explorer-or-builder) (value builder))
   =>
   (assert (recommendation (game agricola-all-creatures-big-and-small))))

(defrule recommend-twilight-struggle
   (answer (question most-important) (value good-mechanics))
   (answer (question game-length) (value long))
   (answer (question rewrite-history) (value yes))
   =>
   (assert (recommendation (game twilight-struggle))))

(defrule recommend-mr-jack
   (answer (question most-important) (value good-mechanics))
   (answer (question game-length) (value long))
   (answer (question rewrite-history) (value no))
   =>
   (assert (recommendation (game mr-jack))))

(defrule recommend-dominion
   (answer (question most-important) (value good-mechanics))
   (answer (question game-format) (value card-game))
   (answer (question deckbuilder) (value yes))
   =>
   (assert (recommendation (game dominion))))

(defrule recommend-st-petersburg
   (answer (question most-important) (value good-mechanics))
   (answer (question game-format) (value card-game))
   (answer (question deckbuilder) (value no))
   =>
   (assert (recommendation (game st-petersburg))))

(defrule recommend-puerto-rico
   (answer (question most-important) (value good-mechanics))
   (answer (question game-format) (value board-game))
   (answer (question development-scale) (value grand))
   =>
   (assert (recommendation (game puerto-rico))))

(defrule recommend-agricola
   (answer (question most-important) (value good-mechanics))
   (answer (question game-format) (value board-game))
   (answer (question development-scale) (value small))
   =>
   (assert (recommendation (game agricola))))

(defrule recommend-tzolkin-the-mayan-calendar
   (answer (question most-important) (value good-mechanics))
   (answer (question must-be-new) (value yes))
   (answer (question worker-placement-twist) (value yes))
   =>
   (assert (recommendation (game tzolkin-the-mayan-calendar))))

(defrule recommend-kingdom-builder
   (answer (question most-important) (value good-mechanics))
   (answer (question worker-placement-twist) (value no))
   (answer (question empire-or-magic) (value empire))
   =>
   (assert (recommendation (game kingdom-builder))))

(defrule recommend-seasons
   (answer (question most-important) (value good-mechanics))
   (answer (question worker-placement-twist) (value no))
   (answer (question empire-or-magic) (value magic))
   =>
   (assert (recommendation (game seasons))))
