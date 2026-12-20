;;; ============================================================
;;; Szablony faktow
;;; ============================================================

;;; Pytanie, ktore system chce zadac uzytkownikowi.
;;; id        - symbol pytania (klucz tresci w pliku resources/texts.json)
;;; selection - single (jednokrotny wybor) / multiple (wielokrotny wybor)
;;; options   - symbole mozliwych odpowiedzi
(deftemplate question
   (slot id (type SYMBOL))
   (slot selection (type SYMBOL))
   (multislot options (type SYMBOL)))

;;; Odpowiedz uzytkownika na pytanie.
;;; Przy wielokrotnym wyborze powstaje osobny fakt dla kazdej wybranej opcji.
(deftemplate answer
   (slot question (type SYMBOL))
   (slot value (type SYMBOL)))

;;; Gra polecana uzytkownikowi (konkluzja).
(deftemplate recommendation
   (slot game (type SYMBOL)))
