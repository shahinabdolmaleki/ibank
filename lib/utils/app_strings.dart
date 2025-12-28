import 'package:flutter/material.dart';

class AppStrings {
  // متد تشخیص زبان فعلی و بازگرداندن دیکشنری مناسب
  static Map<String, String> of(BuildContext context) {
    final Locale locale = Localizations.localeOf(context);
    if (locale.languageCode == 'de') return _german;
    if (locale.languageCode == 'fa') return _persian;
    return _english;
  }

  // ==========================================================
  // ENGLISH (انگلیسی)
  // ==========================================================
  static final Map<String, String> _english = {
    // --- Home Screen ---
    'home': 'Home',
    'search': 'Search',
    'mail': 'Mail',
    'settings': 'Settings',
    'welcome': 'Hi, Shahin Abdolmaleki',
    'account': 'Account\nand Card',
    'transfer': 'Transfer',
    'withdraw': 'Withdraw',
    'mobile': 'Mobile\nprepaid',
    'bill': 'Pay the\nbill',
    'save': 'Save\nonline',
    'credit_card': 'Credit\ncard',
    'report': 'Transaction\nreport',
    'beneficiary': 'Beneficiary',

    // --- Messages & Chat (NEW) ---
    'message': 'Message',
    'type_something': 'Type something...',
    'bank_of_america': 'Bank of America',
    'paypal': 'Paypal',
    'welcome_chat': 'Hello! How can I help you today?',
    'bot_reply_1': 'Thank you for your message.',
    'bot_reply_2': 'We are processing your request.',
    'bot_reply_3': 'Is there anything else?',

    // --- Settings Screen ---
    'language': 'Language',
    'appearance': 'Appearance',
    'light_mode': 'Light Mode',
    'dark_mode': 'Dark Mode',
    'system_default': 'System Default',

    // --- Search & Details Screens ---
    'branch': 'Branch',
    'branch_sub': 'Search for branch',
    'interest': 'Interest rate',
    'interest_sub': 'Search for interest rate',
    'exchange_rate': 'Exchange rate',
    'exchange_rate_sub': 'Search for exchange rate',
    'exchange': 'Exchange',
    'exchange_sub': 'Exchange amount of money',
    'search_hint': 'Search...',
    'interest_kind': 'Interest kind',
    'deposit': 'Deposit',
    'rate': 'Rate',
    'individual': 'Individual',
    'corporate': 'Corporate',
    'country': 'Country',
    'buy': 'Buy',
    'sell': 'Sell',

    // --- Transfer Screen ---
    'choose_account': 'Choose account / card',
    'available_balance': 'Available balance',
    'choose_transaction': 'Choose transaction',
    'trans_card': 'Transfer via\ncard number',
    'trans_bank': 'Transfer to\nthe same bank',
    'trans_other': 'Transfer to\nother bank',
    'choose_beneficiary': 'Choose beneficiary',
    'find_beneficiary': 'Find beneficiary',
    'name_hint': 'Name',
    'card_num_hint': 'Card number',
    'amount_hint': 'Amount',
    'content_hint': 'Content',
    'save_beneficiary': 'Save to directory of beneficiary',
    'confirm': 'Confirm',

    // --- Transfer Success Screen ---
    'transfer_successful': 'Transfer successful!',
    'transfer_success_msg': 'You have successfully transferred',
    'back_to_home': 'Back to Home',
  };

  // ==========================================================
  // GERMAN (آلمانی)
  // ==========================================================
  static final Map<String, String> _german = {
    // --- Home Screen ---
    'home': 'Startseite',
    'search': 'Suche',
    'mail': 'Post',
    'settings': 'Einstellungen',
    'welcome': 'Hallo, Shahin Abdolmaleki',
    'account': 'Konto\nund Karte',
    'transfer': 'Transfer',
    'withdraw': 'Abheben',
    'mobile': 'Handy\naufladen',
    'bill': 'Rechnung\nbezahlen',
    'save': 'Online\nsparen',
    'credit_card': 'Kredit\nkarte',
    'report': 'Transaktions\nbericht',
    'beneficiary': 'Begünstigter',

    // --- Messages & Chat (NEW) ---
    'message': 'Nachricht',
    'type_something': 'Schreiben Sie etwas...',
    'bank_of_america': 'Bank of America',
    'paypal': 'Paypal',
    'welcome_chat': 'Hallo! Wie kann ich Ihnen heute helfen?',
    'bot_reply_1': 'Danke für Ihre Nachricht.',
    'bot_reply_2': 'Wir bearbeiten Ihre Anfrage.',
    'bot_reply_3': 'Gibt es sonst noch etwas?',

    // --- Settings Screen ---
    'language': 'Sprache',
    'appearance': 'Aussehen',
    'light_mode': 'Heller Modus',
    'dark_mode': 'Dunkler Modus',
    'system_default': 'Systemstandard',

    // --- Search & Details Screens ---
    'branch': 'Filiale',
    'branch_sub': 'Suche nach Filiale',
    'interest': 'Zinssatz',
    'interest_sub': 'Suche nach Zinssatz',
    'exchange_rate': 'Wechselkurs',
    'exchange_rate_sub': 'Suche nach Wechselkurs',
    'exchange': 'Wechseln',
    'exchange_sub': 'Geld wechseln',
    'search_hint': 'Suche...',
    'interest_kind': 'Zinsart',
    'deposit': 'Einzahlung',
    'rate': 'Rate',
    'individual': 'Privat',
    'corporate': 'Firma',
    'country': 'Land',
    'buy': 'Kauf',
    'sell': 'Verkauf',

    // --- Transfer Screen ---
    'choose_account': 'Konto / Karte wählen',
    'available_balance': 'Verfügbares Guthaben',
    'choose_transaction': 'Transaktion wählen',
    'trans_card': 'Überweisung per\nKartennummer',
    'trans_bank': 'Überweisung an\ngleiche Bank',
    'trans_other': 'Überweisung an\nandere Bank',
    'choose_beneficiary': 'Begünstigten wählen',
    'find_beneficiary': 'Begünstigten finden',
    'name_hint': 'Name',
    'card_num_hint': 'Kartennummer',
    'amount_hint': 'Betrag',
    'content_hint': 'Verwendungszweck',
    'save_beneficiary': 'Im Verzeichnis speichern',
    'confirm': 'Bestätigen',

    // --- Transfer Success Screen ---
    'transfer_successful': 'Überweisung erfolgreich!',
    'transfer_success_msg': 'Sie haben erfolgreich überwiesen',
    'back_to_home': 'Zurück nach Hause',
  };

  // ==========================================================
  // PERSIAN (فارسی)
  // ==========================================================
  static final Map<String, String> _persian = {
    // --- Home Screen ---
    'home': 'خانه',
    'search': 'جستجو',
    'mail': 'پیام‌ها',
    'settings': 'تنظیمات',
    'welcome': 'سلام، شاهین عبدالملکی',
    'account': 'حساب\nو کارت',
    'transfer': 'انتقال',
    'withdraw': 'برداشت',
    'mobile': 'شارژ\nموبایل',
    'bill': 'پرداخت\nقبض',
    'save': 'پس‌انداز\nآنلاین',
    'credit_card': 'کارت\nاعتباری',
    'report': 'گزارش\nتراکنش',
    'beneficiary': 'ذینفعان',

    // --- Messages & Chat (NEW) ---
    'message': 'پیام‌ها',
    'type_something': 'چیزی بنویسید...',
    'bank_of_america': 'بانک آمریکا',
    'paypal': 'پی‌پال',
    'welcome_chat': 'سلام! امروز چطور می‌تونم کمکتون کنم؟',
    'bot_reply_1': 'ممنون از پیام شما.',
    'bot_reply_2': 'ما در حال بررسی درخواست شما هستیم.',
    'bot_reply_3': 'آیا مورد دیگری هست؟',

    // --- Settings Screen ---
    'language': 'زبان',
    'appearance': 'ظاهر',
    'light_mode': 'حالت روشن',
    'dark_mode': 'حالت تاریک',
    'system_default': 'پیش‌فرض سیستم',

    // --- Search & Details Screens ---
    'branch': 'شعبه',
    'branch_sub': 'جستجوی شعبه',
    'interest': 'نرخ سود',
    'interest_sub': 'جستجوی نرخ سود',
    'exchange_rate': 'نرخ ارز',
    'exchange_rate_sub': 'جستجوی نرخ ارز',
    'exchange': 'تبدیل ارز',
    'exchange_sub': 'تبدیل مبلغ پول',
    'search_hint': 'جستجو...',
    'interest_kind': 'نوع سود',
    'deposit': 'سپرده',
    'rate': 'نرخ',
    'individual': 'حقیقی',
    'corporate': 'حقوقی',
    'country': 'کشور',
    'buy': 'خرید',
    'sell': 'فروش',

    // --- Transfer Screen ---
    'choose_account': 'انتخاب حساب / کارت',
    'available_balance': 'موجودی در دسترس',
    'choose_transaction': 'انتخاب تراکنش',
    'trans_card': 'انتقال با\nشماره کارت',
    'trans_bank': 'انتقال به\nهمان بانک',
    'trans_other': 'انتقال به\nبانک دیگر',
    'choose_beneficiary': 'انتخاب ذینفع',
    'find_beneficiary': 'یافتن ذینفع',
    'name_hint': 'نام',
    'card_num_hint': 'شماره کارت',
    'amount_hint': 'مبلغ',
    'content_hint': 'توضیحات',
    'save_beneficiary': 'ذخیره در لیست ذینفعان',
    'confirm': 'تایید',

    // --- Transfer Success Screen ---
    'transfer_successful': 'انتقال موفقیت‌آمیز بود!',
    'transfer_success_msg': 'شما با موفقیت انتقال دادید',
    'back_to_home': 'بازگشت به خانه',
  };
}