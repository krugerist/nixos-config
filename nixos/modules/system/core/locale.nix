{
  config,
  ...
}: {
  time.timeZone = config.system.timezone;
  i18n.defaultLocale = config.system.locale;
}
