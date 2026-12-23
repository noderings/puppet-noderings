# Agent instructions

The noderings Puppet module: types and providers for NodeRings virtual machines, SSH
keys, DNS and firewall rulesets, plus a Bolt inventory plugin. It follows the Vox Pupuli
module layout.

## Commands

Run `bundle install` once (`BUNDLE_WITHOUT=development:system_tests:release` is enough).
`voxpupuli-test ~> 15.0` in the `Gemfile` pins RuboCop (1.91.x) and puppet-lint.

| Task | Command |
| --- | --- |
| Full check (what CI's static and unit jobs run) | `make check` |
| Lint only: `rake validate lint check` and `rake rubocop` | `make lint` |
| Lint one file | `bundle exec rubocop lib/puppet/type/noderings_vm.rb`, `bundle exec puppet-lint manifests/init.pp` |
| Auto-correct style | `make fmt` |
| One spec file | `bundle exec rspec spec/unit/puppet/type/types_spec.rb` |
| Enable the pre-push hook | `make hooks` |

Run `make check` before you finish; it must pass. Unit tests use the in-memory API in
`spec/support/fake_noderings.rb` and need no token.

## Generated and managed files

- `lib/puppet_x/noderings/client.rb`, `compute.rb`, `dns.rb` and `firewall.rb` are
  generated copies of the NodeRings API client. The source is `libraries/` in
  [noderings-cookbook](https://github.com/noderings/noderings-cookbook); the maintainers
  copy it here. Do not edit the copies: a fix (including a lint fix) goes into the cookbook.
- Files that start with "Managed by modulesync" follow the Vox Pupuli templates. Change
  their settings in `.sync.yml`, not in the file.
- `REFERENCE.md` is generated: `bundle exec rake strings:generate:reference`.

## Rules

- Never silence a check (nolint, eslint-disable, noqa, type: ignore, `as any`,
  rubocop:disable, `lint:ignore`) to get green. Fix the cause. A suppression needs the
  specific rule name and a reason. Unused and unclosed RuboCop disables fail the lint.
- Conventional Commits; see `CONTRIBUTING.md`.
