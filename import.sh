#!/bin/bash
# Helper script to update this from master rocket-chip.
set -ex

rm -rf rocket-chip
git clone git@github.com:chipsalliance/rocket-chip.git --depth 1

cd rocket-chip
git rev-parse HEAD > rocket-chip-revision.txt
mv rocket-chip-revision.txt ..
cd ..
rm -f src/main/scala/*.scala
cp rocket-chip/src/main/scala/util/AsyncQueue.scala src/main/scala
cp rocket-chip/src/main/scala/util/Crossing.scala src/main/scala
cp rocket-chip/src/main/scala/util/ShiftReg.scala src/main/scala
cp rocket-chip/src/main/scala/util/AsyncResetReg.scala src/main/scala
cp rocket-chip/src/main/scala/util/SynchronizerReg.scala src/main/scala
mkdir -p src/main/resources/vsrc
cp rocket-chip/src/main/resources/vsrc/AsyncResetReg.v src/main/resources/vsrc/

pushd src/main/scala
sed -i "s/package freechips.rocketchip.util/package freechips.asyncqueue/g" *
popd
rm -rf rocket-chip
