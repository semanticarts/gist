### Major Updates

- Made the following major changes to support the workflow model. Issue [#1500](https://github.com/semanticarts/gist/issues/1500):
  - Made `gist:Project` a subclass of `gist:Composite` because it has parts by definition.
  - Corrected axioms on `gist:OrderedMember`, `gist:OrderedCollection` to eliminate unwanted inferences and conform to documented best practices for OWL restrictions.
  - Added disjointness axiom between `gist:Event` and `gist:TaskTemplate`.

### Minor Updates

- Added implementation of a simple, generic workflow model to gist. Issue [#1500](https://github.com/semanticarts/gist/issues/1500). Includes the definition of four new classes and six new properties:
  - `gist:Condition`
  - `gist:EvaluationTaskTemplate`
  - `gist:WorkflowDefinition`
  - `gist:WorkflowExecution`
  - `gist:evaluates`
  - `gist:hasInput`
  - `gist:hasOutput`
  - `gist:isExecutedBy`
  - `gist:precedesDirectlyIfFalse`
  - `gist:precedesDirectlyIfTrue`
