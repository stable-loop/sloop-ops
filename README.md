# sloop-ops

Shared deployment and operations dependencies for Stableloop applications.

## Installation from GitHub

Add the gem to the host application's `Gemfile`:

```ruby
gem "sloop-ops", github: "stable-loop/sloop-ops"
```

Install the dependencies:

```bash
bundle install
```

From the root of the host application, initialize the Capistrano files:

```bash
bundle exec sloop-ops init
```

This copies the following templates into the host application:

- `Capfile`
- `config/deploy.rb`
- `config/deploy/production.rb`

It also runs `wheneverize .` to create the Whenever schedule file. Existing
files are not overwritten.

To copy the shared GitHub Actions workflows into the host application:

```bash
bundle exec sloop-ops cicd
```

This copies the CI/CD, deployment, RSpec, RuboCop, JavaScript scan, and system
test workflows into `.github/workflows`. Existing files are not overwritten.

You should include environment variables in your repo:

```bash
gh secret set RAILS_MASTER_KEY --repo stable-loop/menufio --body "$(cat config/master.key)"
gh secret set SSH_PRIVATE_KEY --repo stable-loop/menufio --body "$(cat ~/.ssh/id_rsa)"
```
