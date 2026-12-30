cookbook-redis CHANGELOG
===============

## 1.0.7

  - Miguel Negrón
    - [dc4f62d] Merge pull request #21 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [bb0d4c6] Add the cookbook dependencies and the installed packages to the SBOM

## 1.0.6

  - Miguel Negrón
    - [9931158] Merge pull request #20 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [9c6765e] Update the pinned actions to their Node 24 versions

## 1.0.5

  - Miguel Negrón
    - [16a46cb] Merge pull request #16 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [1a25575] Pin the CI tools and restrict the workflow token

## 1.0.4

  - Miguel Negrón
    - [1cd5cf3] Merge pull request #15 from redBorder/feature/sbom
  - manegron
    - [1cd5cf3] Generate the SBOM and the vulnerability report of each release

## 1.0.3

  - Miguel Negrón
    - [cb24c2e] Merge pull request #14 from redBorder/improvement/restart_on_failure
  - manegron
    - [cb24c2e] Merge pull request #14 from redBorder/improvement/restart_on_failure
    - [f491c57] Restart redis and redis-sentinel when they die

## 1.0.2

  - Miguel Negrón
    - [ef0c50c] Merge pull request #13 from redBorder/improvement/faster_chef_guards
  - manegron
    - [ef0c50c] Merge pull request #13 from redBorder/improvement/faster_chef_guards
    - [f807bfc] Read the dnf state files in the guards of the redis module and lock

## 1.0.1

  - nilsver
    - [d7fc2c0] Always set masterauth on clustered redis nodes
    - [42cd0f0] Rotate redis logs by size

## 1.0.0

  - Miguel Negrón
    - [feabcce] Merge pull request #10 from redBorder/improvement/#27292_remove_consul
  - manegron
    - [feabcce] Merge pull request #10 from redBorder/improvement/#27292_remove_consul
    - [016ade4] Remove consul dependencies

## 0.0.5

  - manegron
    - [c440a64] Upload cookbook only if opscode-erchef is active

## 0.0.4

  - nilsver
    - [dab171b] remove dependency on serf

## 0.0.3

  - Rafael Gomez
    - [4210415] Setting master node only when creating the sentinel.conf file
    - [e9c7d97] Create sanitize actual redis / sentinel files and add include on them

## 0.0.2

  - manegron
    - [def3e41] Merge pull request #3 from redBorder/bugfix/#22431_install_redis_6
    - [b3af2cf] Set redis version 6
    - [aee8f06] Lock version of redis
