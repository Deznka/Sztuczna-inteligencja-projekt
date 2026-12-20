;;; ============================================================
;;; Galaz: gra z osobami, ktore nie graja w gry
;;; ============================================================

;;; ---------------- pytania ----------------

(defrule ask-playing-with-children
   (answer (question most-important) (value playing-with-non-gamers))
   (not (answer (question playing-with-children)))
   =>
   (assert (question (id playing-with-children) (selection single)
                     (options yes no))))

;;; --- dzieci ---

(defrule ask-like-animals
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value yes))
   (not (answer (question like-animals)))
   =>
   (assert (question (id like-animals) (selection single)
                     (options yes no))))

(defrule ask-attention-span
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value yes))
   (answer (question like-animals) (value yes))
   (not (answer (question attention-span)))
   =>
   (assert (question (id attention-span) (selection single)
                     (options long short))))

(defrule ask-abstract-game
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value yes))
   (answer (question like-animals) (value no))
   (not (answer (question abstract-game)))
   =>
   (assert (question (id abstract-game) (selection single)
                     (options yes no))))

(defrule ask-scared-of-insects
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-animals) (value no))
   (answer (question abstract-game) (value yes))
   (not (answer (question scared-of-insects)))
   =>
   (assert (question (id scared-of-insects) (selection single)
                     (options yes no))))

;;; --- dorosli ---

(defrule ask-hold-grudges
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value no))
   (not (answer (question hold-grudges)))
   =>
   (assert (question (id hold-grudges) (selection single)
                     (options yes no))))

(defrule ask-like-trains
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value no))
   (answer (question hold-grudges) (value yes))
   (not (answer (question like-trains)))
   =>
   (assert (question (id like-trains) (selection single)
                     (options yes no))))

(defrule ask-rolling-dice
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question hold-grudges) (value yes))
   (answer (question like-trains) (value no))
   (not (answer (question rolling-dice)))
   =>
   (assert (question (id rolling-dice) (selection single)
                     (options yes no))))

(defrule ask-negotiation
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-trains) (value no))
   (answer (question rolling-dice) (value yes))
   (not (answer (question negotiation)))
   =>
   (assert (question (id negotiation) (selection single)
                     (options yes no))))

;;; ---------------- rekomendacje ----------------

(defrule recommend-zooloretto
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-animals) (value yes))
   (answer (question attention-span) (value long))
   =>
   (assert (recommendation (game zooloretto))))

(defrule recommend-hey-thats-my-fish
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-animals) (value yes))
   (answer (question attention-span) (value short))
   =>
   (assert (recommendation (game hey-thats-my-fish))))

(defrule recommend-river-dragons
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-animals) (value no))
   (answer (question abstract-game) (value no))
   =>
   (assert (recommendation (game river-dragons))))

(defrule recommend-ingenious
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question abstract-game) (value yes))
   (answer (question scared-of-insects) (value yes))
   =>
   (assert (recommendation (game ingenious))))

(defrule recommend-hive
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question abstract-game) (value yes))
   (answer (question scared-of-insects) (value no))
   =>
   (assert (recommendation (game hive))))

(defrule recommend-survive-escape-from-atlantis
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question playing-with-children) (value no))
   (answer (question hold-grudges) (value no))
   =>
   (assert (recommendation (game survive-escape-from-atlantis))))

(defrule recommend-ticket-to-ride-for-non-gamers
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question hold-grudges) (value yes))
   (answer (question like-trains) (value yes))
   =>
   (assert (recommendation (game ticket-to-ride))))

(defrule recommend-carcassonne
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question like-trains) (value no))
   (answer (question rolling-dice) (value no))
   =>
   (assert (recommendation (game carcassonne))))

(defrule recommend-settlers-of-catan
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question rolling-dice) (value yes))
   (answer (question negotiation) (value yes))
   =>
   (assert (recommendation (game settlers-of-catan))))

(defrule recommend-stone-age
   (answer (question most-important) (value playing-with-non-gamers))
   (answer (question rolling-dice) (value yes))
   (answer (question negotiation) (value no))
   =>
   (assert (recommendation (game stone-age))))
