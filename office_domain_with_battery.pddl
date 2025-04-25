(define (domain office_domain_simples)

  (:requirements :strips :typing :durative-actions :numeric-fluents)

  (:types
    robot
    office
    document
    desk
    employee
  )

  (:predicates
    ;; Robot's location in an office
    (robot_at ?r - robot ?w - office)

    ;; Employee's location in an office
    (employee_at ?p - employee ?w - office)

    ;; Desk's location in an office
    (desk_at ?t - desk ?w - office)

    ;; Document placed on a desk
    (document_at ?c - document ?t - desk)

    ;; Document held by an employee
    (has ?p - employee ?c - document)

    ;; Document held by the robot
    (holding ?r - robot ?c - document)

    ;; Robot's hand is empty
    (hand_empty ?r - robot)

    ;; Office designated as a recharge station
    (recharge_station ?w - office)

    ;; Offices are connected
    (connected ?office0 ?office1 - office)
  )

  (:functions
    ;; Battery level of the robot
    (battery ?r - robot)

    ;; Distance between two offices
    (distance ?office1 ?office2 - office)
  )

  (:durative-action move
    :parameters (?r - robot ?from ?to - office)
    :duration (= ?duration (distance ?from ?to))
    :condition (and
                  ;; robot must be at starting office
                  (at start (robot_at ?r ?from))

                  ;; the two offices must be connected
                  (at start (connected ?from ?to))

                  ;; robot must have enough battery to move
                  (at start (>= (battery ?r) 20))
               )
    :effect (and
              ;; robot leaves the starting office
              (at start (not (robot_at ?r ?from)))

              ;; robot arrives at destination office
              (at end (robot_at ?r ?to))

              ;; battery decreases by a fixed amount
              (at end (decrease (battery ?r) 15))
           )
  )

  (:durative-action recharge
    :parameters (?r - robot ?w - office)
    :duration (= ?duration 10)
    :condition (and
                  ;; robot must be at a recharge station
                  (at start (robot_at ?r ?w))
                  (at start (recharge_station ?w))
               )
    :effect (at end (increase (battery ?r) 100))
  )

  (:durative-action pick
    :parameters (?r - robot ?c - document ?t - desk ?w - office)
    :duration (= ?duration 5)
    :condition (and
                  ;; robot must be at the office where the desk is
                  (at start (robot_at ?r ?w))

                  ;; desk must be located in the same office
                  (at start (desk_at ?t ?w))

                  ;; document must be on the desk
                  (at start (document_at ?c ?t))

                  ;; robot's hand must be empty
                  (at start (hand_empty ?r))
               )
    :effect (and
              ;; document is no longer on the desk
              (at start (not (document_at ?c ?t)))

              ;; robot picks the document
              (at start (not (hand_empty ?r)))
              (at end (holding ?r ?c))
           )
  )

  (:durative-action place
    :parameters (?r - robot ?c - document ?t - desk ?w - office)
    :duration (= ?duration 5)
    :condition (and
                  ;; robot must be at the office
                  (at start (robot_at ?r ?w))

                  ;; desk must be in that office
                  (at start (desk_at ?t ?w))

                  ;; robot must be holding the document
                  (at start (holding ?r ?c))
               )
    :effect (and
              ;; robot places the document on the desk
              (at end (not (holding ?r ?c)))
              (at end (document_at ?c ?t))
              (at end (hand_empty ?r))
           )
  )

  (:durative-action take
    :parameters (?r - robot ?c - document ?p - employee ?w - office)
    :duration (= ?duration 5)
    :condition (and
                  ;; robot and employee must be in the same office
                  (at start (robot_at ?r ?w))
                  (at start (employee_at ?p ?w))

                  ;; employee must have the document
                  (at start (has ?p ?c))

                  ;; robot's hand must be empty
                  (at start (hand_empty ?r))
               )
    :effect (and
              ;; robot takes the document from employee
              (at start (not (has ?p ?c)))
              (at start (not (hand_empty ?r)))
              (at end (holding ?r ?c))
           )
  )

  (:durative-action give
    :parameters (?r - robot ?c - document ?p - employee ?w - office)
    :duration (= ?duration 5)
    :condition (and
                  ;; robot and employee must be in the same office
                  (at start (robot_at ?r ?w))
                  (at start (employee_at ?p ?w))

                  ;; robot must be holding the document
                  (at start (holding ?r ?c))
               )
    :effect (and
              ;; robot gives the document to employee
              (at start (not (holding ?r ?c)))
              (at end (has ?p ?c))
              (at end (hand_empty ?r))
           )
  )
)
