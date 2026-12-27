VERSION 0.8

node:
    FROM node:26.13.1-alpine3.24
    # renovate: datasource=npm packageName=npm
    LET npm_version=12.2.3
    RUN \
        --mount type=cache,target=/root/.npm,id=npm \
        npm install -g npm@$npm_version

examples:
    BUILD +examples-1
    BUILD +examples-2
    BUILD +examples-3
    BUILD +examples-4
    BUILD +examples-5

examples-1:
    FROM alpine:3.24.4
    ARG TARGETARCH
    BUILD ./c+docker
    BUILD ./cpp+docker
    IF [ "$TARGETARCH" = "amd64" ]
        # This only works on amd64 for now.
        BUILD ./dotnet+docker
    END
    BUILD ./elixir+docker
    BUILD ./go+docker
    BUILD ./multirepo+docker

examples-2:
    BUILD ./readme/go1+all
    BUILD ./readme/go2+build
    # TODO: This example is flaky for some reason.
    # BUILD ./terraform+localstack
    BUILD ./ruby+docker
    BUILD ./ruby-on-rails+docker
    BUILD ./scala+docker
    BUILD ./clojure+docker
    BUILD ./cobol+docker
    BUILD ./rust+docker
    BUILD ./multiplatform+all
    BUILD ./multiplatform-cross-compile+build-all-platforms
    BUILD github.com/EarthBuild/hello-world:main+hello
    BUILD ./cache-command/npm+docker
    BUILD ./cache-command/mvn+docker

examples-3:
    BUILD ./python+docker
    BUILD ./bazel+run
    BUILD ./bazel+image
    BUILD ./mkdocs+build
    BUILD ./zig+docker

examples-4:
    BUILD ./grpc+test

examples-5:
    BUILD ./java+docker
    BUILD ./js+docker
    BUILD ./monorepo+all
    BUILD ./react+docker
    BUILD ./typescript-node+docker
    BUILD ./cutoff-optimization+run
    BUILD ./import+build
    BUILD ./secrets+base
    BUILD ./readme/proto+docker
    BUILD ./integration-test+integration-test

# npm-update-all helps keep all node package-lock.json files up to date.
npm-update-all:
    FROM +node
    COPY . /code
    WORKDIR /code
    FOR nodepath IN \
            cache-command/npm \
            js \
            react \
            ruby-on-rails \
            tutorial/js/part3 \
            tutorial/js/part4 \
            tutorial/js/part5/services/service-one \
            tutorial/js/part6/api \
            tutorial/js/part6/app
        RUN \
            --mount type=cache,target=/root/.npm,id=npm \
            cd $nodepath && npm update
        SAVE ARTIFACT --if-exists $nodepath/package-lock.json AS LOCAL $nodepath/package-lock.json
    END

# lint runs all lint targets.
lint:
    BUILD +lint-workflows
    BUILD +lint-renovate

# lint-workflows audits GitHub Actions workflows with zizmor (https://docs.zizmor.sh).
lint-workflows:
    FROM ghcr.io/zizmorcore/zizmor:1.33.1
    WORKDIR /audit
    COPY --dir .github .
    RUN zizmor --no-online-audits --strict-collection .github

# lint-renovate validates the Renovate configuration file.
lint-renovate:
    FROM +node
    WORKDIR /workspace
    RUN npm install -g renovate@latest
    COPY .github/renovate.json5 .github/renovate.json5
    RUN renovate-config-validator --strict .github/renovate.json5
