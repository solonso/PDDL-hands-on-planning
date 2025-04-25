;; deliverables/office_domain_simple_fixed.pddl
(define (domain office_domain_simples)

  (:requirements :strips :typing :fluents :durative-actions :numeric-fluents)

  (:types
    robot
    waypoint
    cup
    table
    person
  )

  (:predicates
    (robot_at   ?r - robot   ?w - waypoint)
    (person_at  ?p - person  ?w - waypoint)
    (table_at   ?t - table   ?w - waypoint)
    (cup_at     ?c - cup     ?t - table)
    (has        ?p - person  ?c - cup)
    (holding    ?r - robot   ?c - cup)
    (hand_empty ?r - robot)
    (recharge_station ?w - waypoint)
    (connected ?wp0 ?wp1 - waypoint)
  )

  (:functions
    (battery_level ?r - robot)
    (distance ?wp1 ?wp2 - waypoint)
  )

  (:durative-action move
    :parameters (?r - robot ?from ?to - waypoint)
    :duration   (= ?duration (distance ?from ?to))
    :condition  (and
                  (at start (robot_at ?r ?from))
                  (at start (connected ?from ?to))
                  ; (at start (>= (battery_level ?r) (distance ?from ?to))))
                  (at start (>= (battery_level ?r) 20)))
    :effect     (and
                  (at start (not (robot_at ?r ?from)))
                  (at end   (robot_at ?r ?to))
                  ; (at end   (decrease (battery_level ?r) (distance ?from ?to))))
                  (at end   (decrease (battery_level ?r) 15)))
  )


  (:durative-action recharge
    :parameters (?r - robot ?w - waypoint)
    :duration (= ?duration 10)
    :condition (and
      (at start (robot_at ?r ?w))
      (at start (recharge_station ?w))
    )
    :effect (at end (increase (battery_level ?r) 100))
  )

  (:durative-action pick
    :parameters (?r - robot ?c - cup ?t - table ?w - waypoint)
    :duration    (= ?duration 5)
    :condition   (and
                    (at start (robot_at   ?r ?w))
                    (at start (table_at   ?t ?w))
                    (at start (cup_at     ?c ?t))
                    (at start (hand_empty ?r))
                 )
    :effect      (and
                    (at start (not (cup_at     ?c ?t)))
                    (at start (not (hand_empty ?r)))
                    (at end   (holding ?r ?c))
                 )
  )

  (:durative-action place
    :parameters (?r - robot ?c - cup ?t - table ?w - waypoint)
    :duration    (= ?duration 5)
    :condition   (and
                    (at start (robot_at ?r ?w))
                    (at start (table_at ?t ?w))
                    (at start (holding   ?r ?c))
                 )
    :effect      (and
                    ;; at end it truly “drops” the cup
                    (at end (not     (holding    ?r ?c)))
                    (at end (cup_at   ?c ?t))
                    (at end (hand_empty ?r))
                 )
  )

  (:durative-action take
    :parameters (?r - robot ?c - cup ?p - person ?w - waypoint)
    :duration    (= ?duration 5)
    :condition   (and
                    (at start (robot_at   ?r ?w))
                    (at start (person_at  ?p ?w))
                    (at start (has        ?p ?c))
                    (at start (hand_empty ?r))
                 )
    :effect      (and
                    (at start (not (has        ?p ?c)))
                    (at start (not (hand_empty ?r)))
                    (at end   (holding     ?r ?c))
                 )
  )

  (:durative-action give
    :parameters (?r - robot ?c - cup ?p - person ?w - waypoint)
    :duration    (= ?duration 5)
    :condition   (and
                    (at start (robot_at   ?r ?w))
                    (at start (person_at  ?p ?w))
                    (at start (holding    ?r ?c))
                 )
    :effect      (and
                    (at start (not (holding    ?r ?c)))
                    (at end   (has        ?p ?c))
                    (at end   (hand_empty ?r))
                 )
  )
)


; (define (domain office_domain_office)

;   (:requirements :strips :typing :fluents :durative-actions :numeric-fluents)

;   (:types
;     robot
;     waypoint
;     item
;     desk
;     person
;   )

;   (:predicates
;     (robot_at   ?r - robot   ?w - waypoint)
;     (person_at  ?p - person  ?w - waypoint)
;     (desk_at    ?d - desk    ?w - waypoint)
;     (item_on    ?i - item    ?d - desk)
;     (has        ?p - person  ?i - item)
;     (holding    ?r - robot   ?i - item)
;     (hand_empty ?r - robot)
;     (recharge_room ?w - waypoint)
;     (connected  ?wp0 ?wp1 - waypoint)
;   )

;   (:functions
;     (battery_level ?r - robot)
;     (distance ?wp1 ?wp2 - waypoint)
;   )

;   (:durative-action move
;     :parameters (?r - robot ?from ?to - waypoint)
;     :duration (= ?duration (distance ?from ?to))
;     :condition (and
;                   (at start (robot_at ?r ?from))
;                   (at start (connected ?from ?to))
;                   (at start (>= (battery_level ?r) 15)))
;     :effect (and
;               (at start (not (robot_at ?r ?from)))
;               (at end (robot_at ?r ?to))
;               (at end (decrease (battery_level ?r) 10)))
;   )

;   (:durative-action recharge
;     :parameters (?r - robot ?w - waypoint)
;     :duration (= ?duration 10)
;     :condition (and
;                   (at start (robot_at ?r ?w))
;                   (at start (recharge_room ?w)))
;     :effect (at end (increase (battery_level ?r) 100))
;   )

;   (:durative-action pick
;     :parameters (?r - robot ?i - item ?d - desk ?w - waypoint)
;     :duration (= ?duration 5)
;     :condition (and
;                   (at start (robot_at ?r ?w))
;                   (at start (desk_at ?d ?w))
;                   (at start (item_on ?i ?d))
;                   (at start (hand_empty ?r)))
;     :effect (and
;               (at start (not (item_on ?i ?d)))
;               (at start (not (hand_empty ?r)))
;               (at end (holding ?r ?i)))
;   )

;   (:durative-action place
;     :parameters (?r - robot ?i - item ?d - desk ?w - waypoint)
;     :duration (= ?duration 5)
;     :condition (and
;                   (at start (robot_at ?r ?w))
;                   (at start (desk_at ?d ?w))
;                   (at start (holding ?r ?i)))
;     :effect (and
;               (at end (not (holding ?r ?i)))
;               (at end (item_on ?i ?d))
;               (at end (hand_empty ?r)))
;   )

;   ; (:durative-action take
;   ;   :parameters (?r - robot ?i - item ?p - person ?w - waypoint)
;   ;   :duration (= ?duration 5)
;   ;   :condition (and
;   ;                 (at start (robot_at ?r ?w))
;   ;                 (at start (person_at ?p ?w))
;   ;                 (at start (has ?p ?i))
;   ;                 (at start (hand_empty ?r)))
;   ;   :effect (and
;   ;             (at start (not (has ?p ?i)))
;   ;             (at start (not (hand_empty ?r)))
;   ;             (at end (holding ?r ?i)))
;   ; )

;   (:durative-action take
;   :parameters (?r - robot ?i - item ?p - person ?w - waypoint)
;   :duration (= ?duration 5)
;   :condition (and
;     (at start (robot_at ?r ?w))
;     (at start (person_at ?p ?w))
;     (at start (has ?p ?i))
;     (at start (hand_empty ?r))
;     (at start (>= (battery_level ?r) 30)))  ;; <-- new condition
;   :effect (and
;     (at start (not (has ?p ?i)))
;     (at start (not (hand_empty ?r)))
;     (at end (holding ?r ?i)))
; )


;   (:durative-action give
;     :parameters (?r - robot ?i - item ?p - person ?w - waypoint)
;     :duration (= ?duration 5)
;     :condition (and
;                   (at start (robot_at ?r ?w))
;                   (at start (person_at ?p ?w))
;                   (at start (holding ?r ?i)))
;     :effect (and
;               (at start (not (holding ?r ?i)))
;               (at end (has ?p ?i))
;               (at end (hand_empty ?r)))
;   )

; )
