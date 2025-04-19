(define (problem move_robot_example)
  (:domain office_domain_simple)

  (:objects
    r1 - robot
    wp1 wp2 - waypoint
    cup1 - cup
    table1 table2 - table
  )

  (:init
    (robot_at r1 wp1)
    (table_at table1 wp1)
    (table_at table2 wp2)
    (cup_at cup1 table1)
    (hand_empty r1)
    (= (distance wp1 wp2) 3)
    (= (distance wp2 wp1) 3)
  )

  (:goal
    (and
      (robot_at r1 wp2)
      (cup_at cup1 table2)
    )
  )
)
