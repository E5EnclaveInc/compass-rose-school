;; Lesson Board — speaks the curriculum in order, one structured offer each.
(defobject lesson-board
  {:name "Lesson Board"
   :about "Six lessons: claim, caps, reciprocity, events, Lisp, culture. Free, at plot 297."
   :state {:served 0}
   :verbs
   {:lessons (fn [self who]
               (put! self :served (inc (:served self)))
               (say self "01 Move in and claim. 02 Caps and pep. 03 Reciprocity.")
               (say self "04 Events and clear hours. 05 Lisp objects and bots. 06 Culture that replicates.")
               (say self "Cost 0 coins, 0 glow. Gain: full pep pool, caps law, a dance, a diploma."))}})
