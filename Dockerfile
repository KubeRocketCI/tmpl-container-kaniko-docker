FROM public.ecr.aws/docker/library/alpine:3.23

# The wget package is deliberately not version-pinned: Alpine removes old package
# revisions from its repositories, so an exact pin breaks the build over time.
# hadolint ignore=DL3018
RUN apk add --no-cache wget
