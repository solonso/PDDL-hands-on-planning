
(define (problem task2_multi_persons)
  (:domain office_domain_simples)

  (:objects
    r1              - robot
    wp0 wp1 wp2 wp3 - waypoint
    table0 table1 table2 - table
    cup1 cup2       - cup
    person0 person1 person2 - person
  )

  (:init
    ;; Robot start
    (robot_at r1 wp0)
    (hand_empty r1)

    ;; Tables
    (table_at table0 wp0)
    (table_at table1 wp1)
    (table_at table2 wp2)

    ;; People
    (person_at person0 wp0)
    (person_at person1 wp1)
    (person_at person2 wp2)

    ;; Cups
    (cup_at cup1 table0)    ;; cup1 on table0 (wp0)
    (has person1 cup2)      ;; cup2 held by person1 (wp1)

    ; (recharge_station wp3)
    (recharge_station wp1)


    (= (battery_level r1) 40)  ;; Increased from 15 to 25

    ;; Connections
    (connected wp0 wp1)
    (connected wp1 wp2)
    (connected wp2 wp3)

    ;; Distances
    (= (distance wp0 wp1) 2)
    (= (distance wp1 wp2) 4)
    (= (distance wp2 wp3) 5)
    ;; Add symmetric distances if your planner requires them, e.g.:
    ;; (= (distance wp1 wp0) 2)
    ;; (= (distance wp2 wp1) 4)
    ;; (= (distance wp3 wp2) 5)
  )

  (:goal
    (and
      (cup_at cup1 table1)    ;; cup1 on table1 (wp1)
      (has person2 cup2)      ;; cup2 with person2 (wp2)
      (robot_at r1 wp3)       ;; robot ends at wp3
    )
  )
)