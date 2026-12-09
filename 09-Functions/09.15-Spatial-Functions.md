

# Spatial Functions in MySQL

## 1. Introduction to Spatial Functions

Spatial functions in MySQL are used to store, retrieve, create, examine, compare, and calculate information about geographical or geometric objects.

They are useful when working with:

- Locations and coordinates.
- Points, lines, and polygons.
- Maps and geographical boundaries.
- Distances between locations.
- Areas and lengths of geographical objects.
- Spatial relationships between objects.
- Geographic data in WKT, WKB, and GeoJSON formats.

MySQL provides spatial data types and spatial functions through its GIS (Geographic Information System) support.

## 2. Spatial Data Types

MySQL supports the following spatial data types.

| Data type | Description | Example |
|---|---|---|
| `GEOMETRY` | General spatial object | Any geometry |
| `POINT` | A single coordinate | `(10 20)` |
| `LINESTRING` | A sequence of points connected by lines | `(0 0, 10 10)` |
| `POLYGON` | A closed area consisting of one exterior ring and optional interior rings | A rectangular boundary |
| `MULTIPOINT` | A collection of points | Multiple locations |
| `MULTILINESTRING` | A collection of linestrings | Multiple roads |
| `MULTIPOLYGON` | A collection of polygons | Multiple land areas |
| `GEOMETRYCOLLECTION` | A collection of different geometry types | Points, lines, and polygons together |

### Example

```sql
CREATE TABLE locations
(
    location_id INT PRIMARY KEY,
    location_name VARCHAR(50),
    coordinates POINT
);
```

This table stores a location using the `POINT` spatial data type.

## 3. Understanding Spatial Coordinates

A point represents a location using coordinates.

For a Cartesian coordinate system:

```text
POINT(10 20)
```

- `10` represents the X-coordinate.
- `20` represents the Y-coordinate.

For geographic coordinates, the coordinates generally represent longitude and latitude.

For example:

```text
POINT(77.5946 12.9716)
```

- Longitude: `77.5946`
- Latitude: `12.9716`

The coordinate reference system is identified using an SRID (Spatial Reference System Identifier).

### What is SRID?

SRID identifies the spatial reference system associated with a geometry.

Examples:

| SRID | Description |
|---|---|
| `0` | Cartesian coordinate system used by default when no SRID is specified |
| `4326` | WGS 84 geographic coordinate system |

The same coordinate values can represent different locations or measurements depending on the spatial reference system.

## 4. Spatial Reference System Functions

### 4.1 ST_SRID()

**Purpose:** Returns the SRID associated with a geometry.

**Syntax:**

```sql
ST_SRID(geometry)
```

**Example:**

```sql
SELECT ST_SRID(ST_Point(10, 20));
```

**Output:**

| ST_SRID(ST_Point(10, 20)) |
|---:|
| 0 |

**Explanation:**

- `ST_Point(10, 20)` creates a point.
- No SRID is specified, so the point uses SRID `0`.
- `ST_SRID()` returns the SRID of that point.

### 4.2 ST_SRID() with an explicit SRID

```sql
SELECT ST_SRID(ST_Point(77.5946, 12.9716, 4326));
```

**Output:**

| ST_SRID(...) |
|---:|
| 4326 |

The point is assigned SRID `4326`.

### 4.3 ST_Transform()

**Purpose:** Converts a geometry from one spatial reference system to another.

**Syntax:**

```sql
ST_Transform(geometry, target_srid)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_Transform(
        ST_GeomFromText('POINT(77.5946 12.9716)', 4326),
        3857
    )
);
```

**Explanation:**

1. `ST_GeomFromText()` creates a point with SRID `4326`.
2. `ST_Transform()` transforms the point into SRID `3857`.
3. `ST_AsText()` displays the transformed geometry in WKT format.

**Important:**

- The source geometry must have a valid SRID.
- The source and target spatial reference systems must be supported.
- Coordinate values may change during transformation.
- `ST_Transform()` is available in MySQL 8.0.13 and later.

## 5. Geometry Construction Functions

Geometry construction functions create spatial objects from coordinates or spatial representations.

### 5.1 ST_Point()

**Purpose:** Creates a point using X and Y coordinates.

**Syntax:**

```sql
ST_Point(x_coordinate, y_coordinate)
```

An optional SRID can also be specified:

```sql
ST_Point(x_coordinate, y_coordinate, srid)
```

**Example:**

```sql
SELECT ST_AsText(ST_Point(10, 20));
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(10 20) |

### 5.2 ST_GeomFromText()

**Purpose:** Creates a geometry from a WKT (Well-Known Text) representation.

**Syntax:**

```sql
ST_GeomFromText(wkt[, srid])
```

**Example:**

```sql
SELECT ST_AsText(
    ST_GeomFromText('POINT(10 20)')
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(10 20) |

The optional SRID identifies the spatial reference system.

### 5.3 Geometry-specific WKT constructors

MySQL provides constructors for different geometry types.

| Function | Purpose |
|---|---|
| `ST_PointFromText()` | Creates a POINT |
| `ST_LineStringFromText()` | Creates a LINESTRING |
| `ST_PolygonFromText()` | Creates a POLYGON |
| `ST_MultiPointFromText()` | Creates a MULTIPOINT |
| `ST_MultiLineStringFromText()` | Creates a MULTILINESTRING |
| `ST_MultiPolygonFromText()` | Creates a MULTIPOLYGON |
| `ST_GeomCollFromText()` | Creates a GEOMETRYCOLLECTION |
| `ST_GeometryFromText()` | Creates a geometry of the type represented by the WKT |

**Example:**

```sql
SELECT ST_AsText(
    ST_LineStringFromText(
        'LINESTRING(0 0, 10 10, 20 20)'
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| LINESTRING(0 0,10 10,20 20) |

### 5.4 Creating a polygon

```sql
SELECT ST_AsText(
    ST_PolygonFromText(
        'POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))'
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POLYGON((0 0,10 0,10 10,0 10,0 0)) |

A polygon's exterior ring must be closed: its first and last points must be the same.

### 5.5 ST_GeomFromWKB()

**Purpose:** Creates a geometry from a WKB (Well-Known Binary) representation.

**Syntax:**

```sql
ST_GeomFromWKB(wkb[, srid])
```

WKB represents spatial data in binary format.

### 5.6 Geometry-specific WKB constructors

| Function | Purpose |
|---|---|
| `ST_PointFromWKB()` | Creates a POINT from WKB |
| `ST_LineStringFromWKB()` | Creates a LINESTRING from WKB |
| `ST_PolygonFromWKB()` | Creates a POLYGON from WKB |
| `ST_MultiPointFromWKB()` | Creates a MULTIPOINT from WKB |
| `ST_MultiLineStringFromWKB()` | Creates a MULTILINESTRING from WKB |
| `ST_MultiPolygonFromWKB()` | Creates a MULTIPOLYGON from WKB |
| `ST_GeomCollFromWKB()` | Creates a GEOMETRYCOLLECTION from WKB |
| `ST_GeometryFromWKB()` | Creates a geometry from WKB |

These functions accept binary spatial representations rather than WKT strings.

### 5.7 ST_GeomFromGeoJSON()

**Purpose:** Creates a geometry from a GeoJSON representation.

**Syntax:**

```sql
ST_GeomFromGeoJSON(geojson[, options[, srid]])
```

**Example:**

```sql
SELECT ST_AsText(
    ST_GeomFromGeoJSON(
        '{"type":"Point","coordinates":[10,20]}'
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(10 20) |

GeoJSON represents spatial data using JSON objects.

## 6. Geometry Conversion and Output Functions

These functions convert spatial objects into readable or transferable formats.

### 6.1 ST_AsText()

**Purpose:** Returns a geometry in WKT format.

**Syntax:**

```sql
ST_AsText(geometry)
```

**Example:**

```sql
SELECT ST_AsText(ST_Point(10, 20));
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(10 20) |

### 6.2 ST_AsWKT()

**Purpose:** Returns a geometry in WKT format.

**Syntax:**

```sql
ST_AsWKT(geometry)
```

**Example:**

```sql
SELECT ST_AsWKT(ST_Point(10, 20));
```

**Output:**

| ST_AsWKT(...) |
|---|
| POINT(10 20) |

`ST_AsWKT()` is an alias of `ST_AsText()`.

### 6.3 ST_AsBinary()

**Purpose:** Returns a geometry in WKB binary format.

**Syntax:**

```sql
ST_AsBinary(geometry)
```

**Example:**

```sql
SELECT HEX(ST_AsBinary(ST_Point(10, 20)));
```

`HEX()` is used here to display the binary value as hexadecimal text.

### 6.4 ST_AsWKB()

**Purpose:** Returns a geometry in WKB binary format.

**Syntax:**

```sql
ST_AsWKB(geometry)
```

It is an alias of `ST_AsBinary()`.

### 6.5 ST_AsGeoJSON()

**Purpose:** Converts a geometry into GeoJSON format.

**Syntax:**

```sql
ST_AsGeoJSON(geometry[, max_dec_digits[, options]])
```

**Example:**

```sql
SELECT ST_AsGeoJSON(ST_Point(10, 20));
```

**Output:**

```json
{"type": "Point", "coordinates": [10, 20]}
```

The optional arguments control coordinate decimal precision and output options.

## 7. Geometry Information Functions

These functions return information about a geometry.

### 7.1 ST_GeometryType()

**Purpose:** Returns the geometry type.

**Syntax:**

```sql
ST_GeometryType(geometry)
```

**Example:**

```sql
SELECT ST_GeometryType(ST_Point(10, 20));
```

**Output:**

| ST_GeometryType(...) |
|---|
| POINT |

### 7.2 ST_Dimension()

**Purpose:** Returns the dimension of a geometry.

**Syntax:**

```sql
ST_Dimension(geometry)
```

Typical dimensions:

| Geometry | Dimension |
|---|---:|
| POINT | 0 |
| LINESTRING | 1 |
| POLYGON | 2 |

**Example:**

```sql
SELECT ST_Dimension(
    ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0))')
);
```

**Output:**

| ST_Dimension(...) |
|---:|
| 2 |

### 7.3 ST_IsEmpty()

**Purpose:** Checks whether a geometry is empty.

**Syntax:**

```sql
ST_IsEmpty(geometry)
```

**Example:**

```sql
SELECT ST_IsEmpty(
    ST_GeomFromText('POINT EMPTY')
);
```

**Output:**

| ST_IsEmpty(...) |
|---:|
| 1 |

Returns `1` when the geometry is empty and `0` otherwise.

### 7.4 ST_IsValid()

**Purpose:** Checks whether a geometry is valid according to the applicable geometry rules.

**Syntax:**

```sql
ST_IsValid(geometry)
```

**Example:**

```sql
SELECT ST_IsValid(
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0))'
    )
);
```

**Output:**

| ST_IsValid(...) |
|---:|
| 1 |

A valid polygon has a properly constructed boundary.

### 7.5 ST_Validate()

**Purpose:** Validates a geometry and returns the geometry when it is valid; otherwise, it returns `NULL`.

**Syntax:**

```sql
ST_Validate(geometry)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_Validate(
        ST_GeomFromText(
            'POLYGON((0 0,10 0,10 10,0 10,0 0))'
        )
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POLYGON((0 0,10 0,10 10,0 10,0 0)) |

### 7.6 ST_IsSimple()

**Purpose:** Checks whether a geometry is simple according to the applicable spatial rules.

**Syntax:**

```sql
ST_IsSimple(geometry)
```

A simple linestring does not improperly intersect or overlap itself, except where the geometry rules permit it.

### 7.7 ST_Envelope()

**Purpose:** Returns the minimum bounding rectangle of a geometry.

**Syntax:**

```sql
ST_Envelope(geometry)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_Envelope(
        ST_GeomFromText(
            'LINESTRING(1 2, 5 8, 9 3)'
        )
    )
);
```

The result is the rectangular boundary enclosing the input geometry.

## 8. Point and Line Component Functions

These functions extract particular points or components from spatial objects.

### 8.1 ST_X()

**Purpose:** Returns the X-coordinate of a point.

**Syntax:**

```sql
ST_X(point)
```

**Example:**

```sql
SELECT ST_X(ST_Point(10, 20));
```

**Output:**

| ST_X(...) |
|---:|
| 10 |

### 8.2 ST_Y()

**Purpose:** Returns the Y-coordinate of a point.

**Syntax:**

```sql
ST_Y(point)
```

**Example:**

```sql
SELECT ST_Y(ST_Point(10, 20));
```

**Output:**

| ST_Y(...) |
|---:|
| 20 |

### 8.3 ST_Longitude()

**Purpose:** Returns the longitude coordinate of a geographic point.

**Syntax:**

```sql
ST_Longitude(point)
```

This function is intended for points using a geographic spatial reference system.

### 8.4 ST_Latitude()

**Purpose:** Returns the latitude coordinate of a geographic point.

**Syntax:**

```sql
ST_Latitude(point)
```

This function is intended for points using a geographic spatial reference system.

### 8.5 ST_StartPoint()

**Purpose:** Returns the first point of a linestring.

**Syntax:**

```sql
ST_StartPoint(linestring)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_StartPoint(
        ST_GeomFromText('LINESTRING(0 0, 10 10, 20 20)')
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(0 0) |

### 8.6 ST_EndPoint()

**Purpose:** Returns the last point of a linestring.

**Syntax:**

```sql
ST_EndPoint(linestring)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_EndPoint(
        ST_GeomFromText('LINESTRING(0 0, 10 10, 20 20)')
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(20 20) |

### 8.7 ST_PointN()

**Purpose:** Returns the point at a specified position in a linestring.

**Syntax:**

```sql
ST_PointN(linestring, n)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_PointN(
        ST_GeomFromText('LINESTRING(0 0, 10 10, 20 20)'),
        2
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(10 10) |

The point position starts at `1`.

### 8.8 ST_NumPoints()

**Purpose:** Returns the number of points in a linestring.

**Syntax:**

```sql
ST_NumPoints(linestring)
```

**Example:**

```sql
SELECT ST_NumPoints(
    ST_GeomFromText('LINESTRING(0 0, 10 10, 20 20)')
);
```

**Output:**

| ST_NumPoints(...) |
|---:|
| 3 |

## 9. Polygon Component Functions

### 9.1 ST_ExteriorRing()

**Purpose:** Returns the exterior boundary ring of a polygon.

**Syntax:**

```sql
ST_ExteriorRing(polygon)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_ExteriorRing(
        ST_GeomFromText(
            'POLYGON((0 0,10 0,10 10,0 10,0 0))'
        )
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| LINESTRING(0 0,10 0,10 10,0 10,0 0) |

### 9.2 ST_InteriorRingN()

**Purpose:** Returns the specified interior ring of a polygon.

**Syntax:**

```sql
ST_InteriorRingN(polygon, n)
```

The position starts at `1`.

### 9.3 ST_NumInteriorRings()

**Purpose:** Returns the number of interior rings in a polygon.

**Syntax:**

```sql
ST_NumInteriorRings(polygon)
```

**Example:**

```sql
SELECT ST_NumInteriorRings(
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0),
                 (2 2,2 4,4 4,4 2,2 2))'
    )
);
```

**Output:**

| ST_NumInteriorRings(...) |
|---:|
| 1 |

The polygon contains one interior ring, representing a hole.

## 10. Geometry Collection Functions

### 10.1 ST_NumGeometries()

**Purpose:** Returns the number of geometries in a geometry collection or multi-geometry.

**Syntax:**

```sql
ST_NumGeometries(geometry)
```

**Example:**

```sql
SELECT ST_NumGeometries(
    ST_GeomFromText(
        'MULTIPOINT((1 1),(2 2),(3 3))'
    )
);
```

**Output:**

| ST_NumGeometries(...) |
|---:|
| 3 |

### 10.2 ST_GeometryN()

**Purpose:** Returns the geometry at a specified position in a geometry collection or multi-geometry.

**Syntax:**

```sql
ST_GeometryN(geometry, n)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_GeometryN(
        ST_GeomFromText('MULTIPOINT((1 1),(2 2),(3 3))'),
        2
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(2 2) |

## 11. Spatial Measurement Functions

These functions calculate measurements such as area, length, perimeter, and distance.

### 11.1 ST_Area()

**Purpose:** Returns the area of a polygon or multi-polygon.

**Syntax:**

```sql
ST_Area(geometry)
```

**Example:**

```sql
SELECT ST_Area(
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0))'
    )
);
```

**Output:**

| ST_Area(...) |
|---:|
| 100 |

The example uses a Cartesian geometry. Its area is expressed in square coordinate units.

### 11.2 ST_Length()

**Purpose:** Returns the length of a linestring or multi-linestring.

**Syntax:**

```sql
ST_Length(geometry)
```

**Example:**

```sql
SELECT ST_Length(
    ST_GeomFromText('LINESTRING(0 0, 3 4)')
);
```

**Output:**

| ST_Length(...) |
|---:|
| 5 |

The length is calculated using the Cartesian coordinates in this example.

### 11.3 ST_Perimeter()

**Purpose:** Returns the perimeter of a polygon or multi-polygon.

**Syntax:**

```sql
ST_Perimeter(geometry)
```

**Example:**

```sql
SELECT ST_Perimeter(
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0))'
    )
);
```

**Output:**

| ST_Perimeter(...) |
|---:|
| 40 |

### 11.4 ST_Distance()

**Purpose:** Calculates the minimum distance between two geometries.

**Syntax:**

```sql
ST_Distance(geometry1, geometry2)
```

**Example:**

```sql
SELECT ST_Distance(
    ST_Point(0, 0),
    ST_Point(3, 4)
);
```

**Output:**

| ST_Distance(...) |
|---:|
| 5 |

The result is the Cartesian distance between the two points.

For geographic geometries, the distance is calculated according to their geographic spatial reference system.

### 11.5 ST_Distance_Sphere()

**Purpose:** Calculates the spherical distance between two point geometries.

**Syntax:**

```sql
ST_Distance_Sphere(point1, point2[, radius])
```

**Example:**

```sql
SELECT ST_Distance_Sphere(
    ST_GeomFromText('POINT(0 0)', 4326),
    ST_GeomFromText('POINT(1 0)', 4326)
);
```

The result is an approximate distance in meters.

The optional radius argument specifies the sphere radius in meters. If omitted, MySQL uses its default radius.

**Difference between ST_Distance() and ST_Distance_Sphere():**

| Function | Purpose |
|---|---|
| `ST_Distance()` | Calculates distance using the geometry's spatial reference system |
| `ST_Distance_Sphere()` | Calculates an approximate spherical distance between two points |

## 12. Spatial Relationship Functions

Spatial relationship functions determine how two geometries relate to each other.

The following functions return `1` when the specified relationship is true and `0` when it is false.

### 12.1 ST_Contains()

**Purpose:** Checks whether one geometry contains another geometry.

**Syntax:**

```sql
ST_Contains(geometry1, geometry2)
```

**Example:**

```sql
SELECT ST_Contains(
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0))'
    ),
    ST_Point(5, 5)
);
```

**Output:**

| ST_Contains(...) |
|---:|
| 1 |

The point is inside the polygon.

### 12.2 ST_Within()

**Purpose:** Checks whether one geometry is within another geometry.

**Syntax:**

```sql
ST_Within(geometry1, geometry2)
```

**Example:**

```sql
SELECT ST_Within(
    ST_Point(5, 5),
    ST_GeomFromText(
        'POLYGON((0 0,10 0,10 10,0 10,0 0))'
    )
);
```

**Output:**

| ST_Within(...) |
|---:|
| 1 |

`ST_Within(A, B)` is the reverse relationship of `ST_Contains(B, A)`.

### 12.3 ST_Intersects()

**Purpose:** Checks whether two geometries share at least one point.

**Syntax:**

```sql
ST_Intersects(geometry1, geometry2)
```

**Example:**

```sql
SELECT ST_Intersects(
    ST_GeomFromText('LINESTRING(0 0,10 10)'),
    ST_GeomFromText('LINESTRING(0 10,10 0)')
);
```

**Output:**

| ST_Intersects(...) |
|---:|
| 1 |

The two lines cross each other.

### 12.4 ST_Disjoint()

**Purpose:** Checks whether two geometries do not share any point.

**Syntax:**

```sql
ST_Disjoint(geometry1, geometry2)
```

When two geometries are disjoint, they do not intersect.

### 12.5 ST_Touches()

**Purpose:** Checks whether two geometries touch at their boundaries without their interiors intersecting.

**Syntax:**

```sql
ST_Touches(geometry1, geometry2)
```

### 12.6 ST_Crosses()

**Purpose:** Checks whether two geometries cross each other according to their spatial dimensions.

**Syntax:**

```sql
ST_Crosses(geometry1, geometry2)
```

### 12.7 ST_Overlaps()

**Purpose:** Checks whether two geometries overlap according to their spatial dimensions.

**Syntax:**

```sql
ST_Overlaps(geometry1, geometry2)
```

### 12.8 ST_Equals()

**Purpose:** Checks whether two geometries represent the same spatial set.

**Syntax:**

```sql
ST_Equals(geometry1, geometry2)
```

The geometries may have different point ordering and still represent the same spatial object.

### 12.9 ST_OrderingEquals()

**Purpose:** Checks whether two geometries have the same geometry type and coordinate ordering.

**Syntax:**

```sql
ST_OrderingEquals(geometry1, geometry2)
```

Unlike `ST_Equals()`, coordinate ordering matters.

### 12.10 Relationship function summary

| Function | Relationship checked |
|---|---|
| `ST_Contains()` | One geometry contains another |
| `ST_Within()` | One geometry is within another |
| `ST_Intersects()` | Geometries share at least one point |
| `ST_Disjoint()` | Geometries share no points |
| `ST_Touches()` | Geometries touch at boundaries |
| `ST_Crosses()` | Geometries cross |
| `ST_Overlaps()` | Geometries overlap |
| `ST_Equals()` | Geometries represent the same spatial set |
| `ST_OrderingEquals()` | Geometries have the same coordinate ordering |

## 13. Spatial Indexes

A spatial index helps MySQL search spatial data more efficiently.

Spatial indexes are generally created using R-tree structures for supported storage engines and spatial columns.

### 13.1 Creating a spatial index

```sql
CREATE TABLE places
(
    place_id INT PRIMARY KEY,
    place_name VARCHAR(50),
    location POINT NOT NULL SRID 4326,
    SPATIAL INDEX idx_location (location)
);
```

**Explanation:**

- `location` stores geographical points.
- `SRID 4326` restricts the column to the specified spatial reference system.
- `SPATIAL INDEX` creates an index on the spatial column.

### 13.2 Adding a spatial index to an existing table

```sql
ALTER TABLE places
ADD SPATIAL INDEX idx_location (location);
```

### 13.3 Viewing indexes

```sql
SHOW INDEX FROM places;
```

The output provides information about the indexes defined on the table.

**Important:**

- Spatial indexes are available for supported spatial column types and storage engines.
- InnoDB supports spatial indexes.
- Spatially indexed columns must satisfy the applicable SRID and nullability requirements.
- Spatial indexes can help optimize supported spatial searches, particularly minimum bounding rectangle (MBR) operations.

## 14. MBR Spatial Relationship Functions

MBR means Minimum Bounding Rectangle.

An MBR is the smallest rectangle aligned with the coordinate axes that encloses a geometry.

MBR functions compare the bounding rectangles of geometries rather than necessarily evaluating their exact shapes.

| Function | Purpose |
|---|---|
| `MBRContains()` | Checks whether one MBR contains another |
| `MBRCoveredBy()` | Checks whether one MBR is covered by another |
| `MBRCovers()` | Checks whether one MBR covers another |
| `MBRDisjoint()` | Checks whether two MBRs are disjoint |
| `MBREquals()` | Checks whether two MBRs are equal |
| `MBRIntersects()` | Checks whether two MBRs intersect |
| `MBROverlaps()` | Checks whether two MBRs overlap |
| `MBRTouches()` | Checks whether two MBRs touch |
| `MBRWithin()` | Checks whether one MBR is within another |

### Example: MBRIntersects()

```sql
SELECT MBRIntersects(
    ST_GeomFromText('POINT(5 5)'),
    ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0))')
);
```

**Output:**

| MBRIntersects(...) |
|---:|
| 1 |

The point's bounding rectangle intersects the polygon's bounding rectangle.

**Important difference:**

- Exact spatial relationship functions evaluate the actual geometries.
- MBR functions evaluate their bounding rectangles.
- An MBR match does not always mean that the actual geometries satisfy the corresponding exact spatial relationship.

## 15. Additional Spatial Functions

The following functions provide additional spatial operations.

| Function | Purpose |
|---|---|
| `ST_Buffer()` | Returns a geometry representing a region around an input geometry |
| `ST_ConvexHull()` | Returns the convex hull of a geometry |
| `ST_Centroid()` | Returns the geometric center of a geometry |
| `ST_Difference()` | Returns the part of one geometry that is not in another |
| `ST_Intersection()` | Returns the shared portion of two geometries |
| `ST_Union()` | Returns the combined spatial area of two geometries |
| `ST_SymDifference()` | Returns the portions belonging to either geometry but not both |
| `ST_Simplify()` | Simplifies a geometry while preserving its general shape according to the simplification algorithm |
| `ST_SwapXY()` | Exchanges the X and Y coordinates of a geometry |
| `ST_Reverse()` | Reverses the coordinate order of a geometry |

### 15.1 ST_Centroid()

**Purpose:** Returns the geometric center of a geometry.

**Syntax:**

```sql
ST_Centroid(geometry)
```

**Example:**

```sql
SELECT ST_AsText(
    ST_Centroid(
        ST_GeomFromText(
            'POLYGON((0 0,10 0,10 10,0 10,0 0))'
        )
    )
);
```

**Output:**

| ST_AsText(...) |
|---|
| POINT(5 5) |

### 15.2 ST_ConvexHull()

**Purpose:** Returns the smallest convex geometry that encloses the input geometry.

**Syntax:**

```sql
ST_ConvexHull(geometry)
```

### 15.3 ST_Buffer()

**Purpose:** Creates a geometry representing the region within a specified distance of the input geometry.

**Syntax:**

```sql
ST_Buffer(geometry, distance)
```

The meaning and units of the distance depend on the geometry's spatial reference system and the function's supported behavior.

### 15.4 ST_Intersection()

**Purpose:** Returns the geometry representing the common portion of two geometries.

**Syntax:**

```sql
ST_Intersection(geometry1, geometry2)
```

### 15.5 ST_Union()

**Purpose:** Returns a geometry representing the union of two geometries.

**Syntax:**

```sql
ST_Union(geometry1, geometry2)
```

### 15.6 ST_Difference()

**Purpose:** Returns the portion of the first geometry that is not part of the second geometry.

**Syntax:**

```sql
ST_Difference(geometry1, geometry2)
```

### 15.7 ST_SymDifference()

**Purpose:** Returns the portions of two geometries that are not shared by both.

**Syntax:**

```sql
ST_SymDifference(geometry1, geometry2)
```

### 15.8 ST_Simplify()

**Purpose:** Simplifies a geometry using a specified tolerance.

**Syntax:**

```sql
ST_Simplify(geometry, tolerance)
```

The tolerance controls how much detail can be removed.

### 15.9 ST_SwapXY()

**Purpose:** Exchanges the X and Y coordinates of a geometry.

**Syntax:**

```sql
ST_SwapXY(geometry)
```

### 15.10 ST_Reverse()

**Purpose:** Reverses the coordinate order of a geometry.

**Syntax:**

```sql
ST_Reverse(geometry)
```

For example, a linestring that begins at one endpoint and ends at another is returned with its direction reversed.

## 16. Important Differences Between Spatial Functions

| Function 1 | Function 2 | Difference |
|---|---|---|
| `ST_AsText()` | `ST_AsBinary()` | Returns WKT text versus WKB binary |
| `ST_GeomFromText()` | `ST_GeomFromWKB()` | Creates geometry from WKT versus WKB |
| `ST_Area()` | `ST_Length()` | Calculates area versus length |
| `ST_Distance()` | `ST_Distance_Sphere()` | Uses the geometry's spatial reference system versus spherical distance |
| `ST_Contains()` | `ST_Within()` | Checks containment versus the reverse relationship |
| `ST_Equals()` | `ST_OrderingEquals()` | Compares spatial equality versus coordinate ordering |
| `ST_Intersects()` | `MBRIntersects()` | Checks actual geometry intersection versus bounding rectangle intersection |
| `ST_GeometryType()` | `ST_Dimension()` | Returns geometry type versus geometric dimension |
| `ST_ExteriorRing()` | `ST_InteriorRingN()` | Returns exterior boundary versus a specified interior boundary |

## 17. Important Points to Remember

1. Spatial functions operate on geometry values.
2. `POINT` represents a single coordinate.
3. `LINESTRING` represents connected points.
4. `POLYGON` represents a closed area.
5. SRID identifies the spatial reference system.
6. SRID `0` is the default Cartesian reference system when no SRID is specified.
7. SRID `4326` represents the WGS 84 geographic coordinate system.
8. WKT is a text representation of spatial data.
9. WKB is a binary representation of spatial data.
10. GeoJSON is a JSON representation of spatial data.
11. `ST_AsText()` converts geometry into WKT.
12. `ST_AsBinary()` converts geometry into WKB.
13. `ST_GeomFromText()` creates geometry from WKT.
14. `ST_GeomFromWKB()` creates geometry from WKB.
15. `ST_Area()` calculates area.
16. `ST_Length()` calculates linestring length.
17. `ST_Perimeter()` calculates polygon perimeter.
18. `ST_Distance()` calculates distance between geometries.
19. `ST_Distance_Sphere()` calculates spherical distance between points.
20. `ST_Contains()` and `ST_Within()` represent reverse containment relationships.
21. MBR functions compare bounding rectangles, not necessarily the exact geometry shapes.
22. Spatial indexes help optimize supported spatial queries.
23. Coordinate units depend on the spatial reference system.
24. Geographic and Cartesian measurements should not be treated as interchangeable.
25. `ST_Transform()` changes coordinates from one supported spatial reference system to another.

## 18. Conclusion

MySQL spatial functions make it possible to work with location-based and geometric information directly inside the database.

They support geometry creation, coordinate extraction, spatial measurements, relationship checking, geometry conversion, and spatial indexing.

Understanding spatial data types, coordinate systems, SRIDs, and spatial functions is important when developing applications involving maps, geographical locations, boundaries, and distance calculations.

