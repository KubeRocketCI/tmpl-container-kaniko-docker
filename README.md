# tmpl-container-kaniko-docker

KubeRocketCI template for a container image built from a single Dockerfile, for example with Kaniko in a pipeline.

The example image is Alpine with `wget` installed. Replace the `RUN` line with your own packages and add your files.

## Stack

| Component  | Version                                  |
| ---------- | ---------------------------------------- |
| Base image | `alpine:3.23` from the public ECR mirror |
| Package    | `wget` (not version-pinned, see below)   |
| Lint       | hadolint                                 |

`wget` is not pinned to an exact version because Alpine removes old package revisions from its repositories, so an exact pin stops building after a while. The `hadolint ignore=DL3018` comment documents that choice.

## Build

```bash
docker build -t tmpl-container-kaniko-docker .
docker run --rm tmpl-container-kaniko-docker wget --version
```

## License

Apache License 2.0, see [LICENSE](LICENSE).
