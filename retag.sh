#! /bin/sh

TAG="${TAG:-v2}"

git tag -d "${TAG}"
git push github :"${TAG}"

git tag "${TAG}" &&
git push &&
git push --tags

