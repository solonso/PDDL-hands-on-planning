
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
    (= (distance wp1 wp0) 2)
    (= (distance wp2 wp1) 4)
    (= (distance wp3 wp2) 5)
  )

  (:goal
    (and
      (cup_at cup1 table1)    ;; cup1 on table1 (wp1)
      (has person2 cup2)      ;; cup2 with person2 (wp2)
      (robot_at r1 wp3)       ;; robot ends at wp3
    )
  )
)

(define (problem office_delivery)

  (:domain office_domain_office)

  (:objects
    bot                     - robot
    reception solomon_office chibuzo_office recharge_room - waypoint
    rec_desk solo_desk chib_desk            - desk
    notebook laptop pen                     - item
    solomon chibuzo                         - person
  )

  (:init
    ;; robot start
    (robot_at bot reception)
    (hand_empty bot)

    ;; desks
    (desk_at rec_desk reception)
    (desk_at solo_desk solomon_office)
    (desk_at chib_desk chibuzo_office)

    ;; items initially on desks
    (item_on notebook rec_desk)
    (item_on laptop solo_desk)
    (item_on pen chib_desk)

    ;; people
    (person_at solomon solomon_office)
    (person_at chibuzo chibuzo_office)

    ;; robot battery
    (= (battery_level bot) 50)

    ;; recharge station
    (recharge_station recharge_room)

    ;; connectivity graph
    (connected reception solomon_office)
    (connected solomon_office chibuzo_office)
    (connected chibuzo_office recharge_room)

    ;; distances
    (= (distance reception solomon_office) 2)
    (= (distance solomon_office chibuzo_office) 4)
    (= (distance chibuzo_office recharge_room) 5)

    (= (distance solomon_office reception) 2)
    (= (distance chibuzo_office solomon_office) 4)
    (= (distance recharge_room chibuzo_office) 5)
  )

  (:goal
    (and
      ;; deliver notebook and pen to Solomon’s office desk
      (item_on notebook solo_desk)
      (item_on pen solo_desk)

      ;; give laptop to Chibuzo
      (has_item chibuzo laptop)

      ;; robot ends at recharge room
      (robot_at bot recharge_room)
    )
  )
)




; (define (problem office_delivery)

;   (:domain office_domain_office)

;   (:objects
;     bot                     - robot
;     reception solomon_office chibuzo_office recharge_room - waypoint
;     rec_desk solo_desk chib_desk            - desk
;     notebook laptop pen                     - item
;     solomon chibuzo                         - person
;   )

;   (:init
;     (robot_at bot reception)
;     (hand_empty bot)

;     (desk_at rec_desk reception)
;     (desk_at solo_desk solomon_office)
;     (desk_at chib_desk chibuzo_office)

;     (item_on notebook rec_desk)
;     (item_on pen chib_desk)

;     ;; Solomon holds the laptop
;     (has solomon laptop)

;     (person_at solomon solomon_office)
;     (person_at chibuzo chibuzo_office)

;     (recharge_room recharge_room)

;     ;; Start with low battery
;     (= (battery_level bot) 30)

;     ;; Connectivity
;     ; (connected reception solomon_office)
;     ; (connected solomon_office chibuzo_office)
;     ; (connected chibuzo_office recharge_room)

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;     ; (connected reception recharge_room)
;     ; (connected recharge_room solomon_office)
;     ; (connected solomon_office chibuzo_office)
;     ; (connected chibuzo_office recharge_room)
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


;     ; (= (distance reception solomon_office) 2)
;     ; (= (distance solomon_office chibuzo_office) 4)
;     ; (= (distance chibuzo_office recharge_room) 5)
;     ; (= (distance solomon_office reception) 2)
;     ; (= (distance chibuzo_office solomon_office) 4)
;     ; (= (distance recharge_room chibuzo_office) 5)

; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;    
;     ; (= (distance reception recharge_room) 2)
;     ; (= (distance recharge_room solomon_office) 2)
;     ; (= (distance solomon_office chibuzo_office) 4)
;     ; (= (distance chibuzo_office recharge_room) 5)

;     ; ;; Optional symmetric distances (recommended)
;     ; (= (distance recharge_room reception) 2)
;     ; (= (distance solomon_office recharge_room) 2)
;     ; (= (distance chibuzo_office solomon_office) 4)
;     ; (= (distance recharge_room chibuzo_office) 5)
; ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;   (connected reception solomon_office)
;   (connected solomon_office recharge_room)
;   (connected recharge_room solomon_office)
;   (connected solomon_office chibuzo_office)
;   (connected chibuzo_office recharge_room)

;   (= (distance reception solomon_office) 2)
; (= (distance solomon_office reception) 2)

; (= (distance solomon_office recharge_room) 2)
; (= (distance recharge_room solomon_office) 2)

; (= (distance solomon_office chibuzo_office) 4)
; (= (distance chibuzo_office solomon_office) 4)

; (= (distance chibuzo_office recharge_room) 5)
; (= (distance recharge_room chibuzo_office) 5)



;   )

;   (:goal
;     (and
;       (item_on notebook solo_desk)
;       (item_on pen chib_desk)
;       (has chibuzo laptop)
;       (robot_at bot recharge_room)
;     )
;   )
; )
