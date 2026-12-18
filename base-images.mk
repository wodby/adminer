# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.4-apache := sha256:ccfb0cc4cb63a98c1dea3b9cb471490d0f4a73bb1fe7923f0b346fb57c734079
BASE_IMAGE_DIGEST_8.4-apache-r23 := sha256:e1b458ffc8e4050985e6311066cac4e5de4e7d832896c91c30ec1e8cfff8bbf3

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
