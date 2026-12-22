// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'Coada corectă';

  @override
  String get notConfigured =>
      'Această versiune nu are adresa serverului.\nRecompilează cu SUPABASE_URL și SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copiază';

  @override
  String get copied => 'Copiat';

  @override
  String get retry => 'Încearcă din nou';

  @override
  String get cancel => 'Anulează';

  @override
  String get confirm => 'Confirmă';

  @override
  String get language => 'Limbă';

  @override
  String get systemLanguage => 'Limba dispozitivului';

  @override
  String get modeLottery => 'Tragere la sorți';

  @override
  String get modeWeighted => 'Tragere la sorți ponderată';

  @override
  String get modeFifo => 'Primul venit, primul servit';

  @override
  String get modeLotteryHelp =>
      'Toți se înscriu într-o perioadă, apoi are loc o tragere la sorți pe care oricine o poate verifica. Momentul înscrierii nu contează.';

  @override
  String get modeWeightedHelp =>
      'Ca tragerea la sorți, dar cei care au pierdut în ferestrele anterioare au șanse mai mari (de până la 5 ori).';

  @override
  String get modeFifoHelp =>
      'Cine se înscrie primul primește primul interval. Potrivit când sunt intervale pentru toți.';

  @override
  String get errNotAllowed => 'Nu ai permisiunea pentru această acțiune.';

  @override
  String get errWindowClosed => 'Fereastra de înscriere este închisă.';

  @override
  String get errWindowOpen =>
      'Acest serviciu are deja o fereastră deschisă. Efectuează mai întâi tragerea ei.';

  @override
  String get errUserNotFound =>
      'Niciun utilizator cu acest e-mail. Persoana trebuie să se conecteze o dată în aplicație.';

  @override
  String get errInvalidInput => 'Date invalide. Verifică câmpurile.';

  @override
  String get errSignIn => 'Conectează-te mai întâi.';

  @override
  String get errSlugTaken =>
      'Acest cod de organizație este deja folosit. Alege altul.';

  @override
  String get errSlugFormat =>
      'Cod: litere englezești mici, cifre și cratime, între 3 și 30 de caractere.';

  @override
  String get errLogin => 'E-mail sau parolă greșită.';

  @override
  String get errOffline => 'Fără conexiune la internet.';

  @override
  String errGeneric(String details) {
    return 'Ceva n-a mers bine: $details';
  }

  @override
  String get modeSeniority => 'Tragere la sorți cu vechime la așteptare';

  @override
  String get modeSeniorityHelp =>
      'O tragere la sorți, dar cine a pierdut de mai multe ori la rând primește un interval garantat data viitoare. Nimeni nu așteaptă la nesfârșit.';

  @override
  String get errPlanRequired =>
      'Acest mod de alocare nu este inclus în planul organizației. Fă mai întâi upgrade la plan.';

  @override
  String get errNoShowPenalty =>
      'Ai lipsit de la ultima programare, așa că nu te poți înscrie la acest serviciu câteva zile.';

  @override
  String get errIdRequired =>
      'Modul cu vechime necesită un câmp de identificare (ex. CNP) ca fiecare persoană să fie numărată o singură dată.';

  @override
  String get errPlanLimit =>
      'Ați atins limita planului. Treceți la un plan superior pentru a adăuga mai multe.';

  @override
  String get plansNameBusiness => 'Business';

  @override
  String get plansSuitsBusiness =>
      'Pentru centre mari care servesc mii de clienți în fiecare lună.';

  @override
  String plansMonthly(String n) {
    return 'Până la $n înscrieri pe lună';
  }

  @override
  String get plansMonthlyUnlimited => 'Înscrieri nelimitate';

  @override
  String get plansVolumeNote =>
      'Prețul urmează mărimea ta: când clienții depășesc planul, treci la următorul. Niciun client nu este refuzat.';

  @override
  String usageOf(String used, String limit) {
    return 'Luna aceasta: $used din $limit înscrieri';
  }

  @override
  String usageUnlimited(String used) {
    return 'Luna aceasta: $used înscrieri';
  }

  @override
  String get usageNear =>
      'Ai folosit cea mai mare parte a planului luna aceasta. Treci la un plan superior pentru a continua să deschizi ferestre.';

  @override
  String usageGrace(String date) {
    return 'Ai depășit limita planului. Clienții se pot înscrie în continuare și poți deschide ferestre noi până la $date. Apoi treci la un plan superior.';
  }

  @override
  String get usageBlocked =>
      'Ai depășit limita planului. Treci la un plan superior pentru a deschide ferestre noi. Ferestrele deschise și programările nu sunt afectate.';

  @override
  String get errStoreUnavailable =>
      'Google Play nu este disponibil pe acest dispozitiv. Instalează sau actualizează Google Play, apoi încearcă din nou.';

  @override
  String get homeNavEntries => 'Programări';

  @override
  String get homeNavOrgs => 'Organizații';

  @override
  String get homeNavAbout => 'Despre';

  @override
  String get aboutDeleteAccount => 'Șterge contul meu';

  @override
  String get aboutDeleteTitle => 'Ștergi contul?';

  @override
  String get aboutDeleteBody =>
      'Contul și înscrierile tale vor fi șterse definitiv, împreună cu orice organizație în care ești singurul administrator. Nu se poate anula.';

  @override
  String get authTagline =>
      'Programări fără goană și fără intermediari, pentru orice organizație care programează clienți.';

  @override
  String get authConfirmSent =>
      'Ți-am trimis un link de confirmare pe e-mail. Deschide-l pe acest telefon și aplicația te va conecta.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailInvalid => 'E-mail invalid';

  @override
  String get authPassword => 'Parolă';

  @override
  String authPasswordShort(int count) {
    return 'Cel puțin $count caractere';
  }

  @override
  String get authSignUp => 'Creează cont';

  @override
  String get authSignIn => 'Conectare';

  @override
  String get authHaveAccount => 'Am cont: conectare';

  @override
  String get authNoAccount => 'Nu ai cont: creează unul';

  @override
  String get homeTabExplore => 'Caută';

  @override
  String get homeTabEntries => 'Programările mele';

  @override
  String get homeTabOrgs => 'Organizațiile mele';

  @override
  String get homeTabAbout => 'Despre';

  @override
  String get homeExploreTitle => 'Găsește o organizație';

  @override
  String get homeExploreHero =>
      'Salut! Introdu codul unei organizații pentru a-i vedea serviciile și a te înscrie.';

  @override
  String get homeEnterCode => 'Introdu codul organizației';

  @override
  String get homeEnterCodeHelp =>
      'Organizația îți dă un cod precum clinic-sami sau un cod QR de scanat.';

  @override
  String get homeOpen => 'Deschide';

  @override
  String get homeExploreNote =>
      'O aplicație generală pentru orice organizație, cea mai utilă când cererea depășește intervalele disponibile. Detalii la \"Despre\".';

  @override
  String get homeEntriesHero =>
      'Toate programările la care te-ai înscris și rezultatul lor.';

  @override
  String get homeEntriesEmpty => 'Nu te-ai înscris încă la nicio programare.';

  @override
  String get homeStatusCancelled => 'Anulat';

  @override
  String homeStatusRegistered(String time) {
    return 'Înscris · tragere $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Programarea ta: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Listă de așteptare · locul tău $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organizații pe care le administrezi sau la care lucrezi.';

  @override
  String get homeRoleAdmin => 'Administrator';

  @override
  String get homeRoleStaff => 'Personal';

  @override
  String get homeOrgsEmpty =>
      'Nu administrezi nicio organizație. Dacă faci programări pentru clienți, creează-ți una.';

  @override
  String get homeCreateOrg => 'Creează o organizație nouă';

  @override
  String get aboutHero =>
      'Programări corecte: fără goană, fără boți, fără intermediari.';

  @override
  String get aboutWhoTitle => 'Pentru cine este aplicația?';

  @override
  String get aboutWhoBody =>
      'Pentru orice organizație care face programări pentru clienți: o clinică, o universitate, un centru de formare, un magazin, un birou de servicii sau o instituție publică.';

  @override
  String get aboutWhereTitle => 'Unde ajută cel mai mult?';

  @override
  String get aboutWhereBody =>
      'Când cererea depășește intervalele disponibile, oamenii se grăbesc în prima secundă, boții iau intervalele și intermediarii le revând:';

  @override
  String get aboutWhereList =>
      '• Un medic ocupat luni întregi\n• Înscrieri la cursuri cu locuri limitate\n• O lansare de produs limitată\n• Un serviciu public aglomerat';

  @override
  String get aboutWhenNotTitle => 'Când nu ai nevoie de ea?';

  @override
  String get aboutWhenNotBody =>
      'Dacă intervalele ajung pentru toți, orice aplicație obișnuită de programări e suficientă. Poți alege și \"primul venit, primul servit\" aici și funcționează ca o programare obișnuită.';

  @override
  String get aboutHowTitle => 'Cum funcționează?';

  @override
  String get aboutHowBody =>
      '1. Organizația deschide o fereastră de înscriere și publică amprenta unui număr secret înainte de începerea înscrierilor.\n2. Fiecare se înscrie o singură dată, oricând în timpul ferestrei. Viteza nu ajută.\n3. După închidere are loc tragerea și secretul este dezvăluit, astfel încât oricine poate reface calculul pe telefon și obține același rezultat.\n4. O programare aparține titularului și nu poate fi transferată. Dacă e anulată, trece automat la următorul din rând.';

  @override
  String get aboutFairTitle =>
      'De ce nu primul venit, primul servit? Este tragerea corectă?';

  @override
  String get aboutFairBody =>
      '• Când intervalele sunt mai puține decât solicitanții, regula primului venit răsplătește boții, internetul mai rapid și intermediarii care iau toate intervalele în prima secundă și le revând.\n• La tragere, toți cei care se înscriu înainte de termen au exact aceeași șansă. Înscrierea devreme nu aduce nimic, iar cea târzie nu pierde nimic; termenul este public.\n• În modul ponderat, cei care au pierdut înainte primesc șanse suplimentare, de până la 5x.\n• Oricine poate verifica singur tragerea.\n• Dacă sunt intervale pentru toți, organizația poate alege \"primul venit, primul servit\".';

  @override
  String get aboutSignOut => 'Deconectare';

  @override
  String get orgTitle => 'Organizație';

  @override
  String get orgNotFound => 'Nicio organizație cu acest cod.';

  @override
  String get orgYouAdmin => 'Administrezi această organizație';

  @override
  String get orgYouStaff => 'Lucrezi la această organizație';

  @override
  String get orgManage => 'Administrează organizația și serviciile';

  @override
  String get orgNoServices => 'Încă nu există servicii.';

  @override
  String get orgNoWindow => 'Nicio fereastră de înscriere acum';

  @override
  String orgDrawn(String slots) {
    return 'Tragere efectuată · $slots intervale';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Înscriere deschisă până la $time · $slots intervale · $count înscriși';
  }

  @override
  String get orgClosed => 'Înscriere încheiată · se așteaptă tragerea';

  @override
  String get orgOpen => 'Deschis';

  @override
  String get orgClosedChip => 'Închis';

  @override
  String get winTitle => 'Programări';

  @override
  String get winDrawn => 'Tragere efectuată';

  @override
  String get winOpen => 'Înscriere deschisă';

  @override
  String get winClosed => 'Înscriere închisă';

  @override
  String winClosesAt(String time) {
    return 'Înscrierea se închide: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Înscrierea s-a închis: $time';
  }

  @override
  String get winCommitLabel =>
      'Amprenta numărului secret, publicată înainte de înscriere';

  @override
  String get winCloseAndAssign => 'Închide înscrierea și alocă intervalele';

  @override
  String get winCloseAndDraw => 'Închide înscrierea și efectuează tragerea';

  @override
  String get winDrawConfirmTitle => 'Efectuezi tragerea?';

  @override
  String get winDrawConfirmBody =>
      'Înscrierea se va închide imediat. Acțiunea nu poate fi anulată.';

  @override
  String get winDrawDone => 'Tragere finalizată';

  @override
  String get winCounterCheck => 'Verificare la ghișeu';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Acest cont sau $idLabel este deja înscris. O singură înscriere de persoană.';
  }

  @override
  String get winIdentifier => 'identificator';

  @override
  String get winClosedNotRegistered =>
      'Înscrierea este închisă. Nu te-ai înscris în această fereastră.';

  @override
  String get winRegisterOnce => 'Înscrie-te o singură dată';

  @override
  String get winNoRush =>
      'Nu e nevoie să te grăbești: primul înscris e egal cu ultimul.';

  @override
  String get winFullName => 'Nume complet';

  @override
  String get winEnterName => 'Introdu numele tău';

  @override
  String get winIdentHelper =>
      'Se stochează ca amprentă criptată, nu ca număr. Ți se va cere la ghișeu.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Introdu $idLabel';
  }

  @override
  String get winRegister => 'Înscrie-te';

  @override
  String get winYouCancelled => 'Ți-ai anulat înscrierea în această fereastră.';

  @override
  String get winCancelConfirmTitle => 'Anulezi înscrierea?';

  @override
  String get winCancelLoseSlot =>
      'Intervalul tău va trece la următorul din rând și nu poate fi recuperat.';

  @override
  String get winCancelNoDraw => 'Nu vei participa la tragere.';

  @override
  String get winCancelled => 'Anulat';

  @override
  String get winCancelMine => 'Anulează-mi înscrierea';

  @override
  String get winYouAreRegistered => 'Ești înscris';

  @override
  String winDrawAfter(String time) {
    return 'Tragerea are loc după $time. Revino atunci pentru a vedea rezultatul.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ai $count de șanse pentru că nu ai câștigat în ferestrele anterioare.',
      few: 'Ai $count șanse pentru că nu ai câștigat în ferestrele anterioare.',
      one: 'Ai 1 șansă',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Ești pe lista de așteptare';

  @override
  String winWaitlistRank(int rank) {
    return 'Poziția ta este $rank. Dacă cineva din fața ta anulează, intervalul trece automat la tine.';
  }

  @override
  String get winYouGotSlot => 'Ai o programare';

  @override
  String get winShowCode =>
      'Arată acest cod la ghișeu. Nu poate fi transferat altcuiva.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Arată acest cod împreună cu $idLabel la ghișeu. Nu poate fi transferat altcuiva.';
  }

  @override
  String get winStatAttempts => 'Cereri trimise';

  @override
  String get winStatRegistered => 'Înscriși';

  @override
  String get winStatRejected => 'Duplicate respinse';

  @override
  String get winStatSlots => 'Intervale disponibile';

  @override
  String get winBoardTitle => 'Rezultat public';

  @override
  String get winBoardHint =>
      'Apasă lung pe un nume pentru a-i anula programarea (de ex. neprezentare).';

  @override
  String get winBoardEmpty => 'Nu s-a înscris nimeni.';

  @override
  String get winStatusCancelled => 'Anulat';

  @override
  String get winStatusWaitlist => 'Listă de așteptare';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de șanse',
      few: '$count șanse',
      one: '1 șansă',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Tu';

  @override
  String winCancelEntryTitle(String name) {
    return 'Anulezi programarea lui $name?';
  }

  @override
  String get winCancelEntryBody => 'Va trece la următorul din rând.';

  @override
  String get winVerifyBadCommit =>
      'Numărul secret nu corespunde amprentei publicate înainte de înscriere.';

  @override
  String get winVerifyOk =>
      'Numărul secret corespunde amprentei, iar ordinea calculată pe telefonul tău coincide exact cu cea publicată.';

  @override
  String get winVerifyBadOrder =>
      'Numărul secret este corect, dar ordinea publicată nu corespunde calculului!';

  @override
  String get winVerifyTitle => 'Nu te încrede în nimeni: verifică singur';

  @override
  String get winVerifyBody =>
      'Acesta este numărul secret dezvăluit după tragere. Telefonul tău calculează ordinea din el fără a întreba serverul.';

  @override
  String get winVerifyButton => 'Recalculează pe telefonul meu';

  @override
  String get counterTitle => 'Verificare la ghișeu';

  @override
  String get counterCode => 'Codul programării';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel prezentat';
  }

  @override
  String get counterCheck => 'Verifică';

  @override
  String get counterValid => 'Programare validă';

  @override
  String get counterNoMatch =>
      'Nicio potrivire: codul e greșit, anulat sau nu aparține acestei persoane.';

  @override
  String get adminNewOrg => 'Organizație nouă';

  @override
  String get adminNewOrgIntro =>
      'Aplicația funcționează pentru orice organizație care face programări. Ajută cel mai mult când cererea depășește ce poți servi: tragerea la sorți pune capăt goanei, rezervărilor cu boți și revânzării intervalelor.';

  @override
  String get adminOrgDetails => 'Detaliile organizației';

  @override
  String get adminOrgName => 'Numele organizației';

  @override
  String get adminOrgNameHint => 'Clinica Dr. Sami';

  @override
  String get adminEnterName => 'Introdu numele';

  @override
  String get adminShareCode => 'Cod de partajare';

  @override
  String get adminShareCodeHelper => 'Clienții tastează acest cod';

  @override
  String get adminSlugInvalid =>
      'Litere englezești mici, cifre și cratime (3–30)';

  @override
  String get adminShortDescOptional => 'Descriere scurtă (opțional)';

  @override
  String get adminCreate => 'Creează';

  @override
  String get adminShareTitle => 'Partajează organizația cu clienții';

  @override
  String get adminShareHint =>
      'Clienții tastează acest cod în \"Găsește o organizație\".';

  @override
  String get adminServices => 'Servicii';

  @override
  String get adminNoServices => 'Încă nu există servicii';

  @override
  String get adminEdit => 'Editează';

  @override
  String get adminOpenWindowTooltip => 'Deschide o fereastră de înscriere';

  @override
  String get adminAddService => 'Adaugă serviciu';

  @override
  String get adminTeam => 'Echipă';

  @override
  String get adminTeamHelp =>
      'Personalul verifică programările la ghișeu și le anulează pe cele neonorate. Administratorii gestionează tot. Persoana trebuie să se conecteze o dată în aplicație înainte de a fi adăugată.';

  @override
  String get adminEmail => 'E-mail';

  @override
  String get adminRoleStaff => 'Personal';

  @override
  String get adminRoleAdmin => 'Administrator';

  @override
  String get adminRoleCustomer => 'Client';

  @override
  String get adminAdded => 'Adăugat';

  @override
  String get adminAdd => 'Adaugă';

  @override
  String get adminNewService => 'Serviciu nou';

  @override
  String get adminEditService => 'Editează serviciul';

  @override
  String get adminServiceDetails => 'Detaliile serviciului';

  @override
  String get adminServiceName => 'Numele serviciului';

  @override
  String get adminServiceNameHint => 'Prima vizită';

  @override
  String get adminBranchOptional => 'Filială sau locație (opțional)';

  @override
  String get adminDescOptional => 'Descriere (opțional)';

  @override
  String get adminAllocationMode => 'Cum se alocă intervalele';

  @override
  String get adminPreventDuplicates => 'Împiedică înscrierea dublă';

  @override
  String get adminPreventDuplicatesHelp =>
      'Întotdeauna: o înscriere per cont. Poți cere și un număr verificat la ghișeu, ca o persoană să nu se poată înscrie cu mai multe conturi.';

  @override
  String get adminRequireId => 'Cere clientului un număr de identificare';

  @override
  String get adminFieldName => 'Numele câmpului';

  @override
  String get adminFieldNameHint => 'CNP, număr de dosar, număr matricol…';

  @override
  String get adminEnterFieldName => 'Introdu numele câmpului';

  @override
  String get adminSave => 'Salvează';

  @override
  String get adminSaved => 'Salvat';

  @override
  String adminWindowTitle(String name) {
    return 'Fereastră: $name';
  }

  @override
  String get adminWhenCloses => 'Când se închide înscrierea?';

  @override
  String get adminFifoCloseHint =>
      'Poți aloca intervalele și mai devreme din pagina ferestrei.';

  @override
  String get adminLotteryCloseHint =>
      'Apoi apasă \"Efectuează tragerea\" în pagina ferestrei. O poți efectua și mai devreme.';

  @override
  String get adminSlotsToHandOut => 'Intervale de alocat';

  @override
  String adminFromDay(String date) {
    return 'De la $date';
  }

  @override
  String get adminDaysCount => 'Număr de zile';

  @override
  String adminFromTime(String time) {
    return 'De la $time';
  }

  @override
  String adminToTime(String time) {
    return 'Până la $time';
  }

  @override
  String get adminSlotLength => 'Durata intervalului';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de minute',
      few: '$count minute',
      one: '$count minut',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total: $count de intervale',
      few: 'Total: $count intervale',
      one: 'Total: $count interval',
      zero: 'Niciun interval',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Primul interval trebuie să fie după închiderea înscrierii.';

  @override
  String adminMaxSlots(int max) {
    return 'Cel mult $max intervale per fereastră.';
  }

  @override
  String adminMoreSlots(int count) {
    return 'încă +$count';
  }

  @override
  String get adminRegistrationOpened => 'Înscriere deschisă';

  @override
  String get adminOpenAndPublish =>
      'Deschide înscrierea și publică amprenta secretului';

  @override
  String get plansNameFree => 'Gratuit';

  @override
  String get plansNameFair => 'Echitabil';

  @override
  String get plansNameSeniority => 'Vechime';

  @override
  String get plansTitle => 'Planuri și prețuri';

  @override
  String get plansHero =>
      'Organizația plătește planul. Clienții se înscriu întotdeauna gratuit.';

  @override
  String plansCurrentIs(String plan) {
    return 'Planul actual: $plan';
  }

  @override
  String get plansCurrent => 'Planul actual';

  @override
  String get plansUpgrade => 'Upgrade';

  @override
  String get plansChoose => 'Alege';

  @override
  String plansUpgraded(String plan) {
    return 'Organizația ta are acum planul $plan';
  }

  @override
  String get plansFreePrice => 'Gratuit';

  @override
  String plansPerMonth(String price) {
    return '$price / lună';
  }

  @override
  String get plansSuitsFree =>
      'Pentru locuri unde cererea depășește rar intervalele: primul venit, primul servit.';

  @override
  String get plansSuitsFair =>
      'Pentru locuri aglomerate unde oamenii se întrec pentru intervale: o tragere la sorți echitabilă și verificabilă oprește cursa și boții.';

  @override
  String get plansSuitsSeniority =>
      'Pentru intervale rare unde unii pierd mereu: cei care au așteptat cel mai mult primesc o tură garantată.';

  @override
  String get plansFeatFifo => 'Primul venit, primul servit';

  @override
  String get plansFeatOneEntry => 'O înscriere per act de identitate';

  @override
  String get plansFeatSlotOwner =>
      'Intervalul e legat de titular, verificat la ghișeu';

  @override
  String get plansFeatReassign => 'Intervalele anulate sunt realocate automat';

  @override
  String get plansFeatLottery =>
      'Tragere la sorți: fără cursă în secunda deschiderii';

  @override
  String get plansFeatWeighted =>
      'Tragere la sorți ponderată (grupurile prioritare au mai multe șanse)';

  @override
  String get plansFeatVerifiable => 'Tragere verificabilă de oricine';

  @override
  String get plansFeatNoSprint =>
      'Fără sprint în secunda în care se deschid înscrierile';

  @override
  String get plansFeatBots => 'Boții au o singură înscriere, ca toată lumea';

  @override
  String get plansFeatSeniority =>
      'Tragere la sorți cu vechime: după N pierderi la rând, un interval garantat';

  @override
  String get plansFeatNoShow => 'Cei care lipsesc sunt blocați 14 zile';

  @override
  String get plansCompareTitle => 'Comparație echitabilă';

  @override
  String get plansRowPrice => 'Înscriere gratuită pentru clienți';

  @override
  String get plansRowOneEntry => 'O înscriere per persoană';

  @override
  String get plansRowNoRace => 'Fără cursă în prima secundă';

  @override
  String get plansRowBots => 'Boții nu au avantaj';

  @override
  String get plansRowVerifiable => 'Rezultatul poate fi verificat';

  @override
  String get plansRowPriority => 'Răsplătește pe cei care au așteptat';

  @override
  String get plansRowLosers => 'Interval garantat după pierderi repetate';

  @override
  String get plansRowNoShow => 'Penalizare pentru absenți';

  @override
  String get plansCompareLegend =>
      '✓ inclus · ◐ parțial (tragerea ponderată dă mai multe șanse, nu o garanție) · ✗ neinclus';

  @override
  String get plansNote =>
      'Clienții se înscriu întotdeauna gratuit. Abonamentele se reînnoiesc lunar prin Google Play și pot fi anulate oricând.';

  @override
  String get plansTestMode => 'Mod de test: fără plată reală';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Planul decide ce moduri de alocare pot folosi serviciile tale.';

  @override
  String get adminPlansButton => 'Planuri și prețuri';

  @override
  String adminNeedsPlan(String plan) {
    return 'necesită $plan';
  }

  @override
  String get adminSeniorTitle => 'Vechime la așteptare';

  @override
  String get adminSeniorAfter => 'Pierderi până la un interval garantat';

  @override
  String get adminSeniorAfterHelp =>
      'Cine a pierdut atâtea trageri la rând primește primul un interval (2–10).';

  @override
  String get adminSeniorShare => '% maxim de intervale garantate';

  @override
  String get adminSeniorShareHelp =>
      'Restul se trag la sorți ca de obicei (10–100).';

  @override
  String get adminSeniorDays => 'Zile până expiră pierderile';

  @override
  String get adminSeniorDaysHelp =>
      'Pierderile mai vechi nu mai contează (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Cei care ratează intervalul sunt blocați 14 zile; personalul marchează absențele la ghișeu.';

  @override
  String get adminSeniorNeedsId =>
      'Necesar pentru vechime, ca pierderile să urmeze persoana.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Introdu un număr întreg de la $min la $max';
  }

  @override
  String get aboutPlansTitle => 'Planuri';

  @override
  String get aboutPlansBody =>
      'Organizațiile aleg un plan; clienții se înscriu întotdeauna gratuit.';

  @override
  String get aboutPlanFree => 'primul venit, primul servit.';

  @override
  String get aboutPlanFair =>
      'pe lună: tragere la sorți, tragere ponderată, tragere verificabilă, fără cursă, boții au o singură înscriere.';

  @override
  String get aboutPlanSeniority =>
      'pe lună: tot ce include Echitabil, plus un interval garantat după pierderi repetate și blocarea absenților.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Vechime la așteptare: oricine a pierdut $after trageri la rând primește de data aceasta un interval garantat. Până la $share% din intervale merg la cei care așteaptă de cel mai mult timp, restul prin tragere la sorți.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ai așteptat $n de runde.',
      few: 'Ai așteptat $n runde.',
      one: 'Ai așteptat 1 rundă.',
      zero: 'Nu ai pierdut încă nicio tragere.',
    );
    return '$_temp0 După $after pierderi la rând, intervalul tău e garantat.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n din $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Te califici pentru un interval garantat în această rundă (până la $share% din intervale merg la cei care așteaptă de cel mai mult timp).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vechime · a așteptat $n de runde',
      few: 'Vechime · a așteptat $n runde',
      one: 'Vechime · a așteptat 1 rundă',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Rândurile marcate Vechime sunt clasate primele (cele mai multe pierderi întâi), apoi toți ceilalți după scorul tragerii. Verificarea recalculează și asta.';

  @override
  String get counterMarkNoShow => 'Marchează ca absent';

  @override
  String get counterNoShowTitle => 'Marchezi ca absent?';

  @override
  String get counterNoShowBody =>
      'Folosește doar dacă persoana nu a venit. În modul cu vechime va fi blocată la acest serviciu 14 zile.';

  @override
  String get counterNoShowDone => 'Marcat ca absent';

  @override
  String get counterNoShowFailed => 'Nicio programare potrivită de marcat';
}
