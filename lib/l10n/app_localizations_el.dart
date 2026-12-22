// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'Δίκαιη Σειρά';

  @override
  String get notConfigured =>
      'Αυτή η έκδοση δεν έχει διεύθυνση διακομιστή.\nΚάντε νέα έκδοση με SUPABASE_URL και SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Αντιγραφή';

  @override
  String get copied => 'Αντιγράφηκε';

  @override
  String get retry => 'Δοκιμάστε ξανά';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get confirm => 'Επιβεβαίωση';

  @override
  String get language => 'Γλώσσα';

  @override
  String get systemLanguage => 'Γλώσσα συσκευής';

  @override
  String get modeLottery => 'Κλήρωση';

  @override
  String get modeWeighted => 'Σταθμισμένη κλήρωση';

  @override
  String get modeFifo => 'Με σειρά προτεραιότητας';

  @override
  String get modeLotteryHelp =>
      'Όλοι εγγράφονται μέσα σε μια περίοδο και μετά γίνεται κλήρωση που μπορεί να ελέγξει ο καθένας. Η ώρα εγγραφής δεν έχει σημασία.';

  @override
  String get modeWeightedHelp =>
      'Όπως η κλήρωση, αλλά όσοι έχασαν σε προηγούμενα παράθυρα έχουν μεγαλύτερη πιθανότητα (έως 5 φορές).';

  @override
  String get modeFifoHelp =>
      'Όποιος εγγραφεί πρώτος παίρνει το πρώτο ραντεβού. Κατάλληλο όταν υπάρχουν ραντεβού για όλους.';

  @override
  String get errNotAllowed => 'Δεν έχετε δικαίωμα για αυτή την ενέργεια.';

  @override
  String get errWindowClosed => 'Το παράθυρο εγγραφών έχει κλείσει.';

  @override
  String get errWindowOpen =>
      'Αυτή η υπηρεσία έχει ήδη ανοιχτό παράθυρο. Κάντε πρώτα την κλήρωσή του.';

  @override
  String get errUserNotFound =>
      'Δεν υπάρχει χρήστης με αυτό το email. Πρέπει πρώτα να συνδεθεί μία φορά στην εφαρμογή.';

  @override
  String get errInvalidInput => 'Μη έγκυρα στοιχεία. Ελέγξτε τα πεδία.';

  @override
  String get errSignIn => 'Συνδεθείτε πρώτα.';

  @override
  String get errSlugTaken =>
      'Αυτός ο κωδικός οργανισμού χρησιμοποιείται ήδη. Επιλέξτε άλλον.';

  @override
  String get errSlugFormat =>
      'Κωδικός: πεζά αγγλικά γράμματα, ψηφία και παύλες, 3 έως 30 χαρακτήρες.';

  @override
  String get errLogin => 'Λάθος email ή κωδικός πρόσβασης.';

  @override
  String get errOffline => 'Δεν υπάρχει σύνδεση στο διαδίκτυο.';

  @override
  String errGeneric(String details) {
    return 'Κάτι πήγε στραβά: $details';
  }

  @override
  String get modeSeniority => 'Κλήρωση με αρχαιότητα αναμονής';

  @override
  String get modeSeniorityHelp =>
      'Κλήρωση, αλλά όποιος έχει χάσει πολλές φορές στη σειρά παίρνει εγγυημένο ραντεβού την επόμενη φορά. Κανείς δεν περιμένει για πάντα.';

  @override
  String get errPlanRequired =>
      'Αυτός ο τρόπος κατανομής δεν περιλαμβάνεται στο πρόγραμμα του οργανισμού σας. Αναβαθμίστε πρώτα το πρόγραμμα.';

  @override
  String get errNoShowPenalty =>
      'Δεν ήρθατε στο τελευταίο σας ραντεβού, οπότε δεν μπορείτε να εγγραφείτε σε αυτή την υπηρεσία για λίγες ημέρες.';

  @override
  String get errIdRequired =>
      'Η λειτουργία αρχαιότητας χρειάζεται πεδίο ταυτότητας (π.χ. αριθμό ταυτότητας) ώστε κάθε άτομο να μετράται μία φορά.';

  @override
  String get errPlanLimit =>
      'Φτάσατε στο όριο του προγράμματός σας. Αναβαθμίστε το πρόγραμμα για να προσθέσετε περισσότερα.';

  @override
  String get plansNameBusiness => 'Επιχειρήσεις';

  @override
  String get plansSuitsBusiness =>
      'Για μεγάλα κέντρα που εξυπηρετούν χιλιάδες πελάτες κάθε μήνα.';

  @override
  String plansMonthly(String n) {
    return 'Έως $n εγγραφές τον μήνα';
  }

  @override
  String get plansMonthlyUnlimited => 'Απεριόριστες εγγραφές';

  @override
  String get plansVolumeNote =>
      'Η τιμή ακολουθεί το μέγεθός σας: όταν οι πελάτες ξεπεράσουν το πρόγραμμα, περνάτε στο επόμενο. Κανένας πελάτης δεν απορρίπτεται.';

  @override
  String usageOf(String used, String limit) {
    return 'Αυτόν τον μήνα: $used από $limit εγγραφές';
  }

  @override
  String usageUnlimited(String used) {
    return 'Αυτόν τον μήνα: $used εγγραφές';
  }

  @override
  String get usageNear =>
      'Χρησιμοποιήσατε το μεγαλύτερο μέρος του προγράμματος αυτόν τον μήνα. Αναβαθμίστε για να συνεχίσετε να ανοίγετε παράθυρα.';

  @override
  String usageGrace(String date) {
    return 'Ξεπεράσατε το όριο του προγράμματος. Οι πελάτες μπορούν ακόμη να εγγράφονται και μπορείτε να ανοίγετε νέα παράθυρα έως $date. Μετά αναβαθμίστε.';
  }

  @override
  String get usageBlocked =>
      'Ξεπεράσατε το όριο του προγράμματος. Αναβαθμίστε για να ανοίξετε νέα παράθυρα. Τα ανοιχτά παράθυρα και τα ραντεβού δεν επηρεάζονται.';

  @override
  String get errStoreUnavailable =>
      'Το Google Play δεν είναι διαθέσιμο σε αυτή τη συσκευή. Εγκαταστήστε ή ενημερώστε το Google Play και δοκιμάστε ξανά.';

  @override
  String get homeNavEntries => 'Ραντεβού';

  @override
  String get homeNavOrgs => 'Οργανισμοί';

  @override
  String get homeNavAbout => 'Σχετικά';

  @override
  String get aboutDeleteAccount => 'Διαγραφή λογαριασμού';

  @override
  String get aboutDeleteTitle => 'Διαγραφή λογαριασμού;';

  @override
  String get aboutDeleteBody =>
      'Ο λογαριασμός και οι εγγραφές σας θα διαγραφούν οριστικά, μαζί με κάθε οργανισμό όπου είστε ο μόνος διαχειριστής. Δεν αναιρείται.';

  @override
  String get authTagline =>
      'Ραντεβού χωρίς αγώνα δρόμου και χωρίς μεσάζοντες, για κάθε οργανισμό που κλείνει ραντεβού.';

  @override
  String get authConfirmSent =>
      'Στείλαμε σύνδεσμο επιβεβαίωσης στο email σας. Ανοίξτε τον σε αυτό το τηλέφωνο και η εφαρμογή θα σας συνδέσει.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Μη έγκυρο email';

  @override
  String get authPassword => 'Κωδικός πρόσβασης';

  @override
  String authPasswordShort(int count) {
    return 'Τουλάχιστον $count χαρακτήρες';
  }

  @override
  String get authSignUp => 'Δημιουργία λογαριασμού';

  @override
  String get authSignIn => 'Σύνδεση';

  @override
  String get authHaveAccount => 'Έχω λογαριασμό: σύνδεση';

  @override
  String get authNoAccount => 'Δεν έχω λογαριασμό: δημιουργία';

  @override
  String get homeTabExplore => 'Αναζήτηση';

  @override
  String get homeTabEntries => 'Τα ραντεβού μου';

  @override
  String get homeTabOrgs => 'Οργανισμοί μου';

  @override
  String get homeTabAbout => 'Σχετικά';

  @override
  String get homeExploreTitle => 'Βρείτε έναν οργανισμό';

  @override
  String get homeExploreHero =>
      'Γεια! Εισαγάγετε τον κωδικό ενός οργανισμού για να δείτε τις υπηρεσίες του και να εγγραφείτε.';

  @override
  String get homeEnterCode => 'Εισαγάγετε τον κωδικό οργανισμού';

  @override
  String get homeEnterCodeHelp =>
      'Ο οργανισμός σάς δίνει έναν κωδικό όπως clinic-sami ή έναν κωδικό QR για σάρωση.';

  @override
  String get homeOpen => 'Άνοιγμα';

  @override
  String get homeExploreNote =>
      'Γενική εφαρμογή για κάθε οργανισμό, πιο χρήσιμη όταν η ζήτηση ξεπερνά τα διαθέσιμα ραντεβού. Λεπτομέρειες στο \"Σχετικά\".';

  @override
  String get homeEntriesHero =>
      'Όλα τα ραντεβού για τα οποία εγγραφήκατε και το αποτέλεσμά τους.';

  @override
  String get homeEntriesEmpty => 'Δεν έχετε εγγραφεί ακόμη σε κανένα ραντεβού.';

  @override
  String get homeStatusCancelled => 'Ακυρώθηκε';

  @override
  String homeStatusRegistered(String time) {
    return 'Εγγεγραμμένος · κλήρωση $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Το ραντεβού σας: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Λίστα αναμονής · θέση $rank';
  }

  @override
  String get homeOrgsHero =>
      'Οργανισμοί που διαχειρίζεστε ή στους οποίους εργάζεστε.';

  @override
  String get homeRoleAdmin => 'Διαχειριστής';

  @override
  String get homeRoleStaff => 'Προσωπικό';

  @override
  String get homeOrgsEmpty =>
      'Δεν διαχειρίζεστε κανέναν οργανισμό. Αν κλείνετε ραντεβού για πελάτες, δημιουργήστε τον δικό σας.';

  @override
  String get homeCreateOrg => 'Δημιουργία νέου οργανισμού';

  @override
  String get aboutHero =>
      'Δίκαια ραντεβού: χωρίς αγώνα δρόμου, χωρίς bots, χωρίς μεσάζοντες.';

  @override
  String get aboutWhoTitle => 'Για ποιον είναι η εφαρμογή;';

  @override
  String get aboutWhoBody =>
      'Για κάθε οργανισμό που κλείνει ραντεβού για πελάτες: ιατρείο, πανεπιστήμιο, κέντρο εκπαίδευσης, κατάστημα, γραφείο εξυπηρέτησης ή δημόσια υπηρεσία.';

  @override
  String get aboutWhereTitle => 'Πού βοηθά περισσότερο;';

  @override
  String get aboutWhereBody =>
      'Όταν η ζήτηση ξεπερνά τα διαθέσιμα ραντεβού, ο κόσμος τρέχει από το πρώτο δευτερόλεπτο, τα bots αρπάζουν τα ραντεβού και οι μεσάζοντες τα μεταπωλούν:';

  @override
  String get aboutWhereList =>
      '• Ένας γιατρός κλεισμένος για μήνες\n• Εγγραφή σε μαθήματα με περιορισμένες θέσεις\n• Μια περιορισμένη κυκλοφορία προϊόντος\n• Μια πολυσύχναστη δημόσια υπηρεσία';

  @override
  String get aboutWhenNotTitle => 'Πότε δεν τη χρειάζεστε;';

  @override
  String get aboutWhenNotBody =>
      'Αν τα ραντεβού φτάνουν για όλους, αρκεί οποιαδήποτε συνηθισμένη εφαρμογή κρατήσεων. Μπορείτε επίσης να επιλέξετε εδώ \"με σειρά προτεραιότητας\" και λειτουργεί σαν κανονική κράτηση.';

  @override
  String get aboutHowTitle => 'Πώς λειτουργεί;';

  @override
  String get aboutHowBody =>
      '1. Ο οργανισμός ανοίγει ένα παράθυρο εγγραφών και δημοσιεύει το αποτύπωμα ενός μυστικού αριθμού πριν ξεκινήσουν οι εγγραφές.\n2. Όλοι εγγράφονται μία φορά, οποιαδήποτε στιγμή μέσα στο παράθυρο. Η ταχύτητα δεν βοηθά.\n3. Μετά το κλείσιμο γίνεται η κλήρωση και αποκαλύπτεται το μυστικό, ώστε ο καθένας να επαναλάβει τον υπολογισμό στο τηλέφωνό του και να πάρει το ίδιο αποτέλεσμα.\n4. Ένα ραντεβού ανήκει στον κάτοχό του και δεν μεταβιβάζεται. Αν ακυρωθεί, πηγαίνει αυτόματα στον επόμενο στη σειρά.';

  @override
  String get aboutFairTitle =>
      'Γιατί όχι με σειρά προτεραιότητας; Είναι δίκαιη η κλήρωση;';

  @override
  String get aboutFairBody =>
      '• Όταν τα ραντεβού είναι λιγότερα από τους αιτούντες, η σειρά προτεραιότητας ευνοεί τα bots, το γρηγορότερο ίντερνετ και τους μεσάζοντες που αρπάζουν κάθε ραντεβού στο πρώτο δευτερόλεπτο και το μεταπωλούν.\n• Στην κλήρωση, όλοι όσοι εγγράφονται πριν από την προθεσμία έχουν ακριβώς την ίδια πιθανότητα. Η νωρίς εγγραφή δεν κερδίζει τίποτα και η αργή δεν χάνει τίποτα· η προθεσμία είναι δημόσια.\n• Στη σταθμισμένη λειτουργία, όσοι έχασαν παλαιότερα παίρνουν επιπλέον πιθανότητες, έως 5x.\n• Ο καθένας μπορεί να επαληθεύσει μόνος του την κλήρωση.\n• Αν υπάρχουν ραντεβού για όλους, ο οργανισμός μπορεί να επιλέξει \"με σειρά προτεραιότητας\".';

  @override
  String get aboutSignOut => 'Αποσύνδεση';

  @override
  String get orgTitle => 'Οργανισμός';

  @override
  String get orgNotFound => 'Δεν υπάρχει οργανισμός με αυτόν τον κωδικό.';

  @override
  String get orgYouAdmin => 'Διαχειρίζεστε αυτόν τον οργανισμό';

  @override
  String get orgYouStaff => 'Εργάζεστε σε αυτόν τον οργανισμό';

  @override
  String get orgManage => 'Διαχείριση οργανισμού και υπηρεσιών';

  @override
  String get orgNoServices => 'Δεν υπάρχουν ακόμη υπηρεσίες.';

  @override
  String get orgNoWindow => 'Κανένα παράθυρο εγγραφών αυτή τη στιγμή';

  @override
  String orgDrawn(String slots) {
    return 'Η κλήρωση έγινε · $slots ραντεβού';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Εγγραφές ανοιχτές έως $time · $slots ραντεβού · $count εγγεγραμμένοι';
  }

  @override
  String get orgClosed => 'Οι εγγραφές έληξαν · αναμονή κλήρωσης';

  @override
  String get orgOpen => 'Ανοιχτό';

  @override
  String get orgClosedChip => 'Κλειστό';

  @override
  String get winTitle => 'Ραντεβού';

  @override
  String get winDrawn => 'Η κλήρωση έγινε';

  @override
  String get winOpen => 'Εγγραφές ανοιχτές';

  @override
  String get winClosed => 'Εγγραφές κλειστές';

  @override
  String winClosesAt(String time) {
    return 'Λήξη εγγραφών: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Οι εγγραφές έκλεισαν: $time';
  }

  @override
  String get winCommitLabel =>
      'Αποτύπωμα του μυστικού αριθμού, δημοσιευμένο πριν από τις εγγραφές';

  @override
  String get winCloseAndAssign => 'Κλείσιμο εγγραφών και κατανομή ραντεβού';

  @override
  String get winCloseAndDraw => 'Κλείσιμο εγγραφών και διεξαγωγή κλήρωσης';

  @override
  String get winDrawConfirmTitle => 'Διεξαγωγή κλήρωσης;';

  @override
  String get winDrawConfirmBody =>
      'Οι εγγραφές θα κλείσουν αμέσως. Δεν αναιρείται.';

  @override
  String get winDrawDone => 'Η κλήρωση ολοκληρώθηκε';

  @override
  String get winCounterCheck => 'Έλεγχος στο γκισέ';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Αυτός ο λογαριασμός ή το $idLabel είναι ήδη εγγεγραμμένο. Μία εγγραφή ανά άτομο.';
  }

  @override
  String get winIdentifier => 'αναγνωριστικό';

  @override
  String get winClosedNotRegistered =>
      'Οι εγγραφές έκλεισαν. Δεν εγγραφήκατε σε αυτό το παράθυρο.';

  @override
  String get winRegisterOnce => 'Εγγραφείτε μία φορά';

  @override
  String get winNoRush =>
      'Δεν χρειάζεται βιασύνη: ο πρώτος που εγγράφεται είναι ίσος με τον τελευταίο.';

  @override
  String get winFullName => 'Ονοματεπώνυμο';

  @override
  String get winEnterName => 'Εισαγάγετε το όνομά σας';

  @override
  String get winIdentHelper =>
      'Αποθηκεύεται ως κρυπτογραφημένο αποτύπωμα, όχι ως αριθμός. Θα σας ζητηθεί στο γκισέ.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Εισαγάγετε $idLabel';
  }

  @override
  String get winRegister => 'Εγγραφή';

  @override
  String get winYouCancelled =>
      'Ακυρώσατε την εγγραφή σας σε αυτό το παράθυρο.';

  @override
  String get winCancelConfirmTitle => 'Ακύρωση εγγραφής;';

  @override
  String get winCancelLoseSlot =>
      'Το ραντεβού σας θα πάει στον επόμενο στη σειρά και δεν θα μπορεί να ανακτηθεί.';

  @override
  String get winCancelNoDraw => 'Δεν θα συμμετάσχετε στην κλήρωση.';

  @override
  String get winCancelled => 'Ακυρώθηκε';

  @override
  String get winCancelMine => 'Ακύρωση της εγγραφής μου';

  @override
  String get winYouAreRegistered => 'Είστε εγγεγραμμένος';

  @override
  String winDrawAfter(String time) {
    return 'Η κλήρωση γίνεται μετά τις $time. Επιστρέψτε τότε για να δείτε το αποτέλεσμα.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Έχετε $count πιθανότητες επειδή δεν κερδίσατε σε προηγούμενα παράθυρα.',
      one: 'Έχετε 1 πιθανότητα',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Είστε στη λίστα αναμονής';

  @override
  String winWaitlistRank(int rank) {
    return 'Η θέση σας είναι $rank. Αν κάποιος μπροστά σας ακυρώσει, το ραντεβού του περνά αυτόματα σε εσάς.';
  }

  @override
  String get winYouGotSlot => 'Έχετε ραντεβού';

  @override
  String get winShowCode =>
      'Δείξτε αυτόν τον κωδικό στο γκισέ. Δεν μεταβιβάζεται σε άλλον.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Δείξτε αυτόν τον κωδικό μαζί με το $idLabel σας στο γκισέ. Δεν μεταβιβάζεται σε άλλον.';
  }

  @override
  String get winStatAttempts => 'Αιτήματα που στάλθηκαν';

  @override
  String get winStatRegistered => 'Εγγεγραμμένοι';

  @override
  String get winStatRejected => 'Απορριφθέντα διπλότυπα';

  @override
  String get winStatSlots => 'Διαθέσιμα ραντεβού';

  @override
  String get winBoardTitle => 'Δημόσιο αποτέλεσμα';

  @override
  String get winBoardHint =>
      'Πατήστε παρατεταμένα ένα όνομα για να ακυρώσετε το ραντεβού του (π.χ. δεν εμφανίστηκε).';

  @override
  String get winBoardEmpty => 'Δεν εγγράφηκε κανείς.';

  @override
  String get winStatusCancelled => 'Ακυρώθηκε';

  @override
  String get winStatusWaitlist => 'Λίστα αναμονής';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count πιθανότητες',
      one: '1 πιθανότητα',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Εσείς';

  @override
  String winCancelEntryTitle(String name) {
    return 'Ακύρωση του ραντεβού του/της $name;';
  }

  @override
  String get winCancelEntryBody => 'Θα πάει στον επόμενο στη σειρά.';

  @override
  String get winVerifyBadCommit =>
      'Ο μυστικός αριθμός δεν ταιριάζει με το αποτύπωμα που δημοσιεύτηκε πριν από τις εγγραφές.';

  @override
  String get winVerifyOk =>
      'Ο μυστικός αριθμός ταιριάζει με το αποτύπωμα και η σειρά που υπολογίστηκε στο τηλέφωνό σας συμπίπτει ακριβώς με τη δημοσιευμένη.';

  @override
  String get winVerifyBadOrder =>
      'Ο μυστικός αριθμός είναι σωστός, αλλά η δημοσιευμένη σειρά δεν συμφωνεί με τον υπολογισμό!';

  @override
  String get winVerifyTitle => 'Μην εμπιστεύεστε κανέναν: ελέγξτε το μόνοι σας';

  @override
  String get winVerifyBody =>
      'Αυτός είναι ο μυστικός αριθμός που αποκαλύφθηκε μετά την κλήρωση. Το τηλέφωνό σας υπολογίζει τη σειρά από αυτόν χωρίς να ρωτήσει τον διακομιστή.';

  @override
  String get winVerifyButton => 'Επανυπολογισμός στο τηλέφωνό μου';

  @override
  String get counterTitle => 'Έλεγχος στο γκισέ';

  @override
  String get counterCode => 'Κωδικός ραντεβού';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel που επιδείχθηκε';
  }

  @override
  String get counterCheck => 'Έλεγχος';

  @override
  String get counterValid => 'Έγκυρο ραντεβού';

  @override
  String get counterNoMatch =>
      'Καμία αντιστοιχία: ο κωδικός είναι λάθος, ακυρωμένος ή δεν ανήκει σε αυτό το άτομο.';

  @override
  String get adminNewOrg => 'Νέος οργανισμός';

  @override
  String get adminNewOrgIntro =>
      'Η εφαρμογή λειτουργεί για κάθε οργανισμό που κλείνει ραντεβού. Βοηθά περισσότερο όταν η ζήτηση ξεπερνά όσα μπορείτε να εξυπηρετήσετε: η κλήρωση τερματίζει τον αγώνα δρόμου, τις κρατήσεις από bots και τη μεταπώληση ραντεβού.';

  @override
  String get adminOrgDetails => 'Στοιχεία οργανισμού';

  @override
  String get adminOrgName => 'Όνομα οργανισμού';

  @override
  String get adminOrgNameHint => 'Ιατρείο Δρ. Σάμι';

  @override
  String get adminEnterName => 'Εισαγάγετε το όνομα';

  @override
  String get adminShareCode => 'Κωδικός κοινοποίησης';

  @override
  String get adminShareCodeHelper =>
      'Οι πελάτες πληκτρολογούν αυτόν τον κωδικό';

  @override
  String get adminSlugInvalid =>
      'Πεζά αγγλικά γράμματα, ψηφία και παύλες (3–30)';

  @override
  String get adminShortDescOptional => 'Σύντομη περιγραφή (προαιρετικά)';

  @override
  String get adminCreate => 'Δημιουργία';

  @override
  String get adminShareTitle => 'Κοινοποιήστε τον οργανισμό σας στους πελάτες';

  @override
  String get adminShareHint =>
      'Οι πελάτες πληκτρολογούν αυτόν τον κωδικό στο \"Βρείτε έναν οργανισμό\".';

  @override
  String get adminServices => 'Υπηρεσίες';

  @override
  String get adminNoServices => 'Δεν υπάρχουν ακόμη υπηρεσίες';

  @override
  String get adminEdit => 'Επεξεργασία';

  @override
  String get adminOpenWindowTooltip => 'Άνοιγμα παραθύρου εγγραφών';

  @override
  String get adminAddService => 'Προσθήκη υπηρεσίας';

  @override
  String get adminTeam => 'Ομάδα';

  @override
  String get adminTeamHelp =>
      'Το προσωπικό ελέγχει τα ραντεβού στο γκισέ και ακυρώνει όσους δεν εμφανίζονται. Οι διαχειριστές διαχειρίζονται τα πάντα. Το άτομο πρέπει να συνδεθεί μία φορά στην εφαρμογή πριν προστεθεί.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Προσωπικό';

  @override
  String get adminRoleAdmin => 'Διαχειριστής';

  @override
  String get adminRoleCustomer => 'Πελάτης';

  @override
  String get adminAdded => 'Προστέθηκε';

  @override
  String get adminAdd => 'Προσθήκη';

  @override
  String get adminNewService => 'Νέα υπηρεσία';

  @override
  String get adminEditService => 'Επεξεργασία υπηρεσίας';

  @override
  String get adminServiceDetails => 'Στοιχεία υπηρεσίας';

  @override
  String get adminServiceName => 'Όνομα υπηρεσίας';

  @override
  String get adminServiceNameHint => 'Πρώτη επίσκεψη';

  @override
  String get adminBranchOptional => 'Κατάστημα ή τοποθεσία (προαιρετικά)';

  @override
  String get adminDescOptional => 'Περιγραφή (προαιρετικά)';

  @override
  String get adminAllocationMode => 'Πώς κατανέμονται τα ραντεβού';

  @override
  String get adminPreventDuplicates => 'Αποτροπή διπλής εγγραφής';

  @override
  String get adminPreventDuplicatesHelp =>
      'Πάντα: μία εγγραφή ανά λογαριασμό. Μπορείτε επίσης να ζητάτε έναν αριθμό που ελέγχεται στο γκισέ, ώστε ένα άτομο να μην εγγράφεται με πολλούς λογαριασμούς.';

  @override
  String get adminRequireId => 'Ζητήστε από τον πελάτη αριθμό ταυτότητας';

  @override
  String get adminFieldName => 'Όνομα πεδίου';

  @override
  String get adminFieldNameHint =>
      'Αριθμός ταυτότητας, αριθμός φακέλου, αριθμός μητρώου…';

  @override
  String get adminEnterFieldName => 'Εισαγάγετε το όνομα πεδίου';

  @override
  String get adminSave => 'Αποθήκευση';

  @override
  String get adminSaved => 'Αποθηκεύτηκε';

  @override
  String adminWindowTitle(String name) {
    return 'Παράθυρο: $name';
  }

  @override
  String get adminWhenCloses => 'Πότε κλείνουν οι εγγραφές;';

  @override
  String get adminFifoCloseHint =>
      'Μπορείτε επίσης να μοιράσετε τα ραντεβού νωρίτερα από τη σελίδα του παραθύρου.';

  @override
  String get adminLotteryCloseHint =>
      'Μετά πατήστε \"Διεξαγωγή κλήρωσης\" στη σελίδα του παραθύρου. Μπορείτε να την κάνετε και νωρίτερα.';

  @override
  String get adminSlotsToHandOut => 'Ραντεβού προς διάθεση';

  @override
  String adminFromDay(String date) {
    return 'Από $date';
  }

  @override
  String get adminDaysCount => 'Αριθμός ημερών';

  @override
  String adminFromTime(String time) {
    return 'Από $time';
  }

  @override
  String adminToTime(String time) {
    return 'Έως $time';
  }

  @override
  String get adminSlotLength => 'Διάρκεια ραντεβού';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count λεπτά',
      one: '1 λεπτό',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Σύνολο: $count ραντεβού',
      one: 'Σύνολο: 1 ραντεβού',
      zero: 'Κανένα ραντεβού',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Το πρώτο ραντεβού πρέπει να είναι μετά το κλείσιμο των εγγραφών.';

  @override
  String adminMaxSlots(int max) {
    return 'Έως $max ραντεβού ανά παράθυρο.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count ακόμη';
  }

  @override
  String get adminRegistrationOpened => 'Οι εγγραφές άνοιξαν';

  @override
  String get adminOpenAndPublish =>
      'Άνοιγμα εγγραφών και δημοσίευση του αποτυπώματος του μυστικού';

  @override
  String get plansNameFree => 'Δωρεάν';

  @override
  String get plansNameFair => 'Δίκαιο';

  @override
  String get plansNameSeniority => 'Αρχαιότητα';

  @override
  String get plansTitle => 'Προγράμματα και τιμές';

  @override
  String get plansHero =>
      'Ο οργανισμός πληρώνει το πρόγραμμα. Οι πελάτες εγγράφονται πάντα δωρεάν.';

  @override
  String plansCurrentIs(String plan) {
    return 'Τρέχον πρόγραμμα: $plan';
  }

  @override
  String get plansCurrent => 'Τρέχον πρόγραμμα';

  @override
  String get plansUpgrade => 'Αναβάθμιση';

  @override
  String get plansChoose => 'Επιλογή';

  @override
  String plansUpgraded(String plan) {
    return 'Ο οργανισμός σας έχει πλέον το πρόγραμμα $plan';
  }

  @override
  String get plansFreePrice => 'Δωρεάν';

  @override
  String plansPerMonth(String price) {
    return '$price / μήνα';
  }

  @override
  String get plansSuitsFree =>
      'Για χώρους όπου η ζήτηση σπάνια ξεπερνά τα ραντεβού: με σειρά προτεραιότητας.';

  @override
  String get plansSuitsFair =>
      'Για πολυσύχναστους χώρους όπου ο κόσμος τρέχει για ραντεβού: μια δίκαιη, ελέγξιμη κλήρωση σταματά τον αγώνα και τα bots.';

  @override
  String get plansSuitsSeniority =>
      'Για λίγα ραντεβού όπου κάποιοι χάνουν συνέχεια: όσοι περίμεναν περισσότερο παίρνουν εγγυημένη σειρά.';

  @override
  String get plansFeatFifo => 'Με σειρά προτεραιότητας';

  @override
  String get plansFeatOneEntry => 'Μία συμμετοχή ανά ταυτότητα';

  @override
  String get plansFeatSlotOwner =>
      'Το ραντεβού δεσμεύεται στον κάτοχό του, ελέγχεται στο γκισέ';

  @override
  String get plansFeatReassign =>
      'Τα ακυρωμένα ραντεβού ανακατανέμονται αυτόματα';

  @override
  String get plansFeatLottery =>
      'Κλήρωση: κανένας αγώνας στο πρώτο δευτερόλεπτο';

  @override
  String get plansFeatWeighted =>
      'Σταθμισμένη κλήρωση (οι ομάδες προτεραιότητας έχουν περισσότερες πιθανότητες)';

  @override
  String get plansFeatVerifiable =>
      'Ελέγξιμη κλήρωση που μπορεί να ελέγξει ο καθένας';

  @override
  String get plansFeatNoSprint =>
      'Κανένα σπριντ τη στιγμή που ανοίγουν οι εγγραφές';

  @override
  String get plansFeatBots => 'Τα bots έχουν μόνο μία συμμετοχή, όπως όλοι';

  @override
  String get plansFeatSeniority =>
      'Κλήρωση με αρχαιότητα αναμονής: μετά από N συνεχόμενες ήττες, εγγυημένο ραντεβού';

  @override
  String get plansFeatNoShow =>
      'Όσοι δεν εμφανίζονται αποκλείονται για 14 ημέρες';

  @override
  String get plansCompareTitle => 'Δίκαιη σύγκριση';

  @override
  String get plansRowPrice => 'Δωρεάν εγγραφή για τους πελάτες';

  @override
  String get plansRowOneEntry => 'Μία συμμετοχή ανά άτομο';

  @override
  String get plansRowNoRace => 'Κανένας αγώνας στο πρώτο δευτερόλεπτο';

  @override
  String get plansRowBots => 'Τα bots δεν έχουν πλεονέκτημα';

  @override
  String get plansRowVerifiable => 'Το αποτέλεσμα μπορεί να ελεγχθεί';

  @override
  String get plansRowPriority => 'Ανταμείβει όσους περίμεναν';

  @override
  String get plansRowLosers =>
      'Εγγυημένο ραντεβού μετά από επανειλημμένες ήττες';

  @override
  String get plansRowNoShow => 'Ποινή για μη εμφάνιση';

  @override
  String get plansCompareLegend =>
      '✓ περιλαμβάνεται · ◐ εν μέρει (η σταθμισμένη κλήρωση δίνει περισσότερες πιθανότητες, όχι εγγύηση) · ✗ δεν περιλαμβάνεται';

  @override
  String get plansNote =>
      'Οι πελάτες εγγράφονται πάντα δωρεάν. Οι συνδρομές ανανεώνονται μηνιαία μέσω Google Play και ακυρώνονται οποιαδήποτε στιγμή.';

  @override
  String get plansTestMode =>
      'Δοκιμαστική λειτουργία: καμία πραγματική πληρωμή';

  @override
  String get adminPlanTitle => 'Πρόγραμμα';

  @override
  String get adminPlanHelp =>
      'Το πρόγραμμά σας καθορίζει ποιους τρόπους κατανομής μπορούν να χρησιμοποιούν οι υπηρεσίες σας.';

  @override
  String get adminPlansButton => 'Προγράμματα και τιμές';

  @override
  String adminNeedsPlan(String plan) {
    return 'απαιτεί $plan';
  }

  @override
  String get adminSeniorTitle => 'Αρχαιότητα αναμονής';

  @override
  String get adminSeniorAfter => 'Ήττες πριν από εγγυημένο ραντεβού';

  @override
  String get adminSeniorAfterHelp =>
      'Όποιος έχασε τόσες κληρώσεις στη σειρά παίρνει πρώτος ραντεβού (2–10).';

  @override
  String get adminSeniorShare => 'Μέγιστο % εγγυημένων ραντεβού';

  @override
  String get adminSeniorShareHelp =>
      'Τα υπόλοιπα κληρώνονται κανονικά (10–100).';

  @override
  String get adminSeniorDays => 'Ημέρες μέχρι να λήξουν οι ήττες';

  @override
  String get adminSeniorDaysHelp =>
      'Παλαιότερες ήττες δεν μετράνε πια (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Όσοι χάνουν το ραντεβού τους αποκλείονται για 14 ημέρες· το προσωπικό σημειώνει τις μη εμφανίσεις στο γκισέ.';

  @override
  String get adminSeniorNeedsId =>
      'Απαιτείται για την αρχαιότητα, ώστε οι ήττες να ακολουθούν το άτομο.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Εισαγάγετε ακέραιο αριθμό από $min έως $max';
  }

  @override
  String get aboutPlansTitle => 'Προγράμματα';

  @override
  String get aboutPlansBody =>
      'Οι οργανισμοί επιλέγουν πρόγραμμα· οι πελάτες εγγράφονται πάντα δωρεάν.';

  @override
  String get aboutPlanFree => 'με σειρά προτεραιότητας.';

  @override
  String get aboutPlanFair =>
      'τον μήνα: κλήρωση, σταθμισμένη κλήρωση, ελέγξιμη κλήρωση, χωρίς αγώνα, τα bots έχουν μία συμμετοχή.';

  @override
  String get aboutPlanSeniority =>
      'τον μήνα: ό,τι έχει το Δίκαιο συν εγγυημένο ραντεβού μετά από επανειλημμένες ήττες και αποκλεισμό όσων δεν εμφανίζονται.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Αρχαιότητα αναμονής: όποιος έχει χάσει $after κληρώσεις στη σειρά παίρνει αυτή τη φορά εγγυημένο ραντεβού. Έως το $share% των ραντεβού πηγαίνει σε όσους περιμένουν περισσότερο, τα υπόλοιπα με κλήρωση.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Έχετε περιμένει $n γύρους.',
      one: 'Έχετε περιμένει 1 γύρο.',
      zero: 'Δεν έχετε χάσει ακόμη καμία κλήρωση.',
    );
    return '$_temp0 Μετά από $after ήττες στη σειρά, το ραντεβού σας είναι εγγυημένο.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n από $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Δικαιούστε εγγυημένο ραντεβού σε αυτόν τον γύρο (έως το $share% των ραντεβού πηγαίνει σε όσους περιμένουν περισσότερο).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Αρχαιότητα · περίμενε $n γύρους',
      one: 'Αρχαιότητα · περίμενε 1 γύρο',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Οι γραμμές με την ένδειξη Αρχαιότητα κατατάσσονται πρώτες (πρώτα όσοι έχουν τις περισσότερες ήττες), μετά όλοι οι άλλοι κατά βαθμολογία κλήρωσης. Ο έλεγχος το υπολογίζει και αυτό ξανά.';

  @override
  String get counterMarkNoShow => 'Σήμανση ως μη εμφάνιση';

  @override
  String get counterNoShowTitle => 'Σήμανση ως μη εμφάνιση;';

  @override
  String get counterNoShowBody =>
      'Χρησιμοποιήστε το μόνο αν το άτομο δεν ήρθε. Στη λειτουργία αρχαιότητας θα αποκλειστεί από αυτή την υπηρεσία για 14 ημέρες.';

  @override
  String get counterNoShowDone => 'Σημειώθηκε ως μη εμφάνιση';

  @override
  String get counterNoShowFailed =>
      'Δεν βρέθηκε αντίστοιχο ραντεβού για σήμανση';
}
