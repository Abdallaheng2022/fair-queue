// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Uczciwa Kolejka';

  @override
  String get notConfigured =>
      'Ta wersja nie ma adresu serwera.\nZbuduj ponownie z SUPABASE_URL i SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Kopiuj';

  @override
  String get copied => 'Skopiowano';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get cancel => 'Anuluj';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get language => 'Język';

  @override
  String get systemLanguage => 'Język urządzenia';

  @override
  String get modeLottery => 'Losowanie';

  @override
  String get modeWeighted => 'Losowanie ważone';

  @override
  String get modeFifo => 'Kto pierwszy, ten lepszy';

  @override
  String get modeLotteryHelp =>
      'Wszyscy rejestrują się w danym okresie, potem odbywa się losowanie, które każdy może sprawdzić. Czas rejestracji nie ma znaczenia.';

  @override
  String get modeWeightedHelp =>
      'Jak losowanie, ale osoby, które przegrały we wcześniejszych oknach, mają większą szansę (do 5 razy).';

  @override
  String get modeFifoHelp =>
      'Kto zarejestruje się pierwszy, dostaje pierwszy termin. Odpowiednie, gdy terminów wystarczy dla wszystkich.';

  @override
  String get errNotAllowed => 'Nie masz uprawnień do tej czynności.';

  @override
  String get errWindowClosed => 'Okno rejestracji jest zamknięte.';

  @override
  String get errWindowOpen =>
      'Ta usługa ma już otwarte okno. Najpierw przeprowadź jego losowanie.';

  @override
  String get errUserNotFound =>
      'Brak użytkownika z tym e-mailem. Musi najpierw raz zalogować się do aplikacji.';

  @override
  String get errInvalidInput => 'Nieprawidłowe dane. Sprawdź pola.';

  @override
  String get errSignIn => 'Najpierw się zaloguj.';

  @override
  String get errSlugTaken => 'Ten kod organizacji jest zajęty. Wybierz inny.';

  @override
  String get errSlugFormat =>
      'Kod: małe litery łacińskie, cyfry i myślniki, od 3 do 30 znaków.';

  @override
  String get errLogin => 'Nieprawidłowy e-mail lub hasło.';

  @override
  String get errOffline => 'Brak połączenia z internetem.';

  @override
  String errGeneric(String details) {
    return 'Coś poszło nie tak: $details';
  }

  @override
  String get modeSeniority => 'Losowanie ze stażem oczekiwania';

  @override
  String get modeSeniorityHelp =>
      'Losowanie, ale kto przegrał kilka razy z rzędu, następnym razem dostaje gwarantowany termin. Nikt nie czeka w nieskończoność.';

  @override
  String get errPlanRequired =>
      'Tego trybu przydziału nie ma w planie Twojej organizacji. Najpierw zmień plan na wyższy.';

  @override
  String get errNoShowPenalty =>
      'Nie przyszedłeś na ostatnią wizytę, więc przez kilka dni nie możesz rejestrować się na tę usługę.';

  @override
  String get errIdRequired =>
      'Tryb stażu wymaga pola identyfikatora (np. numeru PESEL), aby każdą osobę liczyć raz.';

  @override
  String get errPlanLimit =>
      'Osiągnięto limit Twojego planu. Zmień plan na wyższy, aby dodać więcej.';

  @override
  String get plansNameBusiness => 'Biznes';

  @override
  String get plansSuitsBusiness =>
      'Dla dużych centrów obsługujących tysiące klientów miesięcznie.';

  @override
  String plansMonthly(String n) {
    return 'Do $n zapisów miesięcznie';
  }

  @override
  String get plansMonthlyUnlimited => 'Bez limitu zapisów';

  @override
  String get plansVolumeNote =>
      'Cena rośnie razem z Tobą: gdy klientów jest więcej niż w planie, przechodzisz na kolejny. Żaden klient nie jest odrzucany.';

  @override
  String usageOf(String used, String limit) {
    return 'W tym miesiącu: $used z $limit zapisów';
  }

  @override
  String usageUnlimited(String used) {
    return 'W tym miesiącu: $used zapisów';
  }

  @override
  String get usageNear =>
      'W tym miesiącu wykorzystano większość planu. Zmień plan, aby dalej otwierać okna.';

  @override
  String usageGrace(String date) {
    return 'Przekroczono limit planu. Klienci nadal mogą się zapisywać, a nowe okna możesz otwierać do $date. Potem zmień plan.';
  }

  @override
  String get usageBlocked =>
      'Przekroczono limit planu. Zmień plan, aby otwierać nowe okna. Otwarte okna i wizyty pozostają bez zmian.';

  @override
  String get errStoreUnavailable =>
      'Google Play jest niedostępny na tym urządzeniu. Zainstaluj lub zaktualizuj Google Play i spróbuj ponownie.';

  @override
  String get homeNavEntries => 'Wizyty';

  @override
  String get homeNavOrgs => 'Organizacje';

  @override
  String get homeNavAbout => 'O aplikacji';

  @override
  String get aboutDeleteAccount => 'Usuń moje konto';

  @override
  String get aboutDeleteTitle => 'Usunąć konto?';

  @override
  String get aboutDeleteBody =>
      'Twoje konto i zapisy zostaną trwale usunięte, a także każda organizacja, w której jesteś jedynym administratorem. Tego nie można cofnąć.';

  @override
  String get authTagline =>
      'Wizyty bez wyścigu i bez pośredników — dla każdej organizacji, która umawia klientów.';

  @override
  String get authConfirmSent =>
      'Wysłaliśmy link potwierdzający na Twój e-mail. Otwórz go na tym telefonie, a aplikacja Cię zaloguje.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailInvalid => 'Nieprawidłowy e-mail';

  @override
  String get authPassword => 'Hasło';

  @override
  String authPasswordShort(int count) {
    return 'Co najmniej $count znaków';
  }

  @override
  String get authSignUp => 'Utwórz konto';

  @override
  String get authSignIn => 'Zaloguj się';

  @override
  String get authHaveAccount => 'Mam konto: zaloguj się';

  @override
  String get authNoAccount => 'Nie mam konta: utwórz je';

  @override
  String get homeTabExplore => 'Szukaj';

  @override
  String get homeTabEntries => 'Moje wizyty';

  @override
  String get homeTabOrgs => 'Moje organizacje';

  @override
  String get homeTabAbout => 'O aplikacji';

  @override
  String get homeExploreTitle => 'Znajdź organizację';

  @override
  String get homeExploreHero =>
      'Cześć! Wpisz kod organizacji, aby zobaczyć jej usługi i się zarejestrować.';

  @override
  String get homeEnterCode => 'Wpisz kod organizacji';

  @override
  String get homeEnterCodeHelp =>
      'Organizacja poda Ci kod, np. clinic-sami, albo kod QR do zeskanowania.';

  @override
  String get homeOpen => 'Otwórz';

  @override
  String get homeExploreNote =>
      'Aplikacja dla każdej organizacji, najbardziej przydatna, gdy chętnych jest więcej niż terminów. Szczegóły w „O aplikacji”.';

  @override
  String get homeEntriesHero =>
      'Wszystkie wizyty, na które się zarejestrowałeś, i ich wyniki.';

  @override
  String get homeEntriesEmpty =>
      'Nie zarejestrowałeś się jeszcze na żadną wizytę.';

  @override
  String get homeStatusCancelled => 'Anulowano';

  @override
  String homeStatusRegistered(String time) {
    return 'Zarejestrowano · losowanie $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Twoja wizyta: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Lista rezerwowa · Twoje miejsce $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organizacje, którymi zarządzasz lub w których pracujesz.';

  @override
  String get homeRoleAdmin => 'Administrator';

  @override
  String get homeRoleStaff => 'Pracownik';

  @override
  String get homeOrgsEmpty =>
      'Nie zarządzasz żadną organizacją. Jeśli umawiasz klientów, utwórz swoją.';

  @override
  String get homeCreateOrg => 'Utwórz nową organizację';

  @override
  String get aboutHero => 'Uczciwe wizyty: bez wyścigu, botów i pośredników.';

  @override
  String get aboutWhoTitle => 'Dla kogo jest ta aplikacja?';

  @override
  String get aboutWhoBody =>
      'Dla każdej organizacji, która umawia klientów: przychodni, uczelni, ośrodka szkoleniowego, sklepu, biura obsługi czy urzędu.';

  @override
  String get aboutWhereTitle => 'Gdzie pomaga najbardziej?';

  @override
  String get aboutWhereBody =>
      'Gdy chętnych jest więcej niż terminów, ludzie ścigają się w pierwszej sekundzie, boty przechwytują terminy, a pośrednicy je odsprzedają:';

  @override
  String get aboutWhereList =>
      '• Lekarz z terminami na miesiące do przodu\n• Zapisy na zajęcia z ograniczoną liczbą miejsc\n• Limitowana premiera produktu\n• Oblegana usługa publiczna';

  @override
  String get aboutWhenNotTitle => 'Kiedy jej nie potrzebujesz?';

  @override
  String get aboutWhenNotBody =>
      'Jeśli terminów wystarczy dla wszystkich, wystarczy zwykła aplikacja do rezerwacji. Możesz też wybrać tu „Kto pierwszy, ten lepszy” i będzie działać jak zwykła rezerwacja.';

  @override
  String get aboutHowTitle => 'Jak to działa?';

  @override
  String get aboutHowBody =>
      '1. Organizacja otwiera okno rejestracji i przed jej rozpoczęciem publikuje odcisk tajnej liczby.\n2. Każdy rejestruje się raz, w dowolnym momencie okna. Szybkość nie pomaga.\n3. Po zamknięciu odbywa się losowanie i ujawniany jest sekret, więc każdy może powtórzyć obliczenia na swoim telefonie i uzyskać ten sam wynik.\n4. Wizyta należy do właściciela i nie można jej przekazać. Po anulowaniu automatycznie przechodzi na następną osobę w kolejce.';

  @override
  String get aboutFairTitle =>
      'Dlaczego nie „kto pierwszy”? Czy losowanie jest uczciwe?';

  @override
  String get aboutFairBody =>
      '• Gdy terminów jest mniej niż chętnych, „kto pierwszy” nagradza boty, szybszy internet i pośredników, którzy w pierwszej sekundzie zgarniają wszystkie terminy i je odsprzedają.\n• W losowaniu każdy, kto zarejestruje się przed terminem, ma dokładnie taką samą szansę. Wczesna rejestracja nic nie daje, a późniejsza nic nie odbiera; termin jest publiczny.\n• W trybie ważonym osoby, które wcześniej przegrały, dostają dodatkowe szanse, do 5 razy.\n• Każdy może sam sprawdzić losowanie.\n• Jeśli terminów wystarczy dla wszystkich, organizacja może wybrać „Kto pierwszy, ten lepszy”.';

  @override
  String get aboutSignOut => 'Wyloguj się';

  @override
  String get orgTitle => 'Organizacja';

  @override
  String get orgNotFound => 'Brak organizacji z tym kodem.';

  @override
  String get orgYouAdmin => 'Zarządzasz tą organizacją';

  @override
  String get orgYouStaff => 'Pracujesz w tej organizacji';

  @override
  String get orgManage => 'Zarządzaj organizacją i usługami';

  @override
  String get orgNoServices => 'Brak usług.';

  @override
  String get orgNoWindow => 'Obecnie brak okna rejestracji';

  @override
  String orgDrawn(String slots) {
    return 'Losowanie zakończone · terminy: $slots';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Rejestracja otwarta do $time · terminy: $slots · zarejestrowani: $count';
  }

  @override
  String get orgClosed => 'Rejestracja zakończona · oczekuje na losowanie';

  @override
  String get orgOpen => 'Otwarte';

  @override
  String get orgClosedChip => 'Zamknięte';

  @override
  String get winTitle => 'Wizyty';

  @override
  String get winDrawn => 'Losowanie zakończone';

  @override
  String get winOpen => 'Rejestracja otwarta';

  @override
  String get winClosed => 'Rejestracja zamknięta';

  @override
  String winClosesAt(String time) {
    return 'Rejestracja zamyka się: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Rejestracja zamknięta: $time';
  }

  @override
  String get winCommitLabel =>
      'Odcisk tajnej liczby, opublikowany przed rejestracją';

  @override
  String get winCloseAndAssign => 'Zamknij rejestrację i przydziel terminy';

  @override
  String get winCloseAndDraw => 'Zamknij rejestrację i przeprowadź losowanie';

  @override
  String get winDrawConfirmTitle => 'Przeprowadzić losowanie?';

  @override
  String get winDrawConfirmBody =>
      'Rejestracja zostanie natychmiast zamknięta. Tego nie można cofnąć.';

  @override
  String get winDrawDone => 'Losowanie zakończone';

  @override
  String get winCounterCheck => 'Weryfikacja przy okienku';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'To konto lub $idLabel jest już zarejestrowane. Jedna rejestracja na osobę.';
  }

  @override
  String get winIdentifier => 'identyfikator';

  @override
  String get winClosedNotRegistered =>
      'Rejestracja jest zamknięta. Nie zarejestrowałeś się w tym oknie.';

  @override
  String get winRegisterOnce => 'Zarejestruj się raz';

  @override
  String get winNoRush =>
      'Nie musisz się spieszyć: pierwszy zarejestrowany ma tyle samo co ostatni.';

  @override
  String get winFullName => 'Imię i nazwisko';

  @override
  String get winEnterName => 'Wpisz swoje imię i nazwisko';

  @override
  String get winIdentHelper =>
      'Przechowywany jako zaszyfrowany odcisk, a nie jako numer. Zostaniesz o niego poproszony przy okienku.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Wpisz $idLabel';
  }

  @override
  String get winRegister => 'Zarejestruj się';

  @override
  String get winYouCancelled => 'Anulowałeś rejestrację w tym oknie.';

  @override
  String get winCancelConfirmTitle => 'Anulować rejestrację?';

  @override
  String get winCancelLoseSlot =>
      'Twój termin przejdzie na następną osobę w kolejce i nie będzie można go odzyskać.';

  @override
  String get winCancelNoDraw => 'Nie weźmiesz udziału w losowaniu.';

  @override
  String get winCancelled => 'Anulowano';

  @override
  String get winCancelMine => 'Anuluj moją rejestrację';

  @override
  String get winYouAreRegistered => 'Jesteś zarejestrowany';

  @override
  String winDrawAfter(String time) {
    return 'Losowanie odbędzie się po $time. Wróć wtedy, aby zobaczyć wynik.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Masz $count szansy, bo nie wygrałeś we wcześniejszych oknach.',
      many: 'Masz $count szans, bo nie wygrałeś we wcześniejszych oknach.',
      few: 'Masz $count szanse, bo nie wygrałeś we wcześniejszych oknach.',
      one: 'Masz 1 szansę',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Jesteś na liście rezerwowej';

  @override
  String winWaitlistRank(int rank) {
    return 'Twoje miejsce to $rank. Jeśli ktoś przed Tobą zrezygnuje, jego termin automatycznie przejdzie na Ciebie.';
  }

  @override
  String get winYouGotSlot => 'Masz wizytę';

  @override
  String get winShowCode =>
      'Pokaż ten kod przy okienku. Nie można go przekazać nikomu innemu.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Pokaż ten kod wraz z $idLabel przy okienku. Nie można go przekazać nikomu innemu.';
  }

  @override
  String get winStatAttempts => 'Wysłane żądania';

  @override
  String get winStatRegistered => 'Zarejestrowani';

  @override
  String get winStatRejected => 'Odrzucone duplikaty';

  @override
  String get winStatSlots => 'Dostępne terminy';

  @override
  String get winBoardTitle => 'Wynik publiczny';

  @override
  String get winBoardHint =>
      'Przytrzymaj nazwisko, aby anulować wizytę (np. nieobecność).';

  @override
  String get winBoardEmpty => 'Nikt się nie zarejestrował.';

  @override
  String get winStatusCancelled => 'Anulowano';

  @override
  String get winStatusWaitlist => 'Lista rezerwowa';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szansy',
      many: '$count szans',
      few: '$count szanse',
      one: '1 szansa',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Ty';

  @override
  String winCancelEntryTitle(String name) {
    return 'Anulować wizytę: $name?';
  }

  @override
  String get winCancelEntryBody => 'Przejdzie na następną osobę w kolejce.';

  @override
  String get winVerifyBadCommit =>
      'Tajna liczba nie pasuje do odcisku opublikowanego przed rejestracją.';

  @override
  String get winVerifyOk =>
      'Tajna liczba pasuje do odcisku, a kolejność obliczona na Twoim telefonie dokładnie zgadza się z opublikowaną.';

  @override
  String get winVerifyBadOrder =>
      'Tajna liczba jest poprawna, ale opublikowana kolejność nie zgadza się z obliczeniami!';

  @override
  String get winVerifyTitle => 'Nie ufaj nikomu: sprawdź sam';

  @override
  String get winVerifyBody =>
      'To tajna liczba ujawniona po losowaniu. Twój telefon oblicza z niej kolejność bez pytania serwera.';

  @override
  String get winVerifyButton => 'Przelicz na moim telefonie';

  @override
  String get counterTitle => 'Weryfikacja przy okienku';

  @override
  String get counterCode => 'Kod wizyty';

  @override
  String counterShownIdent(String idLabel) {
    return 'Okazany $idLabel';
  }

  @override
  String get counterCheck => 'Sprawdź';

  @override
  String get counterValid => 'Ważna wizyta';

  @override
  String get counterNoMatch =>
      'Brak zgodności: kod jest błędny, anulowany lub nie należy do tej osoby.';

  @override
  String get adminNewOrg => 'Nowa organizacja';

  @override
  String get adminNewOrgIntro =>
      'Aplikacja działa w każdej organizacji, która umawia wizyty. Najbardziej pomaga, gdy chętnych na Twoje terminy jest więcej, niż możesz obsłużyć: losowanie kończy wyścig, rezerwacje przez boty i odsprzedaż terminów.';

  @override
  String get adminOrgDetails => 'Dane organizacji';

  @override
  String get adminOrgName => 'Nazwa organizacji';

  @override
  String get adminOrgNameHint => 'Gabinet dr. Samiego';

  @override
  String get adminEnterName => 'Wpisz nazwę';

  @override
  String get adminShareCode => 'Kod do udostępnienia';

  @override
  String get adminShareCodeHelper => 'Klienci wpisują ten kod';

  @override
  String get adminSlugInvalid =>
      'Małe litery łacińskie, cyfry i myślniki (3–30)';

  @override
  String get adminShortDescOptional => 'Krótki opis (opcjonalnie)';

  @override
  String get adminCreate => 'Utwórz';

  @override
  String get adminShareTitle => 'Udostępnij organizację klientom';

  @override
  String get adminShareHint =>
      'Klienci wpisują ten kod w „Znajdź organizację”.';

  @override
  String get adminServices => 'Usługi';

  @override
  String get adminNoServices => 'Brak usług';

  @override
  String get adminEdit => 'Edytuj';

  @override
  String get adminOpenWindowTooltip => 'Otwórz okno rejestracji';

  @override
  String get adminAddService => 'Dodaj usługę';

  @override
  String get adminTeam => 'Zespół';

  @override
  String get adminTeamHelp =>
      'Pracownicy sprawdzają wizyty przy okienku i anulują nieobecności. Administratorzy zarządzają wszystkim. Osoba musi raz zalogować się do aplikacji, zanim zostanie dodana.';

  @override
  String get adminEmail => 'E-mail';

  @override
  String get adminRoleStaff => 'Pracownik';

  @override
  String get adminRoleAdmin => 'Administrator';

  @override
  String get adminRoleCustomer => 'Klient';

  @override
  String get adminAdded => 'Dodano';

  @override
  String get adminAdd => 'Dodaj';

  @override
  String get adminNewService => 'Nowa usługa';

  @override
  String get adminEditService => 'Edytuj usługę';

  @override
  String get adminServiceDetails => 'Dane usługi';

  @override
  String get adminServiceName => 'Nazwa usługi';

  @override
  String get adminServiceNameHint => 'Pierwsza wizyta';

  @override
  String get adminBranchOptional => 'Oddział lub lokalizacja (opcjonalnie)';

  @override
  String get adminDescOptional => 'Opis (opcjonalnie)';

  @override
  String get adminAllocationMode => 'Sposób przydziału terminów';

  @override
  String get adminPreventDuplicates => 'Blokuj podwójną rejestrację';

  @override
  String get adminPreventDuplicatesHelp =>
      'Zawsze: jedna rejestracja na konto. Możesz też wymagać numeru sprawdzanego przy okienku, aby jedna osoba nie rejestrowała się z kilku kont.';

  @override
  String get adminRequireId => 'Poproś klienta o numer dokumentu';

  @override
  String get adminFieldName => 'Nazwa pola';

  @override
  String get adminFieldNameHint => 'Numer dowodu, numer karty, numer indeksu…';

  @override
  String get adminEnterFieldName => 'Wpisz nazwę pola';

  @override
  String get adminSave => 'Zapisz';

  @override
  String get adminSaved => 'Zapisano';

  @override
  String adminWindowTitle(String name) {
    return 'Okno: $name';
  }

  @override
  String get adminWhenCloses => 'Kiedy zamyka się rejestracja?';

  @override
  String get adminFifoCloseHint =>
      'Możesz też rozdać terminy wcześniej na stronie okna.';

  @override
  String get adminLotteryCloseHint =>
      'Następnie naciśnij „Przeprowadź losowanie” na stronie okna. Możesz je też przeprowadzić wcześniej.';

  @override
  String get adminSlotsToHandOut => 'Terminy do rozdania';

  @override
  String adminFromDay(String date) {
    return 'Od $date';
  }

  @override
  String get adminDaysCount => 'Liczba dni';

  @override
  String adminFromTime(String time) {
    return 'Od $time';
  }

  @override
  String adminToTime(String time) {
    return 'Do $time';
  }

  @override
  String get adminSlotLength => 'Długość terminu';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Razem: $count terminu',
      many: 'Razem: $count terminów',
      few: 'Razem: $count terminy',
      one: 'Razem: 1 termin',
      zero: 'Brak terminów',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Pierwszy termin musi być po zamknięciu rejestracji.';

  @override
  String adminMaxSlots(int max) {
    return 'Maksymalnie $max terminów na okno.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count więcej';
  }

  @override
  String get adminRegistrationOpened => 'Rejestracja otwarta';

  @override
  String get adminOpenAndPublish =>
      'Otwórz rejestrację i opublikuj odcisk sekretu';

  @override
  String get plansNameFree => 'Darmowy';

  @override
  String get plansNameFair => 'Uczciwy';

  @override
  String get plansNameSeniority => 'Staż';

  @override
  String get plansTitle => 'Plany i ceny';

  @override
  String get plansHero =>
      'Za plan płaci organizacja. Klienci zawsze rejestrują się za darmo.';

  @override
  String plansCurrentIs(String plan) {
    return 'Obecny plan: $plan';
  }

  @override
  String get plansCurrent => 'Obecny plan';

  @override
  String get plansUpgrade => 'Zmień na wyższy';

  @override
  String get plansChoose => 'Wybierz';

  @override
  String plansUpgraded(String plan) {
    return 'Twoja organizacja ma teraz plan $plan';
  }

  @override
  String get plansFreePrice => 'Za darmo';

  @override
  String plansPerMonth(String price) {
    return '$price / miesiąc';
  }

  @override
  String get plansSuitsFree =>
      'Dla miejsc, gdzie popyt rzadko przekracza liczbę terminów: kto pierwszy, ten lepszy.';

  @override
  String get plansSuitsFair =>
      'Dla obleganych miejsc, gdzie ludzie ścigają się o terminy: uczciwe, sprawdzalne losowanie kończy wyścig i boty.';

  @override
  String get plansSuitsSeniority =>
      'Dla rzadkich terminów, gdy niektórzy ciągle przegrywają: ci, którzy czekali najdłużej, dostają gwarantowaną kolej.';

  @override
  String get plansFeatFifo => 'Kto pierwszy, ten lepszy';

  @override
  String get plansFeatOneEntry => 'Jedno zgłoszenie na identyfikator';

  @override
  String get plansFeatSlotOwner =>
      'Termin przypisany do właściciela, sprawdzany przy okienku';

  @override
  String get plansFeatReassign =>
      'Anulowane terminy przydzielane automatycznie ponownie';

  @override
  String get plansFeatLottery => 'Losowanie: bez wyścigu w sekundzie otwarcia';

  @override
  String get plansFeatWeighted =>
      'Losowanie ważone (grupy priorytetowe mają więcej szans)';

  @override
  String get plansFeatVerifiable => 'Losowanie, które każdy może sprawdzić';

  @override
  String get plansFeatNoSprint =>
      'Bez sprintu w sekundzie otwarcia rejestracji';

  @override
  String get plansFeatBots => 'Boty mają tylko jedno zgłoszenie, jak wszyscy';

  @override
  String get plansFeatSeniority =>
      'Losowanie ze stażem oczekiwania: po N przegranych z rzędu gwarantowany termin';

  @override
  String get plansFeatNoShow => 'Nieobecni blokowani na 14 dni';

  @override
  String get plansCompareTitle => 'Uczciwe porównanie';

  @override
  String get plansRowPrice => 'Bezpłatna rejestracja dla klientów';

  @override
  String get plansRowOneEntry => 'Jedno zgłoszenie na osobę';

  @override
  String get plansRowNoRace => 'Bez wyścigu o pierwszą sekundę';

  @override
  String get plansRowBots => 'Boty nie mają przewagi';

  @override
  String get plansRowVerifiable => 'Wynik można sprawdzić';

  @override
  String get plansRowPriority => 'Nagradza tych, którzy czekali';

  @override
  String get plansRowLosers =>
      'Gwarantowany termin po wielokrotnych przegranych';

  @override
  String get plansRowNoShow => 'Kara za nieobecność';

  @override
  String get plansCompareLegend =>
      '✓ w zestawie · ◐ częściowo (losowanie ważone daje więcej szans, nie gwarancję) · ✗ brak';

  @override
  String get plansNote =>
      'Klienci zawsze rejestrują się za darmo. Subskrypcje odnawiają się co miesiąc przez Google Play i można je anulować w dowolnym momencie.';

  @override
  String get plansTestMode => 'Tryb testowy: bez prawdziwej płatności';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Plan określa, z jakich trybów przydziału mogą korzystać Twoje usługi.';

  @override
  String get adminPlansButton => 'Plany i ceny';

  @override
  String adminNeedsPlan(String plan) {
    return 'wymaga $plan';
  }

  @override
  String get adminSeniorTitle => 'Staż oczekiwania';

  @override
  String get adminSeniorAfter => 'Przegrane przed gwarantowanym terminem';

  @override
  String get adminSeniorAfterHelp =>
      'Kto przegrał tyle losowań z rzędu, dostaje termin jako pierwszy (2–10).';

  @override
  String get adminSeniorShare => 'Maks. % gwarantowanych terminów';

  @override
  String get adminSeniorShareHelp =>
      'Pozostałe są losowane jak zwykle (10–100).';

  @override
  String get adminSeniorDays => 'Dni do wygaśnięcia przegranych';

  @override
  String get adminSeniorDaysHelp =>
      'Starsze przegrane przestają się liczyć (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Osoby, które nie przyjdą na swój termin, są blokowane na 14 dni; personel oznacza nieobecność przy okienku.';

  @override
  String get adminSeniorNeedsId =>
      'Wymagane dla stażu, aby przegrane były przypisane do osoby.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Wpisz liczbę całkowitą od $min do $max';
  }

  @override
  String get aboutPlansTitle => 'Plany';

  @override
  String get aboutPlansBody =>
      'Organizacje wybierają plan; klienci zawsze rejestrują się za darmo.';

  @override
  String get aboutPlanFree => 'kto pierwszy, ten lepszy.';

  @override
  String get aboutPlanFair =>
      'miesięcznie: losowanie, losowanie ważone, sprawdzalne losowanie, bez wyścigu, boty mają jedno zgłoszenie.';

  @override
  String get aboutPlanSeniority =>
      'miesięcznie: wszystko z planu Uczciwy oraz gwarantowany termin po wielokrotnych przegranych i blokada za nieobecność.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Staż oczekiwania: każdy, kto przegrał $after losowań z rzędu, tym razem dostaje gwarantowany termin. Do $share% terminów trafia do czekających najdłużej, reszta w losowaniu.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Czekasz $n rundy.',
      many: 'Czekasz $n rund.',
      few: 'Czekasz $n rundy.',
      one: 'Czekasz $n rundę.',
      zero: 'Nie przegrałeś jeszcze żadnego losowania.',
    );
    return '$_temp0 Po $after przegranych z rzędu Twój termin jest gwarantowany.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n z $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'W tej rundzie przysługuje Ci gwarantowany termin (do $share% terminów trafia do czekających najdłużej).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Staż · czeka $n rundy',
      many: 'Staż · czeka $n rund',
      few: 'Staż · czeka $n rundy',
      one: 'Staż · czeka $n rundę',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Wiersze oznaczone jako Staż są na początku (najpierw najwięcej przegranych), potem wszyscy pozostali według wyniku losowania. Sprawdzenie też to przelicza.';

  @override
  String get counterMarkNoShow => 'Oznacz nieobecność';

  @override
  String get counterNoShowTitle => 'Oznaczyć nieobecność?';

  @override
  String get counterNoShowBody =>
      'Używaj tylko, jeśli osoba nie przyszła. W trybie stażu zostanie zablokowana w tej usłudze na 14 dni.';

  @override
  String get counterNoShowDone => 'Oznaczono nieobecność';

  @override
  String get counterNoShowFailed => 'Brak pasującej wizyty do oznaczenia';
}
