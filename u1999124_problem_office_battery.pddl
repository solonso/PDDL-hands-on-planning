(define (problem office_delivery)

  (:domain office_domain_office)

  (:objects
    robot                                        - robot
    reception solomon_office chibuzo_office recharge_room - waypoint
    rec_desk solo_desk chib_desk                - desk
    notebook laptop pen                         - item
    solomon chibuzo                             - person
  )

  (:init
    ;; robot start
    (robot_at robot reception)
    (hand_empty robot)

    ;; Desks
    (desk_at rec_desk reception)
    (desk_at solo_desk solomon_office)
    (desk_at chib_desk chibuzo_office)

    ;; items on desks
    (item_on notebook rec_desk)
    (item_on pen chib_desk)

    ;; Solomon holds the laptop
    (has solomon laptop)

    ;; Persons
    (person_at solomon solomon_office)
    (person_at chibuzo chibuzo_office)

    ;; secharge station
    (recharge_room recharge_room)

    ;; battery level
    (= (battery_level robot) 30)

    ;; connections
    (connected reception solomon_office)
    (connected solomon_office recharge_room)
    (connected recharge_room solomon_office)
    (connected solomon_office chibuzo_office)
    (connected chibuzo_office recharge_room)

    ;; distances
    (= (distance reception solomon_office) 2)
    (= (distance solomon_office reception) 2)

    (= (distance solomon_office recharge_room) 2)
    (= (distance recharge_room solomon_office) 2)

    (= (distance solomon_office chibuzo_office) 4)
    (= (distance chibuzo_office solomon_office) 4)

    (= (distance chibuzo_office recharge_room) 5)
    (= (distance recharge_room chibuzo_office) 5)
  )

  (:goal
    (and
      (item_on notebook solo_desk)
      (item_on pen chib_desk)
      (has chibuzo laptop)
      (robot_at robot recharge_room)
    )
  )
)
