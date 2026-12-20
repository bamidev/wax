#!/usr/bin/env bash
set -ex
rm -rf wax ./*.lock
nix develop . $@ --command build-dev
dropdb odoo
createdb odoo
nix develop . $@ --command run --stop-after-init --test-enable -i base --test-tags "$TEST_TAGS"
