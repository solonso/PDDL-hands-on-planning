(define (problem office_problem)
  (:domain office_domain_simples)

  (:objects
    ;; Robot
    r1 - robot

    ;; Offices as locations
    office0 office1 office2 office3 - office

    ;; Employees working in the offices
    employee0 employee1 employee2 - employee

    ;; Documents to be transferred
    document1 document2 document3 - document

    ;; Desks placed inside offices
    desk0 desk1 desk2 - desk
  )

  (:init
    ;; Robot starts at office0 with an empty hand
    (robot_at r1 office0)
    (hand_empty r1)

    ;; Desks located in different offices
    (desk_at desk0 office0)
    (desk_at desk1 office1)
    (desk_at desk2 office2)

    ;; Employees located in different offices
    (employee_at employee0 office0)
    (employee_at employee1 office1)
    (employee_at employee2 office2)

    ;; Documents initial positions
    (document_at document1 desk0)    ;; document1 is on desk0 in office0
    (has employee1 document2)        ;; employee1 is holding document2 in office1
    (document_at document3 desk1)    ;; document3 is on desk1 in office1

    ;; Recharge station located at office2
    (recharge_station office2)

    ;; Robot battery level set initially to 45 units
    (= (battery r1) 45)

    ;; Office connections (bidirectional links)
    (connected office0 office1)
    (connected office1 office2)
    (connected office2 office3)

    ;; Distances between offices (and symmetric ones)
    (= (distance office0 office1) 1)
    (= (distance office1 office0) 1)
    (= (distance office1 office2) 5)
    (= (distance office2 office1) 5)
    (= (distance office2 office3) 9)
    (= (distance office3 office2) 9)
  )

  (:goal
    (and
      ;; employee2 must have document1
      (has employee2 document1)

      ;; document2 must be placed on desk1 (in office1)
      (document_at document2 desk1)

      ;; employee1 must receive document3
      (has employee1 document3)

      ;; robot must finally be at office3
      (robot_at r1 office3)
    )
  )
)
