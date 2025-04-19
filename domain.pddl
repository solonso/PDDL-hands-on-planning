(define (domain office_domain_simple)

  (:requirements :strips :typing :fluents :disjunctive-preconditions :durative-actions)

  (:types
    robot
    waypoint
    cup
    table
  )

  (:predicates
    (robot_at ?r - robot ?w - waypoint)
    (cup_at ?c - cup ?t - table)
    (table_at ?t - table ?w - waypoint)
    (holding ?r - robot ?c - cup)
    (hand_empty ?r - robot)
  )

  (:functions
    (distance ?wp1 ?wp2 - waypoint)
  )

  (:durative-action move
    :parameters (?r - robot ?from ?to - waypoint)
    :duration (= ?duration 10)
    :condition (and
      (at start (robot_at ?r ?from))
    ;   (over all (robot_at ?r ?from))
    )
    :effect (and
      (at start (not (robot_at ?r ?from)))
      (at end (robot_at ?r ?to))
    )
  )
  (:durative-action pick
      :parameters (?r - robot ?c - cup ?t - table ?w - waypoint)
      :duration (= ?duration 5)
      :condition (and 
          (at start (robot_at ?r ?w))
          (at start (table_at ?t ?w))
          (at start (cup_at ?c ?t))
          (at start (hand_empty ?r))
          )
      
      :effect (and 
          (at start (not (cup_at ?c ?t)))
          (at start (not (hand_empty ?r)))
          (at end (holding ?r ?c)) 
          
      )
  )
  (:durative-action place
      :parameters (?r - robot ?c - cup ?t - table ?w - waypoint)
      :duration (= ?duration 5)
      :condition (and 
          (at start (robot_at ?r ?w))
          (at start (table_at ?t ?w))
          (at start (holding ?r ?c))
      )
      :effect (and 
          (at start (holding ?r ?c))
          (at start (not (hand_empty ?r))) 
          (at end (cup_at ?c ?t))
          (at end (hand_empty ?r))

      )
  )
  

)
