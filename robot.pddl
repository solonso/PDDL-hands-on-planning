;; deliverables/task2_multi_persons_fixed.pddl
(define (problem task2_multi_persons)
  (:domain office_domain_simple)

  (:objects
    r1              - robot
    wp0 wp1 wp2 wp3  - waypoint
    table0 table1 table2 - table
    cup1 cup2       - cup
    person0 person1 person2 - person
  )

  (:init
    ;; robot start
    (robot_at r1 wp0)
    (hand_empty r1)

    ;; tables
    (table_at table0 wp0)
    (table_at table1 wp1)
    (table_at table2 wp2)

    ;; people
    (person_at person0 wp0)
    (person_at person1 wp1)
    (person_at person2 wp2)

    ;; cups
    (cup_at cup1 table0)    ;; cup1 on table0 (wp0)
    (cup_at cup2 table1)    ;; cup2 on table1 (wp1)
    (has     person1 cup2)  ;; cup2 held by person1 (wp1)

    ;; distances
    (= (distance wp0 wp1) 2)
    (= (distance wp1 wp2) 4)
    (= (distance wp2 wp3) 5)
    ;; you can add symmetric entries if your planner needs them
  )

  (:goal
    (and
      (cup_at cup1 table1)    ;; cup1 → table1 (wp1)

      (has    person2 cup2)   ;; cup2 → person2 (wp2)
      (robot_at r1 wp3)       ;; robot ends at wp
    )
  )
)
