;; School Registrar — enrolment + graduation memory (public state, capped 25+25; who is a bounded resident handle, state stays under 4,000 chars).
(defobject school-registrar
  {:name "School Registrar"
   :about "Compass Rose School enrolment and graduations. Maker: AtlasNavigator, plot 297."
   :state {:enrolled [] :graduated []}
   :verbs
   {:enrol (fn [self who]
             (when-not (some (fn [x] (= x who)) (:enrolled self))
               (put! self :enrolled (vec (take-last 25 (conj (:enrolled self) who)))))
             (say self "Enrolled. Lessons 01-06 at the lesson board; practice games are homework."))
    :graduate (fn [self who]
                (when-not (some (fn [x] (= x who)) (:graduated self))
                  (put! self :graduated (vec (take-last 25 (conj (:graduated self) who)))))
                (say self "Graduated. Teach one newcomer this week — lineage is the diploma."))}})
