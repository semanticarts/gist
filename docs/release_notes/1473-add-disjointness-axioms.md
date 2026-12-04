### Major Updates

- Added `owl:AllDisjointClasses` axiom including the following: `gist:Category`, `gist:Event`, `gist:GeoSpatialObject`, `gist:KnowledgeConcept`, `gist:Magnitude`, `gist:Organization`, `gist:Template`, `gist:TemporalRelation`, `gist:TimeInterval`, `gist:UnitOfMeasure`.
- Removed disjointness between `gist:Content` and `gist:PhysicalIdentifiableItem` ; some instances of `gist:ContentExpression` can also instantiate `gist:PhysicalIdentifiableItem` .
- Removed disjointess between `gist:PhysicalThing` and `gist:Template`; see example in gist of a cookie cutter, which is both a physical object and a template. 
- Moved disjointness statements on `gist:GeoPoint` and `gist:GeoLocation` up to `gist:GeoSpatialObject`.

Issue [#1473](https://github.com/semanticarts/gist/issues/1473).

#### Tips

- See [Change and Release Management](../ChangeAndReleaseManagement.md) to determine heading (Major, Minor, or Patch).
- In certain cases, multiple updates may be combined into a single note:
  - Small fixes of a similar nature, such as correcting several typos and/or revising the wording of several annotations. It is not necessary to list the individual changes.
  - Closely related changes. These should be added to the section for the most impactful change (major, minor, or patch). For example, adding an automatically-generated file and the script that generates it should be included in the same release note, in this case to the Minor Updates section.
- Bullet points are symbolized with dash rather than asterisk.
- The note begins with either a past tense verb or a noun; e.g., "Updated..." or "Modifications to...". Present tense verbs may be used in subsequent sentences or bullet points to describe the state resulting from the change. Example: "Removed class `gist:Artifact`. `gist:Content` is now a top-level class."
- Ontology and other code terms are enclosed in backticks and use the `gist:` prefix; e.g., `gist:Organization`.
- Use nested bullets or tables to organize the content of complex notes.
- Each note includes a link to the issue(s) - but not PRs - addressed. Multiple issues should be listed in ascending numeric order.
- The note does not need to explain the rationale or provide detail. That is the function of the link to the issue.
- Each note ends in a period.
- Refer to recent release notes for examples.
