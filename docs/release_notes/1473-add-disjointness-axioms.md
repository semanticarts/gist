### Major Updates

- Refined disjointness assertions: 
    - Added `owl:AllDisjointClasses` axiom including the following: `gist:Category`, `gist:Event`, `gist:GeoSpatialObject`, `gist:KnowledgeConcept`, `gist:Magnitude`, `gist:Organization`, `gist:Template`, `gist:TemporalRelation`, `gist:TimeInterval`, `gist:UnitOfMeasure`.
    - Removed disjointness between `gist:Content` and `gist:PhysicalIdentifiableItem`; some instances of `gist:ContentExpression` can also instantiate `gist:PhysicalIdentifiableItem`.
    - Removed disjointess between `gist:PhysicalThing` and `gist:Template`; see example in gist of a cookie cutter, which is both a physical object and a template. 
    - Moved disjointness statements on `gist:GeoPoint` and `gist:GeoLocation` up to `gist:GeoSpatialObject`.

Issue [#1473](https://github.com/semanticarts/gist/issues/1473).
