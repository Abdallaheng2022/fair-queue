// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Turno Justo';

  @override
  String get notConfigured =>
      'Esta versión no tiene dirección de servidor.\nVuelve a compilar con SUPABASE_URL y SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get retry => 'Reintentar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma del dispositivo';

  @override
  String get modeLottery => 'Sorteo';

  @override
  String get modeWeighted => 'Sorteo ponderado';

  @override
  String get modeFifo => 'Por orden de llegada';

  @override
  String get modeLotteryHelp =>
      'Todos se inscriben durante un periodo y luego se hace un sorteo que cualquiera puede verificar. La hora de inscripción no importa.';

  @override
  String get modeWeightedHelp =>
      'Como el sorteo, pero quienes perdieron en convocatorias anteriores tienen más probabilidades (hasta 5 veces).';

  @override
  String get modeFifoHelp =>
      'Quien se inscribe primero obtiene la primera cita. Adecuado cuando hay citas suficientes para todos.';

  @override
  String get errNotAllowed => 'No tienes permiso para esta acción.';

  @override
  String get errWindowClosed => 'La convocatoria de inscripción está cerrada.';

  @override
  String get errWindowOpen =>
      'Este servicio ya tiene una convocatoria abierta. Haz primero su sorteo.';

  @override
  String get errUserNotFound =>
      'No hay ningún usuario con este correo. Primero debe iniciar sesión una vez en la app.';

  @override
  String get errInvalidInput => 'Datos no válidos. Revisa los campos.';

  @override
  String get errSignIn => 'Inicia sesión primero.';

  @override
  String get errSlugTaken =>
      'Este código de organización ya existe. Elige otro.';

  @override
  String get errSlugFormat =>
      'Código: letras inglesas minúsculas, números y guiones, de 3 a 30 caracteres.';

  @override
  String get errLogin => 'Correo o contraseña incorrectos.';

  @override
  String get errOffline => 'Sin conexión a internet.';

  @override
  String errGeneric(String details) {
    return 'Algo salió mal: $details';
  }

  @override
  String get modeSeniority => 'Sorteo con antigüedad de espera';

  @override
  String get modeSeniorityHelp =>
      'Un sorteo, pero quien ha perdido varias veces seguidas obtiene una cita garantizada la próxima vez. Nadie espera para siempre.';

  @override
  String get errPlanRequired =>
      'Este modo de asignación no está en el plan de tu organización. Mejora el plan primero.';

  @override
  String get errNoShowPenalty =>
      'No acudiste a tu última cita, así que no puedes inscribirte en este servicio durante unos días.';

  @override
  String get errIdRequired =>
      'El modo antigüedad necesita un campo de identificación (p. ej. DNI) para que cada persona se cuente una sola vez.';

  @override
  String get errPlanLimit =>
      'Has alcanzado el límite de tu plan. Mejora el plan para añadir más.';

  @override
  String get plansNameBusiness => 'Empresas';

  @override
  String get plansSuitsBusiness =>
      'Para grandes centros que atienden a miles de clientes cada mes.';

  @override
  String plansMonthly(String n) {
    return 'Hasta $n inscripciones al mes';
  }

  @override
  String get plansMonthlyUnlimited => 'Inscripciones ilimitadas';

  @override
  String get plansVolumeNote =>
      'El precio sigue tu tamaño: cuando tus clientes superan tu plan, pasas al siguiente. Nunca se rechaza a un cliente.';

  @override
  String usageOf(String used, String limit) {
    return 'Este mes: $used de $limit inscripciones';
  }

  @override
  String usageUnlimited(String used) {
    return 'Este mes: $used inscripciones';
  }

  @override
  String get usageNear =>
      'Has usado casi todo tu plan este mes. Mejora el plan para seguir abriendo ventanas.';

  @override
  String usageGrace(String date) {
    return 'Superaste el límite de tu plan. Los clientes pueden seguir inscribiéndose y puedes abrir ventanas nuevas hasta el $date. Después, mejora el plan.';
  }

  @override
  String get usageBlocked =>
      'Superaste el límite de tu plan. Mejora el plan para abrir ventanas nuevas. Las ventanas abiertas y las citas no se ven afectadas.';

  @override
  String get errStoreUnavailable =>
      'Google Play no está disponible en este dispositivo. Instala o actualiza Google Play y vuelve a intentarlo.';

  @override
  String get homeNavEntries => 'Citas';

  @override
  String get homeNavOrgs => 'Entidades';

  @override
  String get homeNavAbout => 'Info';

  @override
  String get aboutDeleteAccount => 'Eliminar mi cuenta';

  @override
  String get aboutDeleteTitle => '¿Eliminar tu cuenta?';

  @override
  String get aboutDeleteBody =>
      'Se eliminarán para siempre tu cuenta, tus inscripciones y toda organización de la que seas el único administrador. No se puede deshacer.';

  @override
  String get authTagline =>
      'Citas sin carreras ni revendedores, para cualquier organización que atiende clientes.';

  @override
  String get authConfirmSent =>
      'Te enviamos un enlace de confirmación a tu correo. Ábrelo en este teléfono y la app iniciará tu sesión.';

  @override
  String get authEmail => 'Correo electrónico';

  @override
  String get authEmailInvalid => 'Correo no válido';

  @override
  String get authPassword => 'Contraseña';

  @override
  String authPasswordShort(int count) {
    return 'Al menos $count caracteres';
  }

  @override
  String get authSignUp => 'Crear cuenta';

  @override
  String get authSignIn => 'Iniciar sesión';

  @override
  String get authHaveAccount => 'Tengo cuenta: iniciar sesión';

  @override
  String get authNoAccount => 'Aún no tengo cuenta: crear una';

  @override
  String get homeTabExplore => 'Buscar';

  @override
  String get homeTabEntries => 'Mis citas';

  @override
  String get homeTabOrgs => 'Mis organizaciones';

  @override
  String get homeTabAbout => 'Acerca de';

  @override
  String get homeExploreTitle => 'Buscar una organización';

  @override
  String get homeExploreHero =>
      '¡Hola! Introduce el código de una organización para ver sus servicios e inscribirte.';

  @override
  String get homeEnterCode => 'Introduce el código de la organización';

  @override
  String get homeEnterCodeHelp =>
      'La organización te da un código como clinic-sami, o un código QR para escanear.';

  @override
  String get homeOpen => 'Abrir';

  @override
  String get homeExploreNote =>
      'Una app para cualquier organización, sobre todo útil cuando la demanda supera las citas disponibles. Detalles en \"Acerca de\".';

  @override
  String get homeEntriesHero =>
      'Todas las citas en las que te inscribiste y su resultado.';

  @override
  String get homeEntriesEmpty => 'Aún no te has inscrito en ninguna cita.';

  @override
  String get homeStatusCancelled => 'Cancelada';

  @override
  String homeStatusRegistered(String time) {
    return 'Inscrito · sorteo $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Tu cita: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Lista de espera · tu puesto $rank';
  }

  @override
  String get homeOrgsHero =>
      'Organizaciones que gestionas o en las que trabajas.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Personal';

  @override
  String get homeOrgsEmpty =>
      'No gestionas ninguna organización. Si das citas a clientes, crea la tuya.';

  @override
  String get homeCreateOrg => 'Crear una organización';

  @override
  String get aboutHero =>
      'Citas justas: sin carreras, sin bots, sin revendedores.';

  @override
  String get aboutWhoTitle => '¿Para quién es esta app?';

  @override
  String get aboutWhoBody =>
      'Para cualquier organización que da citas: una clínica, universidad, centro de formación, tienda, oficina de servicios u organismo público.';

  @override
  String get aboutWhereTitle => '¿Dónde ayuda más?';

  @override
  String get aboutWhereBody =>
      'Cuando la demanda supera las citas disponibles, la gente compite en el primer segundo, los bots acaparan las citas y los revendedores las revenden:';

  @override
  String get aboutWhereList =>
      '• Un médico sin citas durante meses\n• Matrícula en cursos con plazas limitadas\n• Un lanzamiento de producto limitado\n• Un servicio público saturado';

  @override
  String get aboutWhenNotTitle => '¿Cuándo no la necesitas?';

  @override
  String get aboutWhenNotBody =>
      'Si tus citas alcanzan para todos, cualquier app de reservas normal sirve. También puedes elegir \"Por orden de llegada\" aquí y funciona como una reserva normal.';

  @override
  String get aboutHowTitle => '¿Cómo funciona?';

  @override
  String get aboutHowBody =>
      '1. La organización abre una convocatoria y publica la huella de un número secreto antes de que empiece la inscripción.\n2. Cada persona se inscribe una vez, en cualquier momento de la convocatoria. La rapidez no ayuda.\n3. Al cerrar, se hace el sorteo y se revela el secreto, así cualquiera puede repetir el cálculo en su teléfono y obtener el mismo resultado.\n4. La cita pertenece a su titular y no se puede transferir. Si se cancela, pasa automáticamente al siguiente.';

  @override
  String get aboutFairTitle =>
      '¿Por qué no por orden de llegada? ¿Es justo el sorteo?';

  @override
  String get aboutFairBody =>
      '• Cuando hay menos citas que solicitantes, el orden de llegada premia a los bots, al internet más rápido y a los revendedores que acaparan todo en el primer segundo para revender.\n• En el sorteo, todos los que se inscriben antes del plazo tienen exactamente la misma probabilidad. Inscribirse pronto no da ventaja e inscribirse tarde no la quita; el plazo es público.\n• En el modo ponderado, quienes perdieron antes reciben probabilidades extra, hasta 5 veces.\n• Cualquiera puede verificar el sorteo por sí mismo.\n• Si hay citas para todos, la organización puede elegir \"Por orden de llegada\".';

  @override
  String get aboutSignOut => 'Cerrar sesión';

  @override
  String get orgTitle => 'Organización';

  @override
  String get orgNotFound => 'No hay ninguna organización con este código.';

  @override
  String get orgYouAdmin => 'Gestionas esta organización';

  @override
  String get orgYouStaff => 'Trabajas en esta organización';

  @override
  String get orgManage => 'Gestionar organización y servicios';

  @override
  String get orgNoServices => 'Aún no hay servicios.';

  @override
  String get orgNoWindow => 'No hay convocatoria abierta ahora';

  @override
  String orgDrawn(String slots) {
    return 'Sorteo realizado · $slots citas';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Inscripción abierta hasta $time · $slots citas · $count inscritos';
  }

  @override
  String get orgClosed => 'Inscripción terminada · pendiente de sorteo';

  @override
  String get orgOpen => 'Abierta';

  @override
  String get orgClosedChip => 'Cerrada';

  @override
  String get winTitle => 'Citas';

  @override
  String get winDrawn => 'Sorteo realizado';

  @override
  String get winOpen => 'Inscripción abierta';

  @override
  String get winClosed => 'Inscripción cerrada';

  @override
  String winClosesAt(String time) {
    return 'Cierre de inscripción: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Inscripción cerrada: $time';
  }

  @override
  String get winCommitLabel =>
      'Huella del número secreto, publicada antes de la inscripción';

  @override
  String get winCloseAndAssign => 'Cerrar inscripción y asignar citas';

  @override
  String get winCloseAndDraw => 'Cerrar inscripción y hacer el sorteo';

  @override
  String get winDrawConfirmTitle => '¿Hacer el sorteo?';

  @override
  String get winDrawConfirmBody =>
      'La inscripción se cerrará de inmediato. No se puede deshacer.';

  @override
  String get winDrawDone => 'Sorteo completado';

  @override
  String get winCounterCheck => 'Verificación en ventanilla';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Esta cuenta o $idLabel ya está inscrita. Una inscripción por persona.';
  }

  @override
  String get winIdentifier => 'identificador';

  @override
  String get winClosedNotRegistered =>
      'La inscripción está cerrada. No te inscribiste en esta convocatoria.';

  @override
  String get winRegisterOnce => 'Inscríbete una vez';

  @override
  String get winNoRush =>
      'Sin prisa: el primero en inscribirse vale lo mismo que el último.';

  @override
  String get winFullName => 'Nombre completo';

  @override
  String get winEnterName => 'Introduce tu nombre';

  @override
  String get winIdentHelper =>
      'Se guarda como una huella cifrada, no como número. Te lo pedirán en ventanilla.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Introduce $idLabel';
  }

  @override
  String get winRegister => 'Inscribirme';

  @override
  String get winYouCancelled =>
      'Cancelaste tu inscripción en esta convocatoria.';

  @override
  String get winCancelConfirmTitle => '¿Cancelar inscripción?';

  @override
  String get winCancelLoseSlot =>
      'Tu cita pasará al siguiente y no se podrá recuperar.';

  @override
  String get winCancelNoDraw => 'No participarás en el sorteo.';

  @override
  String get winCancelled => 'Cancelada';

  @override
  String get winCancelMine => 'Cancelar mi inscripción';

  @override
  String get winYouAreRegistered => 'Estás inscrito';

  @override
  String winDrawAfter(String time) {
    return 'El sorteo se hará después de $time. Vuelve entonces para ver tu resultado.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tienes $count oportunidades porque no ganaste en convocatorias anteriores.',
      one: 'Tienes 1 oportunidad',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Estás en la lista de espera';

  @override
  String winWaitlistRank(int rank) {
    return 'Tu puesto es $rank. Si alguien delante de ti cancela, su cita pasa a ti automáticamente.';
  }

  @override
  String get winYouGotSlot => 'Tienes una cita';

  @override
  String get winShowCode =>
      'Muestra este código en ventanilla. No se puede transferir a nadie.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Muestra este código con tu $idLabel en ventanilla. No se puede transferir a nadie.';
  }

  @override
  String get winStatAttempts => 'Solicitudes enviadas';

  @override
  String get winStatRegistered => 'Inscritos';

  @override
  String get winStatRejected => 'Duplicados rechazados';

  @override
  String get winStatSlots => 'Citas disponibles';

  @override
  String get winBoardTitle => 'Resultado público';

  @override
  String get winBoardHint =>
      'Mantén pulsado un nombre para cancelar su cita (p. ej., si no se presenta).';

  @override
  String get winBoardEmpty => 'Nadie se inscribió.';

  @override
  String get winStatusCancelled => 'Cancelada';

  @override
  String get winStatusWaitlist => 'Lista de espera';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oportunidades',
      one: '1 oportunidad',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'Tú';

  @override
  String winCancelEntryTitle(String name) {
    return '¿Cancelar la cita de $name?';
  }

  @override
  String get winCancelEntryBody => 'Pasará al siguiente de la lista.';

  @override
  String get winVerifyBadCommit =>
      'El número secreto no coincide con la huella publicada antes de la inscripción.';

  @override
  String get winVerifyOk =>
      'El número secreto coincide con la huella y el orden calculado en tu teléfono coincide exactamente con el publicado.';

  @override
  String get winVerifyBadOrder =>
      'El número secreto es correcto, ¡pero el orden publicado no coincide con el cálculo!';

  @override
  String get winVerifyTitle => 'No confíes en nadie: verifícalo tú';

  @override
  String get winVerifyBody =>
      'Este es el número secreto revelado tras el sorteo. Tu teléfono calcula el orden a partir de él sin consultar al servidor.';

  @override
  String get winVerifyButton => 'Recalcular en mi teléfono';

  @override
  String get counterTitle => 'Verificación en ventanilla';

  @override
  String get counterCode => 'Código de la cita';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel presentado';
  }

  @override
  String get counterCheck => 'Verificar';

  @override
  String get counterValid => 'Cita válida';

  @override
  String get counterNoMatch =>
      'Sin coincidencia: el código es incorrecto, está cancelado o no pertenece a esta persona.';

  @override
  String get adminNewOrg => 'Nueva organización';

  @override
  String get adminNewOrgIntro =>
      'La app sirve para cualquier organización que programa citas. Ayuda más cuando la demanda de tus citas supera lo que puedes atender: el sorteo acaba con la carrera, las reservas con bots y la reventa de citas.';

  @override
  String get adminOrgDetails => 'Datos de la organización';

  @override
  String get adminOrgName => 'Nombre de la organización';

  @override
  String get adminOrgNameHint => 'Clínica del Dr. Sami';

  @override
  String get adminEnterName => 'Introduce el nombre';

  @override
  String get adminShareCode => 'Código para compartir';

  @override
  String get adminShareCodeHelper => 'Los clientes escriben este código';

  @override
  String get adminSlugInvalid =>
      'Letras inglesas minúsculas, números y guiones (3–30)';

  @override
  String get adminShortDescOptional => 'Descripción breve (opcional)';

  @override
  String get adminCreate => 'Crear';

  @override
  String get adminShareTitle => 'Comparte tu organización con los clientes';

  @override
  String get adminShareHint =>
      'Los clientes escriben este código en \"Buscar una organización\".';

  @override
  String get adminServices => 'Servicios';

  @override
  String get adminNoServices => 'Aún no hay servicios';

  @override
  String get adminEdit => 'Editar';

  @override
  String get adminOpenWindowTooltip => 'Abrir una convocatoria';

  @override
  String get adminAddService => 'Añadir servicio';

  @override
  String get adminTeam => 'Equipo';

  @override
  String get adminTeamHelp =>
      'El personal verifica las citas en ventanilla y cancela las ausencias. Los admins gestionan todo. La persona debe iniciar sesión una vez en la app antes de ser añadida.';

  @override
  String get adminEmail => 'Correo electrónico';

  @override
  String get adminRoleStaff => 'Personal';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Cliente';

  @override
  String get adminAdded => 'Añadido';

  @override
  String get adminAdd => 'Añadir';

  @override
  String get adminNewService => 'Nuevo servicio';

  @override
  String get adminEditService => 'Editar servicio';

  @override
  String get adminServiceDetails => 'Datos del servicio';

  @override
  String get adminServiceName => 'Nombre del servicio';

  @override
  String get adminServiceNameHint => 'Primera consulta';

  @override
  String get adminBranchOptional => 'Sucursal o ubicación (opcional)';

  @override
  String get adminDescOptional => 'Descripción (opcional)';

  @override
  String get adminAllocationMode => 'Cómo se asignan las citas';

  @override
  String get adminPreventDuplicates => 'Evitar inscripciones duplicadas';

  @override
  String get adminPreventDuplicatesHelp =>
      'Siempre: una inscripción por cuenta. También puedes exigir un número que se verifica en ventanilla, para que una persona no pueda inscribirse con varias cuentas.';

  @override
  String get adminRequireId => 'Pedir al cliente un número de identificación';

  @override
  String get adminFieldName => 'Nombre del campo';

  @override
  String get adminFieldNameHint => 'DNI, n.º de expediente, n.º de estudiante…';

  @override
  String get adminEnterFieldName => 'Introduce el nombre del campo';

  @override
  String get adminSave => 'Guardar';

  @override
  String get adminSaved => 'Guardado';

  @override
  String adminWindowTitle(String name) {
    return 'Convocatoria: $name';
  }

  @override
  String get adminWhenCloses => '¿Cuándo cierra la inscripción?';

  @override
  String get adminFifoCloseHint =>
      'También puedes repartir las citas antes desde la página de la convocatoria.';

  @override
  String get adminLotteryCloseHint =>
      'Luego pulsa \"Hacer el sorteo\" en la página de la convocatoria. También puedes hacerlo antes.';

  @override
  String get adminSlotsToHandOut => 'Citas a repartir';

  @override
  String adminFromDay(String date) {
    return 'Desde el $date';
  }

  @override
  String get adminDaysCount => 'Número de días';

  @override
  String adminFromTime(String time) {
    return 'Desde $time';
  }

  @override
  String adminToTime(String time) {
    return 'Hasta $time';
  }

  @override
  String get adminSlotLength => 'Duración de la cita';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total: $count citas',
      one: 'Total: 1 cita',
      zero: 'Sin citas',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'La primera cita debe ser después del cierre de la inscripción.';

  @override
  String adminMaxSlots(int max) {
    return 'Como máximo $max citas por convocatoria.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count más';
  }

  @override
  String get adminRegistrationOpened => 'Inscripción abierta';

  @override
  String get adminOpenAndPublish =>
      'Abrir inscripción y publicar la huella del secreto';

  @override
  String get plansNameFree => 'Gratis';

  @override
  String get plansNameFair => 'Justo';

  @override
  String get plansNameSeniority => 'Antigüedad';

  @override
  String get plansTitle => 'Planes y precios';

  @override
  String get plansHero =>
      'La organización paga el plan. Los clientes siempre se inscriben gratis.';

  @override
  String plansCurrentIs(String plan) {
    return 'Plan actual: $plan';
  }

  @override
  String get plansCurrent => 'Plan actual';

  @override
  String get plansUpgrade => 'Mejorar';

  @override
  String get plansChoose => 'Elegir';

  @override
  String plansUpgraded(String plan) {
    return 'Tu organización ahora tiene el plan $plan';
  }

  @override
  String get plansFreePrice => 'Gratis';

  @override
  String plansPerMonth(String price) {
    return '$price / mes';
  }

  @override
  String get plansSuitsFree =>
      'Para lugares donde la demanda rara vez supera las citas: por orden de llegada.';

  @override
  String get plansSuitsFair =>
      'Para lugares concurridos donde la gente compite por las citas: un sorteo justo y verificable acaba con la carrera y los bots.';

  @override
  String get plansSuitsSeniority =>
      'Para citas escasas donde algunas personas siempre pierden: quienes más han esperado tienen turno garantizado.';

  @override
  String get plansFeatFifo => 'Por orden de llegada';

  @override
  String get plansFeatOneEntry => 'Una inscripción por identificación';

  @override
  String get plansFeatSlotOwner =>
      'Cita vinculada a su titular, comprobada en el mostrador';

  @override
  String get plansFeatReassign =>
      'Citas canceladas reasignadas automáticamente';

  @override
  String get plansFeatLottery =>
      'Sorteo: sin carrera en el segundo de apertura';

  @override
  String get plansFeatWeighted =>
      'Sorteo ponderado (los grupos prioritarios tienen más posibilidades)';

  @override
  String get plansFeatVerifiable =>
      'Sorteo verificable que cualquiera puede comprobar';

  @override
  String get plansFeatNoSprint =>
      'Sin carreras en el segundo en que se abre la inscripción';

  @override
  String get plansFeatBots =>
      'Los bots solo tienen una inscripción, como todos';

  @override
  String get plansFeatSeniority =>
      'Sorteo con antigüedad de espera: tras N derrotas seguidas, una cita garantizada';

  @override
  String get plansFeatNoShow => 'Quien no acude queda bloqueado 14 días';

  @override
  String get plansCompareTitle => 'Comparación justa';

  @override
  String get plansRowPrice => 'Inscripción gratuita para los clientes';

  @override
  String get plansRowOneEntry => 'Una inscripción por persona';

  @override
  String get plansRowNoRace => 'Sin carrera por el primer segundo';

  @override
  String get plansRowBots => 'Los bots no tienen ventaja';

  @override
  String get plansRowVerifiable => 'El resultado se puede verificar';

  @override
  String get plansRowPriority => 'Premia a quienes han esperado';

  @override
  String get plansRowLosers => 'Cita garantizada tras derrotas repetidas';

  @override
  String get plansRowNoShow => 'Penalización por no acudir';

  @override
  String get plansCompareLegend =>
      '✓ incluido · ◐ en parte (el sorteo ponderado da más posibilidades, no una garantía) · ✗ no incluido';

  @override
  String get plansNote =>
      'Los clientes siempre se inscriben gratis. Las suscripciones se renuevan cada mes mediante Google Play y se pueden cancelar en cualquier momento.';

  @override
  String get plansTestMode => 'Modo de prueba: sin pago real';

  @override
  String get adminPlanTitle => 'Plan';

  @override
  String get adminPlanHelp =>
      'Tu plan decide qué modos de asignación pueden usar tus servicios.';

  @override
  String get adminPlansButton => 'Planes y precios';

  @override
  String adminNeedsPlan(String plan) {
    return 'requiere $plan';
  }

  @override
  String get adminSeniorTitle => 'Antigüedad de espera';

  @override
  String get adminSeniorAfter => 'Derrotas antes de una cita garantizada';

  @override
  String get adminSeniorAfterHelp =>
      'Quien pierde esta cantidad de sorteos seguidos obtiene cita primero (2–10).';

  @override
  String get adminSeniorShare => '% máx. de citas garantizadas';

  @override
  String get adminSeniorShareHelp =>
      'El resto se sortea como siempre (10–100).';

  @override
  String get adminSeniorDays => 'Días antes de que caduquen las derrotas';

  @override
  String get adminSeniorDaysHelp =>
      'Las derrotas más antiguas ya no cuentan (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Quien no acude a su cita queda bloqueado 14 días; el personal marca las ausencias en el mostrador.';

  @override
  String get adminSeniorNeedsId =>
      'Obligatorio para la antigüedad, para que las derrotas sigan a la persona.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Introduce un número entero de $min a $max';
  }

  @override
  String get aboutPlansTitle => 'Planes';

  @override
  String get aboutPlansBody =>
      'Las organizaciones eligen un plan; los clientes siempre se inscriben gratis.';

  @override
  String get aboutPlanFree => 'por orden de llegada.';

  @override
  String get aboutPlanFair =>
      'al mes: sorteo, sorteo ponderado, sorteo verificable, sin carreras, los bots tienen una sola inscripción.';

  @override
  String get aboutPlanSeniority =>
      'al mes: todo lo de Justo más una cita garantizada tras derrotas repetidas y bloqueo para quien no acude.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Antigüedad de espera: quien haya perdido $after sorteos seguidos obtiene esta vez una cita garantizada. Hasta el $share % de las citas son para quienes más han esperado; el resto, por sorteo.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Has esperado $n rondas.',
      one: 'Has esperado $n ronda.',
      zero: 'Aún no has perdido ningún sorteo.',
    );
    return '$_temp0 Tras $after derrotas seguidas, tu cita está garantizada.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n de $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Esta ronda tienes derecho a una cita garantizada (hasta el $share % de las citas son para quienes más han esperado).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Antigüedad · esperó $n rondas',
      one: 'Antigüedad · esperó $n ronda',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'Las filas marcadas como Antigüedad van primero (más derrotas primero) y luego todos los demás según su puntuación del sorteo. La comprobación también recalcula esto.';

  @override
  String get counterMarkNoShow => 'Marcar como ausente';

  @override
  String get counterNoShowTitle => '¿Marcar como ausente?';

  @override
  String get counterNoShowBody =>
      'Úsalo solo si la persona no vino. En el modo antigüedad quedará bloqueada en este servicio durante 14 días.';

  @override
  String get counterNoShowDone => 'Marcado como ausente';

  @override
  String get counterNoShowFailed =>
      'No hay ninguna cita coincidente que marcar';
}
