# Purpose

This is an example project intended to highlight an issue with `forge` tooling omitting gas reports for cloned contracts.

`CounterFactory` deploys an implementation and creates clones using
`ClonesWithImmutableArgs`. Each clone stores its initial number as an immutable
argument and initializes its mutable counter atomically; the implementation
cannot be initialized. `initialNumber()` is intended to be called on a clone.

Run the tests and gas report with:

```sh
forge test --gas-report
```
