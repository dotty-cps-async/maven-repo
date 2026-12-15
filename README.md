# dotty-cps-async Maven repository

A Maven repository with releases of [dotty-cps-async](https://github.com/dotty-cps-async/dotty-cps-async) and [cps-async-connect](https://github.com/dotty-cps-async/cps-async-connect), served by GitHub Pages at https://dotty-cps-async.github.io/maven-repo/.

Releases are published both here and to Maven Central, with the same files: signed with the key `A416AE2C463D254B765B2390B2A8A35B479E2EA1`. A release can be here first, when it can't go to Maven Central right away (its monthly publishing limit).

| Project | Version | Maven Central |
|---|---|---|
| dotty-cps-async | 1.4.2 | since 2026-12-15 |
| cps-async-connect | 1.4.2 | later |

## Usage

sbt:
```scala
resolvers += "dotty-cps-async" at "https://dotty-cps-async.github.io/maven-repo/"
libraryDependencies += "io.github.dotty-cps-async" %% "dotty-cps-async" % "1.4.2"
libraryDependencies += "io.github.dotty-cps-async" %% "cps-async-connect-cats-effect" % "1.4.2"
```

scala-cli:
```scala
//> using repository https://dotty-cps-async.github.io/maven-repo/
//> using dep io.github.dotty-cps-async::dotty-cps-async:1.4.2
//> using dep io.github.dotty-cps-async::cps-async-connect-cats-effect:1.4.2
```

The repository has the same artifacts as a release on Maven Central: `dotty-cps-async` (JVM, Scala.js, Scala Native), `dotty-cps-async-logic`, `dotty-cps-async-loom`, and `dotty-cps-async-compiler-plugin` for each supported Scala version.

For cps-async-connect, the modules of the release: `cps-async-connect-cats-effect` (JVM, Scala.js, Scala Native), `cps-async-connect-cats-effect-loom`, `cps-async-connect-fs2` (JVM, Scala.js, Scala Native), `cps-async-connect-monix` (JVM, Scala.js), `cps-async-connect-scalaz` (JVM, Scala.js), `cps-async-connect-zio2` (JVM, Scala.js), `cps-async-connect-zio2-loom`, `cps-async-connect-pekko-stream` and `cps-async-connect-pekko2-stream`.

## Adding a release

After `sbt +publishSigned` (with `publishTo := localStaging.value`), before or after the upload to Maven Central:
```
./add-release.sh <project>/target/sona-staging
git add io && git commit -m "<project> <version>" && git push
```
The script copies the staged files and writes `maven-metadata.xml` for each artifact. It refuses `-SNAPSHOT` versions and never replaces a file already here.
