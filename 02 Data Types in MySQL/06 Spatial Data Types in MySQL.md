# Spatial Data Types in MySQL

## 1. Introduction to Spatial Data Types

Spatial data types are used to store information about locations, shapes, positions, routes, boundaries, and geographical objects.

In MySQL, spatial data types represent geometric objects such as:

- A single geographical location.
- A road or route connecting multiple locations.
- A land area or boundary.
- Multiple locations.
- Multiple roads or routes.
- Multiple geographical areas.
- A collection of different geometric objects.

Spatial data types are useful in applications involving:

- Maps and navigation systems.
- Delivery and logistics applications.
- Location-based services.
- Geographic Information Systems (GIS).
- Real estate applications.
- Transportation systems.
- City planning and geographical analysis.

MySQL spatial data types are based on the OpenGIS geometry model.

## 2. Classification of Spatial Data Types

MySQL provides eight spatial data types.

They are divided into two categories.

### A. Single Geometry Types

1. GEOMETRY
2. POINT
3. LINESTRING
4. POLYGON

### B. Geometry Collection Types

5. MULTIPOINT
6. MULTILINESTRING
7. MULTIPOLYGON
8. GEOMETRYCOLLECTION

## 3. GEOMETRY Data Type

**Definition:**

GEOMETRY is a general spatial data type that can store a geometric value of any supported geometry type.

It can store:

- POINT
- LINESTRING
- POLYGON
- MULTIPOINT
- MULTILINESTRING
- MULTIPOLYGON
- GEOMETRYCOLLECTION

**Syntax:**

```sql
CREATE TABLE table_name (
    column_name GEOMETRY
);
```

**Example:**

```sql
CREATE TABLE locations (
    location_id INT,
    location_data GEOMETRY
);
```

The `location_data` column can store different supported geometry types.

For example, it can store a point, a line, or a polygon.

## 4. POINT Data Type

**Definition:**

POINT represents a single location in a coordinate system.

A point contains two coordinates:

- X coordinate
- Y coordinate

The X coordinate generally represents the horizontal position, and the Y coordinate represents the vertical position in a Cartesian coordinate system.

**Syntax:**

```sql
POINT
```

**Example:**

```text
POINT(10 20)
```

Here:

- X coordinate = 10
- Y coordinate = 20

**Table creation:**

```sql
CREATE TABLE places (
    place_id INT,
    place_location POINT
);
```

**Inserting a POINT value:**

```sql
INSERT INTO places
VALUES (
    1,
    ST_GeomFromText('POINT(10 20)')
);
```

**Displaying the POINT value:**

```sql
SELECT
    place_id,
    ST_AsText(place_location)
FROM places;
```

**Expected output:**

| place_id | ST_AsText(place_location) |
|---|---|
| 1 | POINT(10 20) |

`ST_GeomFromText()` converts a WKT representation into a geometry value.

`ST_AsText()` converts a geometry value into its WKT representation.

## 5. LINESTRING Data Type

**Definition:**

LINESTRING represents a sequence of connected points.

It is used to represent:

- Roads.
- Routes.
- Paths.
- Boundaries represented by connected line segments.

A LINESTRING contains two or more points.

**Syntax:**

```text
LINESTRING(x1 y1, x2 y2, x3 y3, ...)
```

**Example:**

```text
LINESTRING(10 10, 20 20, 30 10)
```

This represents a line connecting three points:

1. (10, 10)
2. (20, 20)
3. (30, 10)

**Table creation:**

```sql
CREATE TABLE routes (
    route_id INT,
    route_path LINESTRING
);
```

**Inserting a LINESTRING value:**

```sql
INSERT INTO routes
VALUES (
    1,
    ST_GeomFromText(
        'LINESTRING(10 10, 20 20, 30 10)'
    )
);
```

**Displaying the LINESTRING value:**

```sql
SELECT
    route_id,
    ST_AsText(route_path)
FROM routes;
```

**Expected output:**

| route_id | ST_AsText(route_path) |
|---|---|
| 1 | LINESTRING(10 10,20 20,30 10) |

## 6. POLYGON Data Type

**Definition:**

POLYGON represents a closed geometric area.

It is used to represent:

- Land areas.
- Building boundaries.
- Property boundaries.
- Lakes.
- Geographic regions.

A polygon consists of one exterior boundary and can contain zero or more interior boundaries.

The exterior boundary defines the outer area.

Interior boundaries represent holes inside the polygon.

A polygon ring must be closed. Its first and last points must be the same.

**Syntax:**

```text
POLYGON((x1 y1, x2 y2, x3 y3, x4 y4, x1 y1))
```

**Example:**

```text
POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))
```

The polygon has five coordinate positions, with the final position repeating the starting point.

**Table creation:**

```sql
CREATE TABLE areas (
    area_id INT,
    area_boundary POLYGON
);
```

**Inserting a POLYGON value:**

```sql
INSERT INTO areas
VALUES (
    1,
    ST_GeomFromText(
        'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))'
    )
);
```

**Displaying the POLYGON value:**

```sql
SELECT
    area_id,
    ST_AsText(area_boundary)
FROM areas;
```

**Expected output:**

| area_id | ST_AsText(area_boundary) |
|---|---|
| 1 | POLYGON((0 0,10 0,10 10,0 10,0 0)) |

### 6.1 Polygon with an Interior Ring

A polygon can contain an interior ring representing a hole.

**Example:**

```text
POLYGON(
    (0 0, 10 0, 10 10, 0 10, 0 0),
    (3 3, 7 3, 7 7, 3 7, 3 3)
)
```

- The first ring represents the exterior boundary.
- The second ring represents an interior hole.

## 7. MULTIPOINT Data Type

**Definition:**

MULTIPOINT represents multiple individual POINT values in one geometry.

It is useful when multiple locations need to be stored together.

**Example:**

```text
MULTIPOINT(10 10, 20 20, 30 30)
```

It represents three individual points:

- POINT(10 10)
- POINT(20 20)
- POINT(30 30)

**Table creation:**

```sql
CREATE TABLE multiple_locations (
    location_id INT,
    locations MULTIPOINT
);
```

**Inserting a MULTIPOINT value:**

```sql
INSERT INTO multiple_locations
VALUES (
    1,
    ST_GeomFromText(
        'MULTIPOINT(10 10, 20 20, 30 30)'
    )
);
```

**Displaying the value:**

```sql
SELECT
    location_id,
    ST_AsText(locations)
FROM multiple_locations;
```

## 8. MULTILINESTRING Data Type

**Definition:**

MULTILINESTRING represents multiple LINESTRING values in one geometry.

It is useful for representing multiple separate roads, paths, or line segments.

**Example:**

```text
MULTILINESTRING(
    (10 10, 20 20),
    (30 30, 40 40)
)
```

It contains two separate LINESTRING values.

**Table creation:**

```sql
CREATE TABLE multiple_routes (
    route_id INT,
    route_paths MULTILINESTRING
);
```

**Inserting a MULTILINESTRING value:**

```sql
INSERT INTO multiple_routes
VALUES (
    1,
    ST_GeomFromText(
        'MULTILINESTRING(
            (10 10, 20 20),
            (30 30, 40 40)
        )'
    )
);
```

**Displaying the value:**

```sql
SELECT
    route_id,
    ST_AsText(route_paths)
FROM multiple_routes;
```

## 9. MULTIPOLYGON Data Type

**Definition:**

MULTIPOLYGON represents multiple POLYGON values in one geometry.

It is useful for representing multiple separate geographical areas.

**Example:**

```text
MULTIPOLYGON(
    ((0 0, 10 0, 10 10, 0 10, 0 0)),
    ((20 20, 30 20, 30 30, 20 30, 20 20))
)
```

It contains two separate polygons.

**Table creation:**

```sql
CREATE TABLE multiple_areas (
    area_id INT,
    area_boundaries MULTIPOLYGON
);
```

**Inserting a MULTIPOLYGON value:**

```sql
INSERT INTO multiple_areas
VALUES (
    1,
    ST_GeomFromText(
        'MULTIPOLYGON(
            ((0 0, 10 0, 10 10, 0 10, 0 0)),
            ((20 20, 30 20, 30 30, 20 30, 20 20))
        )'
    )
);
```

**Displaying the value:**

```sql
SELECT
    area_id,
    ST_AsText(area_boundaries)
FROM multiple_areas;
```

## 10. GEOMETRYCOLLECTION Data Type

**Definition:**

GEOMETRYCOLLECTION represents a collection containing different supported geometry types.

It can contain:

- POINT
- LINESTRING
- POLYGON
- MULTIPOINT
- MULTILINESTRING
- MULTIPOLYGON
- Other geometry collections

Unlike MULTIPOINT, MULTILINESTRING, and MULTIPOLYGON, a GEOMETRYCOLLECTION can contain different geometry types together.

**Example:**

```text
GEOMETRYCOLLECTION(
    POINT(10 10),
    LINESTRING(20 20, 30 30),
    POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))
)
```

**Table creation:**

```sql
CREATE TABLE geometry_objects (
    object_id INT,
    object_data GEOMETRYCOLLECTION
);
```

**Inserting a GEOMETRYCOLLECTION value:**

```sql
INSERT INTO geometry_objects
VALUES (
    1,
    ST_GeomFromText(
        'GEOMETRYCOLLECTION(
            POINT(10 10),
            LINESTRING(20 20, 30 30),
            POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))
        )'
    )
);
```

**Displaying the value:**

```sql
SELECT
    object_id,
    ST_AsText(object_data)
FROM geometry_objects;
```

## 11. Difference Between All Spatial Data Types

| Data Type | Purpose | Example |
|---|---|---|
| GEOMETRY | Stores any supported geometry type | POINT, LINESTRING, POLYGON |
| POINT | Stores one location | POINT(10 20) |
| LINESTRING | Stores connected points | LINESTRING(0 0, 10 10) |
| POLYGON | Stores a closed area | POLYGON((0 0, 10 0, 10 10, 0 0)) |
| MULTIPOINT | Stores multiple points | MULTIPOINT(1 1, 2 2) |
| MULTILINESTRING | Stores multiple lines | MULTILINESTRING((0 0, 1 1), (2 2, 3 3)) |
| MULTIPOLYGON | Stores multiple polygons | MULTIPOLYGON(...) |
| GEOMETRYCOLLECTION | Stores different geometry types together | GEOMETRYCOLLECTION(POINT(...), LINESTRING(...)) |

## 12. Spatial Data Formats

MySQL supports two standard formats for representing geometry values.

1. WKT – Well-Known Text.
2. WKB – Well-Known Binary.

### 12.1 WKT – Well-Known Text

**Definition:**

WKT is a text-based format used to represent geometric objects in a readable form.

Examples:

```text
POINT(10 20)
```

```text
LINESTRING(10 10, 20 20, 30 30)
```

```text
POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))
```

WKT is useful for reading, writing, and exchanging spatial information.

### 12.2 WKB – Well-Known Binary

**Definition:**

WKB is a binary representation of geometric objects.

It is used to exchange geometry information in binary form.

Unlike WKT, WKB is not directly human-readable.

MySQL provides functions to convert between internal geometry values, WKT, and WKB.

### 12.3 Difference Between WKT and WKB

| WKT | WKB |
|---|---|
| Text-based format | Binary format |
| Human-readable | Not directly human-readable |
| Represents geometry using text | Represents geometry using binary data |
| Useful for reading and exchanging geometry | Useful for binary data exchange |

## 13. Creating Spatial Columns

Spatial columns can be created using any supported spatial data type.

**Example:**

```sql
CREATE TABLE employee_locations (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    location POINT
);
```

A spatial column can also be declared with an SRID attribute.

**Example:**

```sql
CREATE TABLE employee_locations (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    location POINT NOT NULL SRID 4326
);
```

Here:

- POINT defines the spatial data type.
- NOT NULL prevents missing geometry values.
- SRID 4326 identifies the spatial reference system.

## 14. SRID – Spatial Reference System Identifier

**Definition:**

SRID stands for Spatial Reference System Identifier.

It identifies the spatial reference system used by a geometry value.

A spatial reference system defines how coordinates represent positions on the Earth or in a coordinate space.

For example:

- SRID 0 represents MySQL's special Cartesian spatial reference system.
- SRID 4326 identifies the WGS 84 geographic coordinate reference system, commonly used with longitude and latitude.

**Example:**

```sql
CREATE TABLE world_locations (
    location_id INT PRIMARY KEY,
    location POINT NOT NULL SRID 4326
);
```

**Inserting a point with SRID 4326:**

```sql
INSERT INTO world_locations
VALUES (
    1,
    ST_GeomFromText('POINT(77.5946 12.9716)', 4326)
);
```

The example uses:

- X = longitude = 77.5946
- Y = latitude = 12.9716

For this geographic example, the coordinates represent a location in Bengaluru, India.

**Checking the SRID:**

```sql
SELECT
    ST_SRID(location)
FROM world_locations;
```

**Expected output:**

| ST_SRID(location) |
|---|
| 4326 |

### 14.1 Important SRID Rules

1. An SRID identifies the spatial reference system of a geometry.
2. A spatial column can be declared with a specific SRID.
3. An SRID-restricted column accepts geometry values with the matching SRID.
4. Inserting a geometry with a different SRID into an SRID-restricted column produces an error.
5. Spatial indexes require an appropriate SRID-restricted spatial column.
6. Coordinate order and units depend on the spatial reference system.

**Important:** Do not assume that every coordinate system uses longitude and latitude. Cartesian and geographic coordinate systems have different meanings and units.

## 15. Spatial Data Insertion and Retrieval

MySQL provides spatial functions to create and retrieve geometry values.

### 15.1 Creating Geometry from WKT

```sql
SELECT ST_GeomFromText('POINT(10 20)');
```

This creates a geometry value from WKT text.

### 15.2 Converting Geometry into WKT

```sql
SET @location = ST_GeomFromText('POINT(10 20)');

SELECT ST_AsText(@location);
```

**Expected output:**

```text
POINT(10 20)
```

### 15.3 Converting Geometry into WKB

```sql
SELECT ST_AsBinary(@location);
```

This returns the WKB representation as binary data.

### 15.4 Checking Geometry Type

```sql
SELECT ST_GeometryType(@location);
```

**Expected output:**

```text
POINT
```

### 15.5 Checking SRID

```sql
SELECT ST_SRID(@location);
```

This returns the SRID associated with the geometry value.

## 16. Spatial Indexes

**Definition:**

A spatial index is an index used to improve searches involving spatial data.

MySQL supports spatial indexes for spatial columns.

Spatial indexes can help queries that search for geometries based on their spatial relationships.

**Example:**

```sql
CREATE TABLE map_locations (
    location_id INT PRIMARY KEY,
    location POINT NOT NULL SRID 4326,
    SPATIAL INDEX idx_location (location)
);
```

Here:

- SPATIAL INDEX creates a spatial index.
- idx_location is the index name.
- location is the spatial column.

**Important requirements:**

- The spatial column must be NOT NULL.
- The spatial column must have a specific SRID.
- InnoDB supports spatial indexes.
- MyISAM also supports spatial indexes, with its documented SRID limitations.

Spatial index optimization commonly uses minimum bounding rectangles (MBRs) as an initial filtering mechanism. The exact spatial predicate and query determine whether the optimizer can use the index.

## 17. Applications of Spatial Data Types

| Application | Spatial Data Type |
|---|---|
| Store a customer's location | POINT |
| Store a road route | LINESTRING |
| Store a property boundary | POLYGON |
| Store several customer locations | MULTIPOINT |
| Store several roads | MULTILINESTRING |
| Store multiple geographical regions | MULTIPOLYGON |
| Store different geometric objects together | GEOMETRYCOLLECTION |
| Store different kinds of geometry in one column | GEOMETRY |

## 18. Important Points to Remember

1. MySQL provides eight spatial data types.
2. GEOMETRY is the general spatial data type.
3. POINT represents a single location.
4. LINESTRING represents connected points.
5. POLYGON represents a closed area.
6. MULTIPOINT represents multiple points.
7. MULTILINESTRING represents multiple lines.
8. MULTIPOLYGON represents multiple polygons.
9. GEOMETRYCOLLECTION can contain different geometry types.
10. WKT is a text-based geometry format.
11. WKB is a binary geometry format.
12. SRID identifies the spatial reference system.
13. Spatial indexes improve eligible spatial searches.
14. Spatial functions are used to create, convert, inspect, measure, and compare geometry values.

## 19. Interview Questions

**Q1. What are spatial data types in MySQL?**

Spatial data types store geometric information such as locations, routes, boundaries, and geographical regions.

**Q2. How many spatial data types does MySQL provide?**

MySQL provides eight main spatial data types.

**Q3. What is the GEOMETRY data type?**

GEOMETRY is a general spatial type that can store any supported geometry type.

**Q4. What is the difference between POINT and LINESTRING?**

POINT represents one location, whereas LINESTRING represents a sequence of connected points.

**Q5. What is the difference between POLYGON and MULTIPOLYGON?**

POLYGON represents one polygon geometry, whereas MULTIPOLYGON represents multiple polygon geometries.

**Q6. What is GEOMETRYCOLLECTION?**

It stores a collection of different supported geometry types.

**Q7. What is WKT?**

WKT stands for Well-Known Text. It represents geometry values in a readable text format.

**Q8. What is WKB?**

WKB stands for Well-Known Binary. It represents geometry values in binary format.

**Q9. What is SRID?**

SRID stands for Spatial Reference System Identifier. It identifies the coordinate reference system associated with a geometry.

**Q10. What is a spatial index?**

A spatial index is an index designed to support efficient spatial searches.

**Q11. Which function converts WKT into a geometry value?**

`ST_GeomFromText()`.

**Q12. Which function converts a geometry value into WKT?**

`ST_AsText()`.

## 20. Practice Questions

1. Create a table containing a POINT column.
2. Insert a POINT value using ST_GeomFromText().
3. Retrieve a POINT value using ST_AsText().
4. Create a table containing a LINESTRING column.
5. Insert a LINESTRING value.
6. Create a table containing a POLYGON column.
7. Insert a polygon with an exterior ring.
8. Insert a polygon with an interior ring.
9. Create a table containing a MULTIPOINT column.
10. Create a table containing a MULTILINESTRING column.
11. Create a table containing a MULTIPOLYGON column.
12. Create a table containing a GEOMETRYCOLLECTION column.
13. Retrieve the geometry type using ST_GeometryType().
14. Retrieve the SRID using ST_SRID().
15. Create a spatial column using SRID 4326.
16. Create a spatial index on a suitable POINT column.
17. Convert a geometry value into WKB.
18. Explain the difference between WKT and WKB.
19. Explain the difference between GEOMETRY and GEOMETRYCOLLECTION.
20. Explain the difference between a Cartesian and a geographic spatial reference system.

## 21. Revision Diagram

```text
SPATIAL DATA TYPES IN MYSQL
|
|-- Single Geometry Types
|   |
|   |-- GEOMETRY
|   |-- POINT
|   |-- LINESTRING
|   |-- POLYGON
|
|-- Geometry Collection Types
|   |
|   |-- MULTIPOINT
|   |-- MULTILINESTRING
|   |-- MULTIPOLYGON
|   |-- GEOMETRYCOLLECTION
|
|-- Spatial Data Formats
|   |
|   |-- WKT
|   |-- WKB
|
|-- Spatial Reference System
|   |
|   |-- SRID
|   |-- SRS
|
|-- Spatial Index
    |
    |-- SPATIAL INDEX
```

## 22. Official MySQL Documentation

Use the official MySQL 8.4 Reference Manual for additional details and version-specific behavior.

1. Spatial Data Types: https://dev.mysql.com/doc/refman/8.4/en/spatial-type-overview.html
2. OpenGIS Geometry Model: https://dev.mysql.com/doc/refman/8.4/en/opengis-geometry-model.html
3. Supported Spatial Data Formats: https://dev.mysql.com/doc/refman/8.4/en/gis-data-formats.html
4. Spatial Reference System Support: https://dev.mysql.com/doc/refman/8.4/en/spatial-reference-systems.html
5. Creating Spatial Columns: https://dev.mysql.com/doc/refman/8.4/en/creating-spatial-columns.html
6. Spatial Function Reference: https://dev.mysql.com/doc/refman/8.4/en/spatial-function-reference.html
7. Spatial Index Optimization: https://dev.mysql.com/doc/refman/8.4/en/optimizing-spatial-analysis.html

**Note:** This file introduces the spatial data types and their basic usage. Spatial construction, conversion, property, measurement, relationship, and analysis functions will be covered in detail in the dedicated MySQL functions section.
