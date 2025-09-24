enum CurrencyType {
  rusRuble(locale: 'ru');

  final String locale;

  const CurrencyType({required this.locale});
}
