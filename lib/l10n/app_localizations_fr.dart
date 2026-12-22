// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'File Équitable';

  @override
  String get notConfigured =>
      'Cette version n\'a pas d\'adresse de serveur.\nRecompilez avec SUPABASE_URL et SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copier';

  @override
  String get copied => 'Copié';

  @override
  String get retry => 'Réessayer';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get language => 'Langue';

  @override
  String get systemLanguage => 'Langue de l\'appareil';

  @override
  String get modeLottery => 'Tirage au sort';

  @override
  String get modeWeighted => 'Tirage pondéré';

  @override
  String get modeFifo => 'Premier arrivé, premier servi';

  @override
  String get modeLotteryHelp =>
      'Chacun s\'inscrit pendant une période, puis un tirage vérifiable par tous a lieu. L\'heure d\'inscription ne compte pas.';

  @override
  String get modeWeightedHelp =>
      'Comme le tirage, mais ceux qui ont perdu lors des sessions précédentes ont plus de chances (jusqu\'à 5 fois).';

  @override
  String get modeFifoHelp =>
      'Le premier inscrit obtient le premier créneau. Adapté quand il y a assez de créneaux pour tout le monde.';

  @override
  String get errNotAllowed =>
      'Vous n\'avez pas l\'autorisation pour cette action.';

  @override
  String get errWindowClosed => 'La session d\'inscription est fermée.';

  @override
  String get errWindowOpen =>
      'Ce service a déjà une session ouverte. Lancez d\'abord son tirage.';

  @override
  String get errUserNotFound =>
      'Aucun utilisateur avec cet e-mail. Il doit d\'abord se connecter une fois à l\'application.';

  @override
  String get errInvalidInput => 'Données invalides. Vérifiez les champs.';

  @override
  String get errSignIn => 'Connectez-vous d\'abord.';

  @override
  String get errSlugTaken =>
      'Ce code d\'organisation est déjà pris. Choisissez-en un autre.';

  @override
  String get errSlugFormat =>
      'Code : lettres anglaises minuscules, chiffres et tirets, de 3 à 30 caractères.';

  @override
  String get errLogin => 'E-mail ou mot de passe incorrect.';

  @override
  String get errOffline => 'Pas de connexion Internet.';

  @override
  String errGeneric(String details) {
    return 'Une erreur s\'est produite : $details';
  }

  @override
  String get modeSeniority => 'Tirage avec ancienneté d\'attente';

  @override
  String get modeSeniorityHelp =>
      'Un tirage au sort, mais celui qui a perdu plusieurs fois de suite obtient un rendez-vous garanti la fois suivante. Personne n\'attend indéfiniment.';

  @override
  String get errPlanRequired =>
      'Ce mode d\'attribution n\'est pas inclus dans l\'offre de votre organisation. Passez d\'abord à une offre supérieure.';

  @override
  String get errNoShowPenalty =>
      'Vous ne vous êtes pas présenté à votre dernier rendez-vous : vous ne pouvez pas vous inscrire à ce service pendant quelques jours.';

  @override
  String get errIdRequired =>
      'Le mode ancienneté nécessite un champ d\'identifiant (ex. numéro d\'identité) pour compter chaque personne une seule fois.';

  @override
  String get errPlanLimit =>
      'Vous avez atteint la limite de votre offre. Passez à une offre supérieure pour en ajouter.';

  @override
  String get plansNameBusiness => 'Entreprise';

  @override
  String get plansSuitsBusiness =>
      'Pour les grands centres qui servent des milliers de clients chaque mois.';

  @override
  String plansMonthly(String n) {
    return 'Jusqu\'à $n inscriptions par mois';
  }

  @override
  String get plansMonthlyUnlimited => 'Inscriptions illimitées';

  @override
  String get plansVolumeNote =>
      'Le prix suit votre taille : quand vos clients dépassent votre offre, vous passez à la suivante. Aucun client n\'est jamais refusé.';

  @override
  String usageOf(String used, String limit) {
    return 'Ce mois-ci : $used sur $limit inscriptions';
  }

  @override
  String usageUnlimited(String used) {
    return 'Ce mois-ci : $used inscriptions';
  }

  @override
  String get usageNear =>
      'Vous avez utilisé l\'essentiel de votre offre ce mois-ci. Passez à l\'offre supérieure pour continuer à ouvrir des fenêtres.';

  @override
  String usageGrace(String date) {
    return 'Vous avez dépassé la limite de votre offre. Les clients peuvent toujours s\'inscrire, et vous pouvez ouvrir de nouvelles fenêtres jusqu\'au $date. Ensuite, changez d\'offre.';
  }

  @override
  String get usageBlocked =>
      'Vous avez dépassé la limite de votre offre. Changez d\'offre pour ouvrir de nouvelles fenêtres. Les fenêtres ouvertes et les rendez-vous ne sont pas touchés.';

  @override
  String get errStoreUnavailable =>
      'Google Play n\'est pas disponible sur cet appareil. Installez ou mettez à jour Google Play, puis réessayez.';

  @override
  String get homeNavEntries => 'Rendez-vous';

  @override
  String get homeNavOrgs => 'Organismes';

  @override
  String get homeNavAbout => 'À propos';

  @override
  String get aboutDeleteAccount => 'Supprimer mon compte';

  @override
  String get aboutDeleteTitle => 'Supprimer votre compte ?';

  @override
  String get aboutDeleteBody =>
      'Votre compte et vos inscriptions seront supprimés définitivement, ainsi que toute organisation dont vous êtes le seul administrateur. Action irréversible.';

  @override
  String get authTagline =>
      'Des rendez-vous sans course ni revendeurs, pour toute organisation qui reçoit des clients.';

  @override
  String get authConfirmSent =>
      'Nous avons envoyé un lien de confirmation à votre e-mail. Ouvrez-le sur ce téléphone et l\'application vous connectera.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailInvalid => 'E-mail invalide';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String authPasswordShort(int count) {
    return 'Au moins $count caractères';
  }

  @override
  String get authSignUp => 'Créer un compte';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authHaveAccount => 'J\'ai un compte : se connecter';

  @override
  String get authNoAccount => 'Pas encore de compte : en créer un';

  @override
  String get homeTabExplore => 'Trouver';

  @override
  String get homeTabEntries => 'Mes rendez-vous';

  @override
  String get homeTabOrgs => 'Mes organisations';

  @override
  String get homeTabAbout => 'À propos';

  @override
  String get homeExploreTitle => 'Trouver une organisation';

  @override
  String get homeExploreHero =>
      'Bonjour ! Saisissez le code d\'une organisation pour voir ses services et vous inscrire.';

  @override
  String get homeEnterCode => 'Saisissez le code de l\'organisation';

  @override
  String get homeEnterCodeHelp =>
      'L\'organisation vous donne un code comme clinic-sami, ou un QR code à scanner.';

  @override
  String get homeOpen => 'Ouvrir';

  @override
  String get homeExploreNote =>
      'Une application pour toute organisation, surtout utile quand la demande dépasse les créneaux disponibles. Détails dans « À propos ».';

  @override
  String get homeEntriesHero =>
      'Tous les rendez-vous auxquels vous vous êtes inscrit, et leur résultat.';

  @override
  String get homeEntriesEmpty =>
      'Vous ne vous êtes encore inscrit à aucun rendez-vous.';

  @override
  String get homeStatusCancelled => 'Annulé';

  @override
  String homeStatusRegistered(String time) {
    return 'Inscrit · tirage $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Votre rendez-vous : $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Liste d\'attente · votre rang $rank';
  }

  @override
  String get homeOrgsHero =>
      'Les organisations que vous gérez ou où vous travaillez.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Personnel';

  @override
  String get homeOrgsEmpty =>
      'Vous ne gérez aucune organisation. Si vous donnez des rendez-vous à des clients, créez la vôtre.';

  @override
  String get homeCreateOrg => 'Créer une organisation';

  @override
  String get aboutHero =>
      'Des rendez-vous équitables : ni course, ni robots, ni revendeurs.';

  @override
  String get aboutWhoTitle => 'À qui s\'adresse cette application ?';

  @override
  String get aboutWhoBody =>
      'À toute organisation qui donne des rendez-vous : clinique, université, centre de formation, boutique, bureau de services ou administration.';

  @override
  String get aboutWhereTitle => 'Où est-elle la plus utile ?';

  @override
  String get aboutWhereBody =>
      'Quand la demande dépasse les créneaux disponibles, les gens se ruent dès la première seconde, des robots raflent les créneaux et des revendeurs les revendent :';

  @override
  String get aboutWhereList =>
      '• Un médecin complet pendant des mois\n• Des inscriptions aux cours à places limitées\n• Une sortie de produit en quantité limitée\n• Un service public saturé';

  @override
  String get aboutWhenNotTitle => 'Quand n\'en avez-vous pas besoin ?';

  @override
  String get aboutWhenNotBody =>
      'Si vos créneaux suffisent pour tout le monde, n\'importe quelle application de réservation fera l\'affaire. Vous pouvez aussi choisir « Premier arrivé, premier servi » ici, et cela fonctionne comme une réservation normale.';

  @override
  String get aboutHowTitle => 'Comment ça marche ?';

  @override
  String get aboutHowBody =>
      '1. L\'organisation ouvre une session d\'inscription et publie l\'empreinte d\'un nombre secret avant le début des inscriptions.\n2. Chacun s\'inscrit une fois, à tout moment pendant la session. La vitesse n\'aide pas.\n3. Après la clôture, le tirage a lieu et le secret est révélé : chacun peut refaire le calcul sur son téléphone et obtenir le même résultat.\n4. Un rendez-vous appartient à son titulaire et ne peut pas être cédé. S\'il est annulé, il passe automatiquement au suivant.';

  @override
  String get aboutFairTitle =>
      'Pourquoi pas premier arrivé, premier servi ? Le tirage est-il équitable ?';

  @override
  String get aboutFairBody =>
      '• Quand les créneaux sont moins nombreux que les demandeurs, « premier arrivé » récompense les robots, les connexions rapides et les revendeurs qui raflent tout dès la première seconde pour revendre.\n• Avec le tirage, tous ceux qui s\'inscrivent avant la date limite ont exactement la même chance. S\'inscrire tôt ne fait rien gagner et s\'inscrire tard ne fait rien perdre ; la date limite est publique.\n• En mode pondéré, ceux qui ont perdu auparavant ont des chances supplémentaires, jusqu\'à 5 fois.\n• Chacun peut vérifier le tirage lui-même.\n• S\'il y a assez de créneaux pour tous, l\'organisation peut choisir « Premier arrivé, premier servi ».';

  @override
  String get aboutSignOut => 'Se déconnecter';

  @override
  String get orgTitle => 'Organisation';

  @override
  String get orgNotFound => 'Aucune organisation avec ce code.';

  @override
  String get orgYouAdmin => 'Vous gérez cette organisation';

  @override
  String get orgYouStaff => 'Vous travaillez dans cette organisation';

  @override
  String get orgManage => 'Gérer l\'organisation et les services';

  @override
  String get orgNoServices => 'Aucun service pour l\'instant.';

  @override
  String get orgNoWindow => 'Aucune session d\'inscription en ce moment';

  @override
  String orgDrawn(String slots) {
    return 'Tirage effectué · $slots créneaux';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Inscriptions ouvertes jusqu\'au $time · $slots créneaux · $count inscrits';
  }

  @override
  String get orgClosed => 'Inscriptions terminées · tirage en attente';

  @override
  String get orgOpen => 'Ouvert';

  @override
  String get orgClosedChip => 'Fermé';

  @override
  String get winTitle => 'Rendez-vous';

  @override
  String get winDrawn => 'Tirage effectué';

  @override
  String get winOpen => 'Inscriptions ouvertes';

  @override
  String get winClosed => 'Inscriptions fermées';

  @override
  String winClosesAt(String time) {
    return 'Fin des inscriptions : $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Inscriptions fermées : $time';
  }

  @override
  String get winCommitLabel =>
      'Empreinte du nombre secret, publiée avant les inscriptions';

  @override
  String get winCloseAndAssign => 'Clôturer et attribuer les créneaux';

  @override
  String get winCloseAndDraw => 'Clôturer et lancer le tirage';

  @override
  String get winDrawConfirmTitle => 'Lancer le tirage ?';

  @override
  String get winDrawConfirmBody =>
      'Les inscriptions seront fermées immédiatement. Action irréversible.';

  @override
  String get winDrawDone => 'Tirage terminé';

  @override
  String get winCounterCheck => 'Vérification au guichet';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Ce compte ou ce $idLabel est déjà inscrit. Une inscription par personne.';
  }

  @override
  String get winIdentifier => 'identifiant';

  @override
  String get winClosedNotRegistered =>
      'Les inscriptions sont closes. Vous ne vous êtes pas inscrit à cette session.';

  @override
  String get winRegisterOnce => 'Inscrivez-vous une fois';

  @override
  String get winNoRush =>
      'Inutile de se presser : le premier inscrit vaut le dernier.';

  @override
  String get winFullName => 'Nom complet';

  @override
  String get winEnterName => 'Saisissez votre nom';

  @override
  String get winIdentHelper =>
      'Stocké sous forme d\'empreinte chiffrée, pas en clair. Il vous sera demandé au guichet.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Saisissez votre $idLabel';
  }

  @override
  String get winRegister => 'S\'inscrire';

  @override
  String get winYouCancelled =>
      'Vous avez annulé votre inscription à cette session.';

  @override
  String get winCancelConfirmTitle => 'Annuler l\'inscription ?';

  @override
  String get winCancelLoseSlot =>
      'Votre créneau passera au suivant et ne pourra pas être récupéré.';

  @override
  String get winCancelNoDraw => 'Vous ne participerez pas au tirage.';

  @override
  String get winCancelled => 'Annulé';

  @override
  String get winCancelMine => 'Annuler mon inscription';

  @override
  String get winYouAreRegistered => 'Vous êtes inscrit';

  @override
  String winDrawAfter(String time) {
    return 'Le tirage a lieu après $time. Revenez à ce moment-là pour voir votre résultat.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous avez $count chances car vous n\'avez pas gagné lors des sessions précédentes.',
      one: 'Vous avez 1 chance',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Vous êtes sur liste d\'attente';

  @override
  String winWaitlistRank(int rank) {
    return 'Votre rang est $rank. Si quelqu\'un devant vous annule, son créneau vous revient automatiquement.';
  }

  @override
  String get winYouGotSlot => 'Vous avez un rendez-vous';

  @override
  String get winShowCode =>
      'Présentez ce code au guichet. Il ne peut être cédé à personne.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Présentez ce code avec votre $idLabel au guichet. Il ne peut être cédé à personne.';
  }

  @override
  String get winStatAttempts => 'Demandes envoyées';

  @override
  String get winStatRegistered => 'Inscrits';

  @override
  String get winStatRejected => 'Doublons rejetés';

  @override
  String get winStatSlots => 'Créneaux disponibles';

  @override
  String get winBoardTitle => 'Résultat public';

  @override
  String get winBoardHint =>
      'Appui long sur un nom pour annuler son rendez-vous (ex. absence).';

  @override
  String get winBoardEmpty => 'Personne ne s\'est inscrit.';

  @override
  String get winStatusCancelled => 'Annulé';

  @override
  String get winStatusWaitlist => 'Liste d\'attente';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chances',
      one: '1 chance',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Vous';

  @override
  String winCancelEntryTitle(String name) {
    return 'Annuler le rendez-vous de $name ?';
  }

  @override
  String get winCancelEntryBody => 'Il passera au suivant.';

  @override
  String get winVerifyBadCommit =>
      'Le nombre secret ne correspond pas à l\'empreinte publiée avant les inscriptions.';

  @override
  String get winVerifyOk =>
      'Le nombre secret correspond à l\'empreinte, et l\'ordre calculé sur votre téléphone correspond exactement à celui publié.';

  @override
  String get winVerifyBadOrder =>
      'Le nombre secret est correct, mais l\'ordre publié ne correspond pas au calcul !';

  @override
  String get winVerifyTitle =>
      'Ne faites confiance à personne : vérifiez vous-même';

  @override
  String get winVerifyBody =>
      'Voici le nombre secret révélé après le tirage. Votre téléphone en calcule l\'ordre sans interroger le serveur.';

  @override
  String get winVerifyButton => 'Recalculer sur mon téléphone';

  @override
  String get counterTitle => 'Vérification au guichet';

  @override
  String get counterCode => 'Code du rendez-vous';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel présenté';
  }

  @override
  String get counterCheck => 'Vérifier';

  @override
  String get counterValid => 'Rendez-vous valide';

  @override
  String get counterNoMatch =>
      'Aucune correspondance : code erroné, annulé ou n\'appartenant pas à cette personne.';

  @override
  String get adminNewOrg => 'Nouvelle organisation';

  @override
  String get adminNewOrgIntro =>
      'L\'application convient à toute organisation qui planifie des rendez-vous. Elle est surtout utile quand la demande dépasse ce que vous pouvez servir : le tirage met fin à la course, aux réservations par robots et à la revente de créneaux.';

  @override
  String get adminOrgDetails => 'Détails de l\'organisation';

  @override
  String get adminOrgName => 'Nom de l\'organisation';

  @override
  String get adminOrgNameHint => 'Clinique du Dr Sami';

  @override
  String get adminEnterName => 'Saisissez le nom';

  @override
  String get adminShareCode => 'Code de partage';

  @override
  String get adminShareCodeHelper => 'Les clients saisissent ce code';

  @override
  String get adminSlugInvalid =>
      'Lettres anglaises minuscules, chiffres et tirets (3–30)';

  @override
  String get adminShortDescOptional => 'Courte description (facultatif)';

  @override
  String get adminCreate => 'Créer';

  @override
  String get adminShareTitle => 'Partagez votre organisation avec vos clients';

  @override
  String get adminShareHint =>
      'Les clients saisissent ce code dans « Trouver une organisation ».';

  @override
  String get adminServices => 'Services';

  @override
  String get adminNoServices => 'Aucun service pour l\'instant';

  @override
  String get adminEdit => 'Modifier';

  @override
  String get adminOpenWindowTooltip => 'Ouvrir une session d\'inscription';

  @override
  String get adminAddService => 'Ajouter un service';

  @override
  String get adminTeam => 'Équipe';

  @override
  String get adminTeamHelp =>
      'Le personnel vérifie les rendez-vous au guichet et annule les absents. Les admins gèrent tout. La personne doit se connecter une fois à l\'application avant d\'être ajoutée.';

  @override
  String get adminEmail => 'E-mail';

  @override
  String get adminRoleStaff => 'Personnel';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Client';

  @override
  String get adminAdded => 'Ajouté';

  @override
  String get adminAdd => 'Ajouter';

  @override
  String get adminNewService => 'Nouveau service';

  @override
  String get adminEditService => 'Modifier le service';

  @override
  String get adminServiceDetails => 'Détails du service';

  @override
  String get adminServiceName => 'Nom du service';

  @override
  String get adminServiceNameHint => 'Première consultation';

  @override
  String get adminBranchOptional => 'Agence ou lieu (facultatif)';

  @override
  String get adminDescOptional => 'Description (facultatif)';

  @override
  String get adminAllocationMode => 'Mode d\'attribution des créneaux';

  @override
  String get adminPreventDuplicates => 'Empêcher les inscriptions en double';

  @override
  String get adminPreventDuplicatesHelp =>
      'Toujours : une inscription par compte. Vous pouvez aussi exiger un numéro vérifié au guichet, pour qu\'une personne ne puisse pas s\'inscrire avec plusieurs comptes.';

  @override
  String get adminRequireId => 'Demander un numéro d\'identité au client';

  @override
  String get adminFieldName => 'Nom du champ';

  @override
  String get adminFieldNameHint =>
      'N° d\'identité, n° de dossier, n° d\'étudiant…';

  @override
  String get adminEnterFieldName => 'Saisissez le nom du champ';

  @override
  String get adminSave => 'Enregistrer';

  @override
  String get adminSaved => 'Enregistré';

  @override
  String adminWindowTitle(String name) {
    return 'Session : $name';
  }

  @override
  String get adminWhenCloses => 'Quand les inscriptions se terminent-elles ?';

  @override
  String get adminFifoCloseHint =>
      'Vous pouvez aussi attribuer les créneaux plus tôt depuis la page de la session.';

  @override
  String get adminLotteryCloseHint =>
      'Appuyez ensuite sur « Lancer le tirage » sur la page de la session. Vous pouvez aussi le lancer plus tôt.';

  @override
  String get adminSlotsToHandOut => 'Créneaux à attribuer';

  @override
  String adminFromDay(String date) {
    return 'À partir du $date';
  }

  @override
  String get adminDaysCount => 'Nombre de jours';

  @override
  String adminFromTime(String time) {
    return 'De $time';
  }

  @override
  String adminToTime(String time) {
    return 'À $time';
  }

  @override
  String get adminSlotLength => 'Durée d\'un créneau';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total : $count créneaux',
      one: 'Total : 1 créneau',
      zero: 'Aucun créneau',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'Le premier créneau doit être après la clôture des inscriptions.';

  @override
  String adminMaxSlots(int max) {
    return '$max créneaux maximum par session.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count de plus';
  }

  @override
  String get adminRegistrationOpened => 'Inscriptions ouvertes';

  @override
  String get adminOpenAndPublish =>
      'Ouvrir les inscriptions et publier l\'empreinte du secret';

  @override
  String get plansNameFree => 'Gratuit';

  @override
  String get plansNameFair => 'Équitable';

  @override
  String get plansNameSeniority => 'Ancienneté';

  @override
  String get plansTitle => 'Offres et tarifs';

  @override
  String get plansHero =>
      'L\'organisation paie l\'offre. Les clients s\'inscrivent toujours gratuitement.';

  @override
  String plansCurrentIs(String plan) {
    return 'Offre actuelle : $plan';
  }

  @override
  String get plansCurrent => 'Offre actuelle';

  @override
  String get plansUpgrade => 'Passer à cette offre';

  @override
  String get plansChoose => 'Choisir';

  @override
  String plansUpgraded(String plan) {
    return 'Votre organisation utilise désormais l\'offre $plan';
  }

  @override
  String get plansFreePrice => 'Gratuit';

  @override
  String plansPerMonth(String price) {
    return '$price / mois';
  }

  @override
  String get plansSuitsFree =>
      'Pour les lieux où la demande dépasse rarement les créneaux : premier arrivé, premier servi.';

  @override
  String get plansSuitsFair =>
      'Pour les lieux très demandés où l\'on se précipite sur les créneaux : un tirage équitable et vérifiable met fin à la course et aux robots.';

  @override
  String get plansSuitsSeniority =>
      'Pour les créneaux rares où certains perdent sans cesse : ceux qui ont attendu le plus longtemps ont un tour garanti.';

  @override
  String get plansFeatFifo => 'Premier arrivé, premier servi';

  @override
  String get plansFeatOneEntry => 'Une inscription par identifiant';

  @override
  String get plansFeatSlotOwner =>
      'Rendez-vous lié à son titulaire, vérifié au guichet';

  @override
  String get plansFeatReassign =>
      'Rendez-vous annulés réattribués automatiquement';

  @override
  String get plansFeatLottery =>
      'Tirage au sort : pas de course à la seconde d\'ouverture';

  @override
  String get plansFeatWeighted =>
      'Tirage pondéré (les groupes prioritaires ont plus de chances)';

  @override
  String get plansFeatVerifiable => 'Tirage vérifiable par tous';

  @override
  String get plansFeatNoSprint =>
      'Pas de sprint à la seconde où les inscriptions ouvrent';

  @override
  String get plansFeatBots =>
      'Les robots n\'ont qu\'une inscription, comme tout le monde';

  @override
  String get plansFeatSeniority =>
      'Tirage avec ancienneté d\'attente : après N pertes d\'affilée, un rendez-vous garanti';

  @override
  String get plansFeatNoShow => 'Absents bloqués pendant 14 jours';

  @override
  String get plansCompareTitle => 'Comparaison équitable';

  @override
  String get plansRowPrice => 'Inscription gratuite pour les clients';

  @override
  String get plansRowOneEntry => 'Une inscription par personne';

  @override
  String get plansRowNoRace => 'Pas de course à la première seconde';

  @override
  String get plansRowBots => 'Aucun avantage pour les robots';

  @override
  String get plansRowVerifiable => 'Résultat vérifiable';

  @override
  String get plansRowPriority => 'Récompense ceux qui ont attendu';

  @override
  String get plansRowLosers => 'Rendez-vous garanti après des pertes répétées';

  @override
  String get plansRowNoShow => 'Pénalité pour les absents';

  @override
  String get plansCompareLegend =>
      '✓ inclus · ◐ en partie (le tirage pondéré donne plus de chances, pas une garantie) · ✗ non inclus';

  @override
  String get plansNote =>
      'Les clients s\'inscrivent toujours gratuitement. Les abonnements se renouvellent chaque mois via Google Play et peuvent être résiliés à tout moment.';

  @override
  String get plansTestMode => 'Mode test : aucun paiement réel';

  @override
  String get adminPlanTitle => 'Offre';

  @override
  String get adminPlanHelp =>
      'Votre offre détermine les modes d\'attribution que vos services peuvent utiliser.';

  @override
  String get adminPlansButton => 'Offres et tarifs';

  @override
  String adminNeedsPlan(String plan) {
    return 'nécessite $plan';
  }

  @override
  String get adminSeniorTitle => 'Ancienneté d\'attente';

  @override
  String get adminSeniorAfter => 'Pertes avant un rendez-vous garanti';

  @override
  String get adminSeniorAfterHelp =>
      'Celui qui a perdu autant de tirages d\'affilée obtient un rendez-vous en priorité (2–10).';

  @override
  String get adminSeniorShare => '% max. de rendez-vous garantis';

  @override
  String get adminSeniorShareHelp =>
      'Les autres sont tirés au sort comme d\'habitude (10–100).';

  @override
  String get adminSeniorDays => 'Jours avant expiration des pertes';

  @override
  String get adminSeniorDaysHelp =>
      'Les pertes plus anciennes ne comptent plus (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Les personnes absentes à leur rendez-vous sont bloquées 14 jours ; le personnel signale les absences au guichet.';

  @override
  String get adminSeniorNeedsId =>
      'Obligatoire pour l\'ancienneté, afin que les pertes suivent la personne.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Saisissez un nombre entier de $min à $max';
  }

  @override
  String get aboutPlansTitle => 'Offres';

  @override
  String get aboutPlansBody =>
      'Les organisations choisissent une offre ; les clients s\'inscrivent toujours gratuitement.';

  @override
  String get aboutPlanFree => 'premier arrivé, premier servi.';

  @override
  String get aboutPlanFair =>
      'par mois : tirage au sort, tirage pondéré, tirage vérifiable, pas de course, une seule inscription pour les robots.';

  @override
  String get aboutPlanSeniority =>
      'par mois : tout ce qu\'inclut Équitable, plus un rendez-vous garanti après des pertes répétées et un blocage des absents.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Ancienneté d\'attente : quiconque a perdu $after tirages d\'affilée obtient cette fois un rendez-vous garanti. Jusqu\'à $share % des rendez-vous vont à ceux qui attendent depuis le plus longtemps, le reste par tirage.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vous avez attendu $n tours.',
      one: 'Vous avez attendu $n tour.',
      zero: 'Vous n\'avez encore perdu aucun tirage.',
    );
    return '$_temp0 Après $after pertes d\'affilée, votre rendez-vous est garanti.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n sur $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Vous avez droit à un rendez-vous garanti ce tour-ci (jusqu\'à $share % des rendez-vous vont à ceux qui attendent depuis le plus longtemps).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ancienneté · $n tours d\'attente',
      one: 'Ancienneté · $n tour d\'attente',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Les lignes marquées Ancienneté sont classées en premier (le plus de pertes d\'abord), puis tous les autres selon leur score de tirage. La vérification recalcule aussi cela.';

  @override
  String get counterMarkNoShow => 'Marquer comme absent';

  @override
  String get counterNoShowTitle => 'Marquer comme absent ?';

  @override
  String get counterNoShowBody =>
      'À utiliser uniquement si la personne n\'est pas venue. En mode ancienneté, elle sera bloquée pour ce service pendant 14 jours.';

  @override
  String get counterNoShowDone => 'Marqué comme absent';

  @override
  String get counterNoShowFailed => 'Aucun rendez-vous correspondant à marquer';
}
