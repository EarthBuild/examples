module github.com/EarthBuild/examples/go-monorepo/services/two

go 1.26

require github.com/EarthBuild/examples/go-monorepo/libs/hello v0.0.0

replace github.com/EarthBuild/examples/go-monorepo/libs/hello v0.0.0 => ../../libs/hello
