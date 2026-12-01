# Mailers

- Use Action Mailer's default template lookup. Put each action's templates at
  `<view root>/<mailer_name>/<action>.<format>.erb`, such as
  `app/views/account_mailer/invitation.html.erb` and `invitation.text.erb`.
  Follow the application's configured view root, such as `app/views/mailers`.
  When actions share markup, render an underscore-prefixed partial from their
  action templates. Use explicit template lookup when an existing mailer or
  engine contract requires it.
- Give each sending action a preview in the configured preview paths. Use synthetic data and exercise the real action without delivering, calling providers or generating usable auth codes.
- Render changed previews and verify meaningful content separately from actual local delivery. Keep production previews disabled unless deliberately protected.
- Reuse the app's delivery adapter and worker topology. When using Letter Opener, follow the existing development setup. If inline delivery is needed, scope it to the actual mail delivery job in development and keep other jobs unchanged.
- Keep mail bodies and sensitive delivery arguments out of logs. Tests use the test delivery adapter. [Action Mailer](https://edgeguides.rubyonrails.org/action_mailer_basics.html)
