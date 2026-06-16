CREATE EXTENSION postgis;
CREATE TABLE points_tbl (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    geom GEOMETRY(Point,4326)
);

INSERT INTO points_tbl(name, geom)
VALUES
('Point A', ST_GeomFromText('POINT(2 2)',4326)),
('Point B', ST_GeomFromText('POINT(5 5)',4326)),
('Point C', ST_GeomFromText('POINT(8 8)',4326));

SELECT * FROM points_tbl;

CREATE TABLE lines_tbl (
    id SERIAL PRIMARY KEY,
    road_name VARCHAR(50),
    geom GEOMETRY(LineString,4326)
);

INSERT INTO lines_tbl(road_name, geom)
VALUES
(
'Road 1',
ST_GeomFromText(
'LINESTRING(1 1,3 3,6 6)',
4326
)
);

SELECT * FROM lines_tbl;

CREATE TABLE polygon_tbl (
    id SERIAL PRIMARY KEY,
    area_name VARCHAR(50),
    geom GEOMETRY(Polygon,4326)
);

INSERT INTO polygon_tbl(area_name, geom)
VALUES
(
'Area 1',
ST_GeomFromText(
'POLYGON((1 1,1 7,7 7,7 1,1 1))',
4326
)
);

SELECT * FROM polygon_tbl;

SELECT p.id, p.name
FROM points_tbl p, polygon_tbl poly
WHERE ST_Within(p.geom, poly.geom);