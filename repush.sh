#! /bin/sh


TAG="${TAG:-v2}"

git add -u &&
git commit -m "fix" || exit 1

git tag -d "${TAG}"
git push github :"${TAG}"

git tag "${TAG}" &&
git push github &&
git push --tags
