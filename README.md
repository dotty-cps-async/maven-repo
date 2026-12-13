# dotty-cps-async Maven repository

A Maven repository with releases of [dotty-cps-async](https://github.com/dotty-cps-async/dotty-cps-async), served by GitHub Pages at https://dotty-cps-async.github.io/maven-repo/.

Releases are published here when they can't go to Maven Central right away (its monthly publishing limit), and to Maven Central later. The files are the same: signed with the key `A416AE2C463D254B765B2390B2A8A35B479E2EA1`, as on Maven Central.

| Version | Maven Central |
|---|---|
| 1.4.2 | later |

## Usage

sbt:
```scala
resolvers += "dotty-cps-async" at "https://dotty-cps-async.github.io/maven-repo/"
libraryDependencies += "io.github.dotty-cps-async" %% "dotty-cps-async" % "1.4.2"
```

scala-cli:
```scala
//> using repository https://dotty-cps-async.github.io/maven-repo/
//> using dep io.github.dotty-cps-async::dotty-cps-async:1.4.2
```

The repository has the same artifacts as a release on Maven Central: `dotty-cps-async` (JVM, Scala.js, Scala Native), `dotty-cps-async-logic`, `dotty-cps-async-loom`, and `dotty-cps-async-compiler-plugin` for each supported Scala version.
