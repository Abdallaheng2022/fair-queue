// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Coda Equa';

  @override
  String get notConfigured =>
      'Questa build non ha un indirizzo del server.\nRicompila con SUPABASE_URL e SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato';

  @override
  String get retry => 'Riprova';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'Conferma';

  @override
  String get language => 'Lingua';

  @override
  String get systemLanguage => 'Lingua del dispositivo';

  @override
  String get modeLottery => 'Sorteggio';

  @override
  String get modeWeighted => 'Sorteggio ponderato';

  @override
  String get modeFifo => 'Chi prima arriva';

  @override
  String get modeLotteryHelp =>
      'Tutti si iscrivono in un periodo, poi si fa un sorteggio verificabile da chiunque. L\'orario di iscrizione non conta.';

  @override
  String get modeWeightedHelp =>
      'Come il sorteggio, ma chi ha perso nelle sessioni precedenti ha più probabilità (fino a 5 volte).';

  @override
  String get modeFifoHelp =>
      'Chi si iscrive per primo ottiene il primo posto. Adatto quando ci sono posti per tutti.';

  @override
  String get errNotAllowed => 'Non hai il permesso per questa azione.';

  @override
  String get errWindowClosed => 'La sessione di iscrizione è chiusa.';

  @override
  String get errWindowOpen =>
      'Questo servizio ha già una sessione aperta. Esegui prima il suo sorteggio.';

  @override
  String get errUserNotFound =>
      'Nessun utente con questa email. Deve prima accedere una volta all\'app.';

  @override
  String get errInvalidInput => 'Dati non validi. Controlla i campi.';

  @override
  String get errSignIn => 'Accedi prima.';

  @override
  String get errSlugTaken =>
      'Questo codice organizzazione è già in uso. Scegline un altro.';

  @override
  String get errSlugFormat =>
      'Codice: lettere inglesi minuscole, cifre e trattini, da 3 a 30 caratteri.';

  @override
  String get errLogin => 'Email o password errati.';

  @override
  String get errOffline => 'Nessuna connessione a internet.';

  @override
  String errGeneric(String details) {
    return 'Qualcosa è andato storto: $details';
  }

  @override
  String get modeSeniority => 'Sorteggio con anzianità di attesa';

  @override
  String get modeSeniorityHelp =>
      'Un sorteggio, ma chi ha perso più volte di fila ottiene un appuntamento garantito la volta successiva. Nessuno aspetta per sempre.';

  @override
  String get errPlanRequired =>
      'Questa modalità di assegnazione non è inclusa nel piano della tua organizzazione. Passa prima a un piano superiore.';

  @override
  String get errNoShowPenalty =>
      'Non ti sei presentato all\'ultimo appuntamento, quindi per qualche giorno non puoi iscriverti a questo servizio.';

  @override
  String get errIdRequired =>
      'La modalità anzianità richiede un campo identificativo (es. codice fiscale) per contare ogni persona una sola volta.';

  @override
  String get errPlanLimit =>
      'Hai raggiunto il limite del tuo piano. Passa a un piano superiore per aggiungerne altri.';

  @override
  String get plansNameBusiness => 'Business';

  @override
  String get plansSuitsBusiness =>
      'Per grandi centri che servono migliaia di clienti ogni mese.';

  @override
  String plansMonthly(String n) {
    return 'Fino a $n iscrizioni al mese';
  }

  @override
  String get plansMonthlyUnlimited => 'Iscrizioni illimitate';

  @override
  String get plansVolumeNote =>
      'Il prezzo segue la tua dimensione: quando i clienti superano il piano, passi al successivo. Nessun cliente viene mai respinto.';

  @override
  String usageOf(String used, String limit) {
    return 'Questo mese: $used di $limit iscrizioni';
  }

  @override
  String usageUnlimited(String used) {
    return 'Questo mese: $used iscrizioni';
  }

  @override
  String get usageNear =>
      'Hai usato quasi tutto il piano questo mese. Passa a un piano superiore per continuare ad aprire finestre.';

  @override
  String usageGrace(String date) {
    return 'Hai superato il limite del piano. I clienti possono ancora iscriversi e puoi aprire nuove finestre fino al $date. Poi passa a un piano superiore.';
  }

  @override
  String get usageBlocked =>
      'Hai superato il limite del piano. Passa a un piano superiore per aprire nuove finestre. Le finestre aperte e gli appuntamenti non sono toccati.';

  @override
  String get errStoreUnavailable =>
      'Google Play non è disponibile su questo dispositivo. Installa o aggiorna Google Play e riprova.';

  @override
  String get homeNavEntries => 'Prenotazioni';

  @override
  String get homeNavOrgs => 'Enti';

  @override
  String get homeNavAbout => 'Info';

  @override
  String get aboutDeleteAccount => 'Elimina il mio account';

  @override
  String get aboutDeleteTitle => 'Eliminare l\'account?';

  @override
  String get aboutDeleteBody =>
      'Il tuo account e le tue iscrizioni verranno eliminati definitivamente, insieme a ogni organizzazione di cui sei l\'unico amministratore. Non si può annullare.';

  @override
  String get authTagline =>
      'Appuntamenti senza corse né bagarini, per ogni organizzazione che riceve clienti.';

  @override
  String get authConfirmSent =>
      'Abbiamo inviato un link di conferma alla tua email. Aprilo su questo telefono e l\'app ti farà accedere.';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Email non valida';

  @override
  String get authPassword => 'Password';

  @override
  String authPasswordShort(int count) {
    return 'Almeno $count caratteri';
  }

  @override
  String get authSignUp => 'Crea account';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authHaveAccount => 'Ho un account: accedi';

  @override
  String get authNoAccount => 'Non ho un account: creane uno';

  @override
  String get homeTabExplore => 'Cerca';

  @override
  String get homeTabEntries => 'Le mie prenotazioni';

  @override
  String get homeTabOrgs => 'Le mie organizzazioni';

  @override
  String get homeTabAbout => 'Info';

  @override
  String get homeExploreTitle => 'Trova un\'organizzazione';

  @override
  String get homeExploreHero =>
      'Ciao! Inserisci il codice di un\'organizzazione per vederne i servizi e iscriverti.';

  @override
  String get homeEnterCode => 'Inserisci il codice dell\'organizzazione';

  @override
  String get homeEnterCodeHelp =>
      'L\'organizzazione ti fornisce un codice come clinic-sami, o un QR code da scansionare.';

  @override
  String get homeOpen => 'Apri';

  @override
  String get homeExploreNote =>
      'Un\'app per qualsiasi organizzazione, utile soprattutto quando la domanda supera i posti disponibili. Dettagli in \"Info\".';

  @override
  String get homeEntriesHero =>
      'Tutti gli appuntamenti a cui ti sei iscritto e il loro esito.';

  @override
  String get homeEntriesEmpty =>
      'Non ti sei ancora iscritto a nessun appuntamento.';

  @override
  String get homeStatusCancelled => 'Annullato';

  @override
  String homeStatusRegistered(String time) {
    return 'Iscritto · sorteggio $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Il tuo appuntamento: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Lista d\'attesa · posizione $rank';
  }

  @override
  String get homeOrgsHero => 'Le organizzazioni che gestisci o in cui lavori.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Staff';

  @override
  String get homeOrgsEmpty =>
      'Non gestisci nessuna organizzazione. Se fissi appuntamenti per clienti, crea la tua.';

  @override
  String get homeCreateOrg => 'Crea una nuova organizzazione';

  @override
  String get aboutHero =>
      'Appuntamenti equi: niente corse, niente bot, niente bagarini.';

  @override
  String get aboutWhoTitle => 'A chi è rivolta questa app?';

  @override
  String get aboutWhoBody =>
      'A qualsiasi organizzazione che fissa appuntamenti: clinica, università, centro di formazione, negozio, ufficio servizi o ente pubblico.';

  @override
  String get aboutWhereTitle => 'Dove aiuta di più?';

  @override
  String get aboutWhereBody =>
      'Quando la domanda supera i posti disponibili, la gente corre al primo secondo, i bot accaparrano i posti e i bagarini li rivendono:';

  @override
  String get aboutWhereList =>
      '• Un medico pieno per mesi\n• Iscrizioni ai corsi a numero chiuso\n• Un lancio di prodotto limitato\n• Un servizio pubblico affollato';

  @override
  String get aboutWhenNotTitle => 'Quando non ti serve?';

  @override
  String get aboutWhenNotBody =>
      'Se i tuoi posti bastano per tutti, va bene qualsiasi app di prenotazione. Qui puoi anche scegliere \"Chi prima arriva\" e funziona come una prenotazione normale.';

  @override
  String get aboutHowTitle => 'Come funziona?';

  @override
  String get aboutHowBody =>
      '1. L\'organizzazione apre una sessione di iscrizione e pubblica l\'impronta di un numero segreto prima che inizino le iscrizioni.\n2. Ognuno si iscrive una volta, in qualsiasi momento della sessione. La velocità non aiuta.\n3. Alla chiusura si esegue il sorteggio e si rivela il segreto, così chiunque può rifare il calcolo sul telefono e ottenere lo stesso risultato.\n4. L\'appuntamento appartiene al titolare e non è cedibile. Se annullato, passa automaticamente al successivo in lista.';

  @override
  String get aboutFairTitle =>
      'Perché non chi prima arriva? Il sorteggio è equo?';

  @override
  String get aboutFairBody =>
      '• Quando i posti sono meno dei richiedenti, \"chi prima arriva\" premia i bot, le connessioni più veloci e i bagarini che prendono tutto al primo secondo per rivendere.\n• Nel sorteggio, chi si iscrive entro la scadenza ha esattamente la stessa probabilità. Iscriversi presto non dà vantaggi e iscriversi tardi non penalizza; la scadenza è pubblica.\n• Nella modalità ponderata, chi ha perso in passato riceve probabilità extra, fino a 5 volte.\n• Chiunque può verificare il sorteggio da sé.\n• Se ci sono posti per tutti, l\'organizzazione può scegliere \"Chi prima arriva\".';

  @override
  String get aboutSignOut => 'Esci';

  @override
  String get orgTitle => 'Organizzazione';

  @override
  String get orgNotFound => 'Nessuna organizzazione con questo codice.';

  @override
  String get orgYouAdmin => 'Gestisci questa organizzazione';

  @override
  String get orgYouStaff => 'Lavori in questa organizzazione';

  @override
  String get orgManage => 'Gestisci organizzazione e servizi';

  @override
  String get orgNoServices => 'Ancora nessun servizio.';

  @override
  String get orgNoWindow => 'Nessuna sessione di iscrizione al momento';

  @override
  String orgDrawn(String slots) {
    return 'Sorteggio eseguito · $slots posti';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Iscrizioni aperte fino a $time · $slots posti · $count iscritti';
  }

  @override
  String get orgClosed => 'Iscrizioni chiuse · in attesa del sorteggio';

  @override
  String get orgOpen => 'Aperta';

  @override
  String get orgClosedChip => 'Chiusa';

  @override
  String get winTitle => 'Appuntamenti';

  @override
  String get winDrawn => 'Sorteggio eseguito';

  @override
  String get winOpen => 'Iscrizioni aperte';

  @override
  String get winClosed => 'Iscrizioni chiuse';

  @override
  String winClosesAt(String time) {
    return 'Chiusura iscrizioni: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Iscrizioni chiuse: $time';
  }

  @override
  String get winCommitLabel =>
      'Impronta del numero segreto, pubblicata prima delle iscrizioni';

  @override
  String get winCloseAndAssign => 'Chiudi le iscrizioni e assegna i posti';

  @override
  String get winCloseAndDraw => 'Chiudi le iscrizioni ed esegui il sorteggio';

  @override
  String get winDrawConfirmTitle => 'Eseguire il sorteggio?';

  @override
  String get winDrawConfirmBody =>
      'Le iscrizioni verranno chiuse subito. L\'operazione è irreversibile.';

  @override
  String get winDrawDone => 'Sorteggio completato';

  @override
  String get winCounterCheck => 'Verifica allo sportello';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Questo account o $idLabel è già iscritto. Un\'iscrizione a persona.';
  }

  @override
  String get winIdentifier => 'identificativo';

  @override
  String get winClosedNotRegistered =>
      'Le iscrizioni sono chiuse. Non ti sei iscritto a questa sessione.';

  @override
  String get winRegisterOnce => 'Iscriviti una volta';

  @override
  String get winNoRush =>
      'Nessuna fretta: il primo iscritto vale quanto l\'ultimo.';

  @override
  String get winFullName => 'Nome completo';

  @override
  String get winEnterName => 'Inserisci il tuo nome';

  @override
  String get winIdentHelper =>
      'Salvato come impronta cifrata, non come numero. Ti verrà chiesto allo sportello.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Inserisci $idLabel';
  }

  @override
  String get winRegister => 'Iscriviti';

  @override
  String get winYouCancelled =>
      'Hai annullato la tua iscrizione a questa sessione.';

  @override
  String get winCancelConfirmTitle => 'Annullare l\'iscrizione?';

  @override
  String get winCancelLoseSlot =>
      'Il tuo posto passerà al successivo e non potrà essere recuperato.';

  @override
  String get winCancelNoDraw => 'Non parteciperai al sorteggio.';

  @override
  String get winCancelled => 'Annullato';

  @override
  String get winCancelMine => 'Annulla la mia iscrizione';

  @override
  String get winYouAreRegistered => 'Sei iscritto';

  @override
  String winDrawAfter(String time) {
    return 'Il sorteggio si terrà dopo $time. Torna allora per vedere il risultato.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Hai $count possibilità perché non hai vinto nelle sessioni precedenti.',
      one: 'Hai 1 possibilità',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Sei in lista d\'attesa';

  @override
  String winWaitlistRank(int rank) {
    return 'La tua posizione è $rank. Se qualcuno prima di te annulla, il suo posto passa automaticamente a te.';
  }

  @override
  String get winYouGotSlot => 'Hai un appuntamento';

  @override
  String get winShowCode =>
      'Mostra questo codice allo sportello. Non è cedibile a nessuno.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Mostra questo codice con il tuo $idLabel allo sportello. Non è cedibile a nessuno.';
  }

  @override
  String get winStatAttempts => 'Richieste inviate';

  @override
  String get winStatRegistered => 'Iscritti';

  @override
  String get winStatRejected => 'Duplicati respinti';

  @override
  String get winStatSlots => 'Posti disponibili';

  @override
  String get winBoardTitle => 'Risultato pubblico';

  @override
  String get winBoardHint =>
      'Tieni premuto un nome per annullarne l\'appuntamento (es. assenza).';

  @override
  String get winBoardEmpty => 'Nessuno si è iscritto.';

  @override
  String get winStatusCancelled => 'Annullato';

  @override
  String get winStatusWaitlist => 'Lista d\'attesa';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count possibilità',
      one: '1 possibilità',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Tu';

  @override
  String winCancelEntryTitle(String name) {
    return 'Annullare l\'appuntamento di $name?';
  }

  @override
  String get winCancelEntryBody => 'Passerà al successivo in lista.';

  @override
  String get winVerifyBadCommit =>
      'Il numero segreto non corrisponde all\'impronta pubblicata prima delle iscrizioni.';

  @override
  String get winVerifyOk =>
      'Il numero segreto corrisponde all\'impronta e l\'ordine calcolato sul tuo telefono coincide esattamente con quello pubblicato.';

  @override
  String get winVerifyBadOrder =>
      'Il numero segreto è corretto, ma l\'ordine pubblicato non corrisponde al calcolo!';

  @override
  String get winVerifyTitle => 'Non fidarti di nessuno: verifica tu stesso';

  @override
  String get winVerifyBody =>
      'Questo è il numero segreto rivelato dopo il sorteggio. Il tuo telefono calcola l\'ordine senza interpellare il server.';

  @override
  String get winVerifyButton => 'Ricalcola sul mio telefono';

  @override
  String get counterTitle => 'Verifica allo sportello';

  @override
  String get counterCode => 'Codice appuntamento';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel mostrato';
  }

  @override
  String get counterCheck => 'Verifica';

  @override
  String get counterValid => 'Appuntamento valido';

  @override
  String get counterNoMatch =>
      'Nessuna corrispondenza: il codice è errato, annullato o non appartiene a questa persona.';

  @override
  String get adminNewOrg => 'Nuova organizzazione';

  @override
  String get adminNewOrgIntro =>
      'L\'app funziona per qualsiasi organizzazione che fissa appuntamenti. Aiuta soprattutto quando la domanda supera ciò che puoi servire: il sorteggio elimina la corsa, le prenotazioni con bot e la rivendita dei posti.';

  @override
  String get adminOrgDetails => 'Dettagli dell\'organizzazione';

  @override
  String get adminOrgName => 'Nome dell\'organizzazione';

  @override
  String get adminOrgNameHint => 'Studio del Dott. Sami';

  @override
  String get adminEnterName => 'Inserisci il nome';

  @override
  String get adminShareCode => 'Codice di condivisione';

  @override
  String get adminShareCodeHelper => 'I clienti digitano questo codice';

  @override
  String get adminSlugInvalid =>
      'Lettere inglesi minuscole, cifre e trattini (3–30)';

  @override
  String get adminShortDescOptional => 'Breve descrizione (facoltativa)';

  @override
  String get adminCreate => 'Crea';

  @override
  String get adminShareTitle => 'Condividi la tua organizzazione con i clienti';

  @override
  String get adminShareHint =>
      'I clienti digitano questo codice in \"Trova un\'organizzazione\".';

  @override
  String get adminServices => 'Servizi';

  @override
  String get adminNoServices => 'Ancora nessun servizio';

  @override
  String get adminEdit => 'Modifica';

  @override
  String get adminOpenWindowTooltip => 'Apri una sessione di iscrizione';

  @override
  String get adminAddService => 'Aggiungi servizio';

  @override
  String get adminTeam => 'Team';

  @override
  String get adminTeamHelp =>
      'Lo staff verifica gli appuntamenti allo sportello e annulla gli assenti. Gli admin gestiscono tutto. La persona deve accedere una volta all\'app prima di essere aggiunta.';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminRoleStaff => 'Staff';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Cliente';

  @override
  String get adminAdded => 'Aggiunto';

  @override
  String get adminAdd => 'Aggiungi';

  @override
  String get adminNewService => 'Nuovo servizio';

  @override
  String get adminEditService => 'Modifica servizio';

  @override
  String get adminServiceDetails => 'Dettagli del servizio';

  @override
  String get adminServiceName => 'Nome del servizio';

  @override
  String get adminServiceNameHint => 'Prima visita';

  @override
  String get adminBranchOptional => 'Sede o luogo (facoltativo)';

  @override
  String get adminDescOptional => 'Descrizione (facoltativa)';

  @override
  String get adminAllocationMode => 'Come vengono assegnati i posti';

  @override
  String get adminPreventDuplicates => 'Impedisci iscrizioni doppie';

  @override
  String get adminPreventDuplicatesHelp =>
      'Sempre: un\'iscrizione per account. Puoi anche richiedere un numero verificato allo sportello, così una persona non può iscriversi con più account.';

  @override
  String get adminRequireId => 'Chiedi al cliente un numero identificativo';

  @override
  String get adminFieldName => 'Nome del campo';

  @override
  String get adminFieldNameHint => 'N. documento, n. pratica, matricola…';

  @override
  String get adminEnterFieldName => 'Inserisci il nome del campo';

  @override
  String get adminSave => 'Salva';

  @override
  String get adminSaved => 'Salvato';

  @override
  String adminWindowTitle(String name) {
    return 'Sessione: $name';
  }

  @override
  String get adminWhenCloses => 'Quando chiudono le iscrizioni?';

  @override
  String get adminFifoCloseHint =>
      'Puoi anche assegnare i posti prima dalla pagina della sessione.';

  @override
  String get adminLotteryCloseHint =>
      'Poi premi \"Esegui il sorteggio\" nella pagina della sessione. Puoi anche eseguirlo prima.';

  @override
  String get adminSlotsToHandOut => 'Posti da assegnare';

  @override
  String adminFromDay(String date) {
    return 'Dal $date';
  }

  @override
  String get adminDaysCount => 'Numero di giorni';

  @override
  String adminFromTime(String time) {
    return 'Dalle $time';
  }

  @override
  String adminToTime(String time) {
    return 'Alle $time';
  }

  @override
  String get adminSlotLength => 'Durata del posto';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Totale: $count posti',
      one: 'Totale: 1 posto',
      zero: 'Nessun posto',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Il primo posto deve essere dopo la chiusura delle iscrizioni.';

  @override
  String adminMaxSlots(int max) {
    return 'Al massimo $max posti per sessione.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count altri';
  }

  @override
  String get adminRegistrationOpened => 'Iscrizioni aperte';

  @override
  String get adminOpenAndPublish =>
      'Apri le iscrizioni e pubblica l\'impronta del segreto';

  @override
  String get plansNameFree => 'Gratuito';

  @override
  String get plansNameFair => 'Equo';

  @override
  String get plansNameSeniority => 'Anzianità';

  @override
  String get plansTitle => 'Piani e prezzi';

  @override
  String get plansHero =>
      'Il piano lo paga l\'organizzazione. I clienti si iscrivono sempre gratis.';

  @override
  String plansCurrentIs(String plan) {
    return 'Piano attuale: $plan';
  }

  @override
  String get plansCurrent => 'Piano attuale';

  @override
  String get plansUpgrade => 'Passa a questo piano';

  @override
  String get plansChoose => 'Scegli';

  @override
  String plansUpgraded(String plan) {
    return 'La tua organizzazione ora ha il piano $plan';
  }

  @override
  String get plansFreePrice => 'Gratuito';

  @override
  String plansPerMonth(String price) {
    return '$price / mese';
  }

  @override
  String get plansSuitsFree =>
      'Per i luoghi in cui la domanda raramente supera gli appuntamenti: chi prima arriva, meglio alloggia.';

  @override
  String get plansSuitsFair =>
      'Per i luoghi affollati dove si corre per gli appuntamenti: un sorteggio equo e verificabile mette fine alla corsa e ai bot.';

  @override
  String get plansSuitsSeniority =>
      'Per appuntamenti scarsi dove alcuni perdono sempre: chi ha atteso di più ha un turno garantito.';

  @override
  String get plansFeatFifo => 'Chi prima arriva, meglio alloggia';

  @override
  String get plansFeatOneEntry => 'Un\'iscrizione per documento';

  @override
  String get plansFeatSlotOwner =>
      'Appuntamento legato al titolare, verificato allo sportello';

  @override
  String get plansFeatReassign =>
      'Appuntamenti annullati riassegnati automaticamente';

  @override
  String get plansFeatLottery =>
      'Sorteggio: nessuna corsa al secondo di apertura';

  @override
  String get plansFeatWeighted =>
      'Sorteggio ponderato (i gruppi prioritari hanno più possibilità)';

  @override
  String get plansFeatVerifiable => 'Estrazione verificabile da chiunque';

  @override
  String get plansFeatNoSprint =>
      'Nessuno scatto nel secondo in cui si aprono le iscrizioni';

  @override
  String get plansFeatBots => 'I bot hanno una sola iscrizione, come tutti';

  @override
  String get plansFeatSeniority =>
      'Sorteggio con anzianità di attesa: dopo N sconfitte di fila, un appuntamento garantito';

  @override
  String get plansFeatNoShow => 'Chi non si presenta è bloccato per 14 giorni';

  @override
  String get plansCompareTitle => 'Confronto equo';

  @override
  String get plansRowPrice => 'Iscrizione gratuita per i clienti';

  @override
  String get plansRowOneEntry => 'Un\'iscrizione per persona';

  @override
  String get plansRowNoRace => 'Nessuna corsa per il primo secondo';

  @override
  String get plansRowBots => 'I bot non hanno vantaggi';

  @override
  String get plansRowVerifiable => 'Risultato verificabile';

  @override
  String get plansRowPriority => 'Premia chi ha atteso';

  @override
  String get plansRowLosers => 'Appuntamento garantito dopo sconfitte ripetute';

  @override
  String get plansRowNoShow => 'Penalità per chi non si presenta';

  @override
  String get plansCompareLegend =>
      '✓ incluso · ◐ in parte (il sorteggio ponderato dà più possibilità, non una garanzia) · ✗ non incluso';

  @override
  String get plansNote =>
      'I clienti si iscrivono sempre gratis. Gli abbonamenti si rinnovano ogni mese tramite Google Play e si possono annullare in qualsiasi momento.';

  @override
  String get plansTestMode => 'Modalità di prova: nessun pagamento reale';

  @override
  String get adminPlanTitle => 'Piano';

  @override
  String get adminPlanHelp =>
      'Il tuo piano stabilisce quali modalità di assegnazione possono usare i tuoi servizi.';

  @override
  String get adminPlansButton => 'Piani e prezzi';

  @override
  String adminNeedsPlan(String plan) {
    return 'richiede $plan';
  }

  @override
  String get adminSeniorTitle => 'Anzianità di attesa';

  @override
  String get adminSeniorAfter => 'Sconfitte prima di un appuntamento garantito';

  @override
  String get adminSeniorAfterHelp =>
      'Chi ha perso questo numero di estrazioni di fila ottiene per primo un appuntamento (2–10).';

  @override
  String get adminSeniorShare => '% max di appuntamenti garantiti';

  @override
  String get adminSeniorShareHelp =>
      'Gli altri vengono sorteggiati come al solito (10–100).';

  @override
  String get adminSeniorDays => 'Giorni prima che le sconfitte scadano';

  @override
  String get adminSeniorDaysHelp =>
      'Le sconfitte più vecchie non contano più (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Chi salta il proprio appuntamento è bloccato per 14 giorni; il personale segna le assenze allo sportello.';

  @override
  String get adminSeniorNeedsId =>
      'Obbligatorio per l\'anzianità, così le sconfitte seguono la persona.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Inserisci un numero intero da $min a $max';
  }

  @override
  String get aboutPlansTitle => 'Piani';

  @override
  String get aboutPlansBody =>
      'Le organizzazioni scelgono un piano; i clienti si iscrivono sempre gratis.';

  @override
  String get aboutPlanFree => 'chi prima arriva, meglio alloggia.';

  @override
  String get aboutPlanFair =>
      'al mese: sorteggio, sorteggio ponderato, estrazione verificabile, nessuna corsa, i bot hanno una sola iscrizione.';

  @override
  String get aboutPlanSeniority =>
      'al mese: tutto di Equo più un appuntamento garantito dopo sconfitte ripetute e il blocco per chi non si presenta.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Anzianità di attesa: chi ha perso $after estrazioni di fila ottiene questa volta un appuntamento garantito. Fino al $share% degli appuntamenti va a chi attende da più tempo, il resto per sorteggio.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hai atteso $n turni.',
      one: 'Hai atteso $n turno.',
      zero: 'Non hai ancora perso nessuna estrazione.',
    );
    return '$_temp0 Dopo $after sconfitte di fila, il tuo appuntamento è garantito.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n di $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'In questo turno hai diritto a un appuntamento garantito (fino al $share% degli appuntamenti va a chi attende da più tempo).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Anzianità · atteso $n turni',
      one: 'Anzianità · atteso $n turno',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Le righe contrassegnate con Anzianità sono in cima (prima chi ha più sconfitte), poi tutti gli altri per punteggio del sorteggio. Il controllo ricalcola anche questo.';

  @override
  String get counterMarkNoShow => 'Segna come assente';

  @override
  String get counterNoShowTitle => 'Segnare come assente?';

  @override
  String get counterNoShowBody =>
      'Usalo solo se la persona non è venuta. In modalità anzianità sarà bloccata da questo servizio per 14 giorni.';

  @override
  String get counterNoShowDone => 'Segnato come assente';

  @override
  String get counterNoShowFailed =>
      'Nessun appuntamento corrispondente da segnare';
}
