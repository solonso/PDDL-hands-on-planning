PDDL Hands-on Planning

PDDL domain and problem definitions for robotic task planning in office environments.

Contents

Domain Files

- domain.pddl: Basic office domain with navigation and manipulation actions. Defines robot, waypoint, cup, table, and person types. Actions include move, pick, place, take, and give.

- domain_with_battery.pddl: Extended domain with battery management. Adds recharge stations, battery level tracking, and connected waypoint constraints. Movement actions consume battery and require sufficient charge.

Problem Files

- robot.pddl: Multi-person task requiring cup relocation and handover operations across waypoints.

- problem_with_battery.pddl: Battery-constrained delivery scenario. Includes recharge station at wp1, initial battery level of 40, and goal state requiring cup placement and person handovers.

Planners

- Metric-FF: Fast-forward planner executable (64-bit Linux).

- popf: Partial-Order Planning Forward executable (32-bit Linux).

Domain Specifications

Basic Domain (domain.pddl)

Types: robot, waypoint, cup, table, person

Predicates:
- robot_at: Robot location at waypoint
- person_at: Person location at waypoint
- table_at: Table location at waypoint
- cup_at: Cup placement on table
- has: Person possession of cup
- holding: Robot grasping cup
- hand_empty: Robot manipulator state

Functions:
- distance: Travel distance between waypoints

Actions:
- move(?r, ?from, ?to): Duration equals distance. Moves robot between waypoints.
- pick(?r, ?c, ?t, ?w): Duration 5. Picks cup from table at waypoint.
- place(?r, ?c, ?t, ?w): Duration 5. Places cup on table at waypoint.
- take(?r, ?c, ?p, ?w): Duration 5. Takes cup from person at waypoint.
- give(?r, ?c, ?p, ?w): Duration 5. Gives cup to person at waypoint.

Extended Domain (domain_with_battery.pddl)

Additional predicates:
- recharge_station: Waypoint with charging capability
- connected: Waypoint connectivity constraint

Additional functions:
- battery_level: Numeric robot battery state

Additional actions:
- recharge(?r, ?w): Duration 10. Increases battery by 100 at recharge station.

Modified actions:
- move: Requires connected waypoints and minimum battery level (20). Consumes 15 battery units per move.

Usage

Run planning with either planner:

./Metric-FF -o domain.pddl -f robot.pddl

./popf domain.pddl problem_with_battery.pddl

Planners output action sequences satisfying problem goals. Solutions account for durative actions, resource constraints (battery), and multi-agent interactions (robot-person handovers).
