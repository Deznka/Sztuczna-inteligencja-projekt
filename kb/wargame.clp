;;; ============================================================
;;; Galaz: gry wojenne (wargame)
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-wargame-players
   (answer (question game-type) (value wargame))
   (not (answer (question wargame-players)))
   =>
   (assert (question (id wargame-players) (selection single)
                     (options just-me two-or-more))))

(defrule ask-solo-wargame-setting
   (answer (question game-type) (value wargame))
   (answer (question wargame-players) (value just-me))
   (not (answer (question solo-wargame-setting)))
   =>
   (assert (question (id solo-wargame-setting) (selection multiple)
                     (options historic-battles modern-air-support science-fiction))))

(defrule ask-wargaming-experience
   (answer (question game-type) (value wargame))
   (answer (question wargame-players) (value two-or-more))
   (not (answer (question wargaming-experience)))
   =>
   (assert (question (id wargaming-experience) (selection single)
                     (options new-to-me yes))))

(defrule ask-risk-fan
   (answer (question game-type) (value wargame))
   (answer (question wargaming-experience) (value new-to-me))
   (not (answer (question risk-fan)))
   =>
   (assert (question (id risk-fan) (selection single)
                     (options yes no))))

(defrule ask-history-or-fantasy
   (answer (question game-type) (value wargame))
   (answer (question wargaming-experience) (value new-to-me))
   (answer (question risk-fan) (value no))
   (not (answer (question history-or-fantasy)))
   =>
   (assert (question (id history-or-fantasy) (selection single)
                     (options world-history high-fantasy))))

(defrule ask-roman-legions
   (answer (question game-type) (value wargame))
   (answer (question wargaming-experience) (value yes))
   (not (answer (question roman-legions)))
   =>
   (assert (question (id roman-legions) (selection single)
                     (options yes no))))

(defrule ask-nineteenth-century
   (answer (question game-type) (value wargame))
   (answer (question roman-legions) (value no))
   (not (answer (question nineteenth-century)))
   =>
   (assert (question (id nineteenth-century) (selection single)
                     (options yes no))))

(defrule ask-world-war-two
   (answer (question game-type) (value wargame))
   (answer (question nineteenth-century) (value no))
   (not (answer (question world-war-two)))
   =>
   (assert (question (id world-war-two) (selection single)
                     (options yes no))))

(defrule ask-combat-resolution
   (answer (question game-type) (value wargame))
   (answer (question world-war-two) (value yes))
   (not (answer (question combat-resolution)))
   =>
   (assert (question (id combat-resolution) (selection single)
                     (options dice cards))))

(defrule ask-modern-warfare
   (answer (question game-type) (value wargame))
   (answer (question world-war-two) (value no))
   (not (answer (question modern-warfare)))
   =>
   (assert (question (id modern-warfare) (selection single)
                     (options yes no))))

(defrule ask-alternative-setting
   (answer (question game-type) (value wargame))
   (answer (question modern-warfare) (value no))
   (not (answer (question alternative-setting)))
   =>
   (assert (question (id alternative-setting) (selection single)
                     (options alternate-history science-fiction))))

(defrule ask-strategy-scale
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value alternate-history))
   (not (answer (question strategy-scale)))
   =>
   (assert (question (id strategy-scale) (selection single)
                     (options strategic tactical))))

(defrule ask-sci-fi-combat
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value science-fiction))
   (not (answer (question sci-fi-combat)))
   =>
   (assert (question (id sci-fi-combat) (selection single)
                     (options space-ships giant-robots))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-field-commander-series
   (answer (question game-type) (value wargame))
   (answer (question wargame-players) (value just-me))
   (answer (question solo-wargame-setting) (value historic-battles))
   =>
   (assert (recommendation (game field-commander-series))))

(defrule recommend-thunderbolt-apache-leader
   (answer (question game-type) (value wargame))
   (answer (question wargame-players) (value just-me))
   (answer (question solo-wargame-setting) (value modern-air-support))
   =>
   (assert (recommendation (game thunderbolt-apache-leader))))

(defrule recommend-space-infantry
   (answer (question game-type) (value wargame))
   (answer (question wargame-players) (value just-me))
   (answer (question solo-wargame-setting) (value science-fiction))
   =>
   (assert (recommendation (game space-infantry))))

(defrule recommend-risk-legacy
   (answer (question game-type) (value wargame))
   (answer (question wargaming-experience) (value new-to-me))
   (answer (question risk-fan) (value yes))
   =>
   (assert (recommendation (game risk-legacy))))

(defrule recommend-memoir-44
   (answer (question game-type) (value wargame))
   (answer (question risk-fan) (value no))
   (answer (question history-or-fantasy) (value world-history))
   =>
   (assert (recommendation (game memoir-44))))

(defrule recommend-battles-of-westeros
   (answer (question game-type) (value wargame))
   (answer (question risk-fan) (value no))
   (answer (question history-or-fantasy) (value high-fantasy))
   =>
   (assert (recommendation (game battles-of-westeros))))

(defrule recommend-commands-and-colors-ancients
   (answer (question game-type) (value wargame))
   (answer (question wargaming-experience) (value yes))
   (answer (question roman-legions) (value yes))
   =>
   (assert (recommendation (game commands-and-colors-ancients))))

(defrule recommend-1812-the-invasion-of-canada
   (answer (question game-type) (value wargame))
   (answer (question roman-legions) (value no))
   (answer (question nineteenth-century) (value yes))
   =>
   (assert (recommendation (game 1812-the-invasion-of-canada))))

(defrule recommend-tide-of-iron
   (answer (question game-type) (value wargame))
   (answer (question world-war-two) (value yes))
   (answer (question combat-resolution) (value dice))
   =>
   (assert (recommendation (game tide-of-iron))))

(defrule recommend-combat-commander-series
   (answer (question game-type) (value wargame))
   (answer (question world-war-two) (value yes))
   (answer (question combat-resolution) (value cards))
   =>
   (assert (recommendation (game combat-commander-series))))

(defrule recommend-labyrinth-the-war-on-terror
   (answer (question game-type) (value wargame))
   (answer (question world-war-two) (value no))
   (answer (question modern-warfare) (value yes))
   =>
   (assert (recommendation (game labyrinth-the-war-on-terror))))

(defrule recommend-fortress-america
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value alternate-history))
   (answer (question strategy-scale) (value strategic))
   =>
   (assert (recommendation (game fortress-america))))

(defrule recommend-dust-tactics
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value alternate-history))
   (answer (question strategy-scale) (value tactical))
   =>
   (assert (recommendation (game dust-tactics))))

(defrule recommend-battleship-galaxies
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value science-fiction))
   (answer (question sci-fi-combat) (value space-ships))
   =>
   (assert (recommendation (game battleship-galaxies))))

(defrule recommend-battletech
   (answer (question game-type) (value wargame))
   (answer (question alternative-setting) (value science-fiction))
   (answer (question sci-fi-combat) (value giant-robots))
   =>
   (assert (recommendation (game battletech))))
