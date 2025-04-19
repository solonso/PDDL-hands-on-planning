(define (problem task2_multi_persons)
  (:domain office_domain_simple)

  (:objects
    r1 - robot

    wp1 wp2 wp3 - waypoint

    table1 table2 - table

    cup1 cup2 - cup

    person1 person2 - person
  )

  (:init
    ; robot start
    (robot_at r1 wp1)

    ; table positions
    (table_at table1 wp1)
    (table_at table2 wp2)

    ; person positions
    (person_at person1 wp2)
    (person_at person2 wp3)

    ; cup1 starts on table1
    (cup_at cup1 table1)

    ; cup2 is held by person1
    (has person1 cup2)

    ; robot starts empty
    (hand_empty r1)

    ; waypoint distances
    (= (distance wp1 wp2) 4)
    (= (distance wp2 wp1) 4)
    (= (distance wp2 wp3) 5)
    (= (distance wp3 wp2) 5)
    (= (distance wp1 wp3) 7)
    (= (distance wp3 wp1) 7)
  )

  (:goal
    (and
      ; cup1 has been moved to table2
      (cup_at cup1 table2)

      ; ; cup2 is now with person2
      (has person2 cup2)

      ; ; robot ends up at wp3 (optional, for completeness)
      (robot_at r1 wp3)
    )
  )
)
