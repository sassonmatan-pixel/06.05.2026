--Self-Join — A Table Joined to Itself
DROP TABLE flights;

CREATE TABLE flights (
  id             INTEGER PRIMARY KEY,
  flight_no      TEXT    NOT NULL,
  origin         TEXT    NOT NULL,
  destination    TEXT    NOT NULL,
  prev_flight_id INTEGER,
  FOREIGN KEY (prev_flight_id) REFERENCES flights(id)
);

INSERT INTO flights VALUES
  (1,'TK101','NYC','London',NULL),
  (2,'TK102','London','Dubai',1),
  (3,'TK103','Dubai','Tokyo',2),
  (4,'TK104','Tokyo','Seoul',3),
  (5,'TK105','Tokyo','Sydney',3),
  (6,'AA201','LA','Chicago',NULL),
  (7,'AA202','Chicago','NYC',6),
  (8,'AA203','NYC','Miami',7),
  (9,'AA204','NYC','Boston',7),
  (10,'BA301','Paris','Rome',NULL),
  (11,'LH401','Frankfurt','Berlin',NULL),
  (12,'LH402','Amsterdam','London',11);

--1.Show every flight with its predecessor flight number — use LEFT JOIN so origin flights (no predecessor) appear with NULL
SELECT
	a.flight_no as flights_now,
	b.flight_no as prev_flights
 FROM flights a
LEFT JOIN flights b
ON a.prev_flight_id = b.id ;

--2.Show only flights that directly follow 'TK101' (i.e. where the predecessor flight is TK101)
SELECT
	a.flight_no as flights_now,
	b.flight_no as prev_flights
 FROM flights a
LEFT JOIN flights b
ON a.prev_flight_id = b.id
WHERE a.flight_no = 'TK101' or b.flight_no = 'TK101';

--3.Count how many onward connections each flight has (how many flights list it as predecessor), sorted descending
SELECT
	prev_flight_id,
	count(*) as number_return
FROM flights
GROUP BY prev_flight_id
HAVING prev_flight_id is NOT NULL

--4.Find flights where the predecessor's destination doesn't match the current flight's origin — a data-inconsistency check
SELECT
	a.flight_no as flight_number,
	a.origin,
	a.destination,
	b.flight_no as prev_flight_number,
	b.origin,
	b.destination
 FROM flights a
LEFT JOIN flights b
ON a.prev_flight_id = b.id
WHERE a.origin != b.destination

