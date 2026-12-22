@Library('zdt-ci-tools') _

runPipeline([
    registry:    'public.ecr.aws/zero-downtime',
    needBuilder: true,
    buildOnly:   ['Cargo\\..*', 'src/.*', 'Dockerfile', 'deny\\.toml', '\\.justfile', '\\.env', '\\.ci/.*'],
    notify:      [tag: 'ci'],
    stages: [
        'prepare', 'updateLock', 'setVersion', 'lint', 'build', 'test',
        'buildContainer', 'scanContainer', 'pushContainer', 'cleanContainer',
    ],
])
