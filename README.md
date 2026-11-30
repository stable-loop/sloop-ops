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
