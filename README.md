# BMSDataModeling

Tables and Entities required for BMS Data Modelling for airtribe

## BookMyShow: Theatre & Show Timings Database Design

### Entities & Attributes

To cleanly map a theatre to its available dates, screens, and movie shows, we need four primary entities.

| Entity | Description | Attributes |
|---|---|---|
| **Movie** | The film itself | `movie_id` (PK), `title`, `language`, `duration_minutes` |
| **Theatre** | The physical cinema building | `theatre_id` (PK), `name`, `city`, `address` |
| **Screen** | A specific auditorium inside a theatre (a theatre has multiple screens) | `screen_id` (PK), `theatre_id` (FK), `screen_name`, `capacity` |
| **MovieShow** | A screening of a movie on a particular date and time | `show_id` (PK), `movie_id` (FK), `screen_id` (FK), `show_date`, `start_time`, `end_time` |

### Normalization Check (1NF → BCNF)

| Normal Form | How it is satisfied |
|---|---|
| **1NF** | All columns contain atomic values (no comma-separated lists of showtimes). |
| **2NF** | All tables use surrogate primary keys (`_id`), so no partial dependencies exist. |
| **3NF** | All non-key attributes depend only on the primary key (e.g., `capacity` depends entirely on `screen_id`, not on `theatre_id`). |
| **BCNF** | For every non-trivial functional dependency X → Y, X is a superkey. Enforced in `movie_show` with a `UNIQUE(screen_id, show_date, start_time)` constraint — a screen cannot host two different shows at the exact same time, making this combination a candidate key. |

### Files

- **BookMyShow.sql** – DDL (table creation) + sample INSERT statements.
- **GetData.sql** – Query to fetch all shows for a given theatre on a given date.
