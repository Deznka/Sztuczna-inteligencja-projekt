;;; ============================================================
;;; Komunikacja z interfejsem
;;; ============================================================

;;; Pytanie, na ktore uzytkownik juz odpowiedzial, przestaje byc aktualne.
(defrule remove-answered-question
   ?q <- (question (id ?id))
   (answer (question ?id))
   =>
   (retract ?q))
