# Re-former

This is part of the Forms Project in The Odin Project's Ruby on Rails curriculum. Find it at
https://www.theodinproject.com/lessons/ruby-on-rails-forms

A user sign-up form built twice: once in plain HTML and once with Rails' `form_with` helper.

## What it covers

- A `User` model with `username`, `email` and `password`, each required.
- `resources :users, only: %i[new create edit update]`.
- **Bare metal form** (`/users/new?version=html`): a hand-written `<form>` with `method`, `action`,
  `accept-charset="UTF-8"` and `data-turbo="false"`. It includes the CSRF token from
  `form_authenticity_token` and nests the fields as `user[username]` and so on, so the controller
  can use strong parameters.
- **form_with form** (`/users/new`): the same form generated from `@user`, with a placeholder on the
  email field and a custom label for the username.
- **Editing**: the edit page reuses the `form_with` partial, which adds the hidden `_method=patch`
  field by itself.
- **Errors**: when saving fails, the form is shown again with what was typed and a list of
  `errors.full_messages`.

## Run it

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

Then open http://localhost:3000.

## Tests

```bash
bin/rails test
```

The tests and RuboCop run on GitHub Actions after every push.
