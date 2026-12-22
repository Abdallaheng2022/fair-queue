// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Fila Justa';

  @override
  String get notConfigured =>
      'Esta versão não tem endereço de servidor.\nCompile novamente com SUPABASE_URL e SUPABASE_ANON_KEY.';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get language => 'Idioma';

  @override
  String get systemLanguage => 'Idioma do dispositivo';

  @override
  String get modeLottery => 'Sorteio';

  @override
  String get modeWeighted => 'Sorteio ponderado';

  @override
  String get modeFifo => 'Por ordem de chegada';

  @override
  String get modeLotteryHelp =>
      'Todos se inscrevem durante um período e depois há um sorteio que qualquer pessoa pode verificar. A hora da inscrição não importa.';

  @override
  String get modeWeightedHelp =>
      'Como o sorteio, mas quem perdeu em rodadas anteriores tem mais chances (até 5 vezes).';

  @override
  String get modeFifoHelp =>
      'Quem se inscreve primeiro fica com o primeiro horário. Indicado quando há horários para todos.';

  @override
  String get errNotAllowed => 'Você não tem permissão para esta ação.';

  @override
  String get errWindowClosed => 'A rodada de inscrição está encerrada.';

  @override
  String get errWindowOpen =>
      'Este serviço já tem uma rodada aberta. Faça o sorteio dela primeiro.';

  @override
  String get errUserNotFound =>
      'Nenhum usuário com este e-mail. Ele precisa entrar no app uma vez primeiro.';

  @override
  String get errInvalidInput => 'Dados inválidos. Verifique os campos.';

  @override
  String get errSignIn => 'Entre primeiro.';

  @override
  String get errSlugTaken =>
      'Este código de organização já está em uso. Escolha outro.';

  @override
  String get errSlugFormat =>
      'Código: letras inglesas minúsculas, números e hifens, de 3 a 30 caracteres.';

  @override
  String get errLogin => 'E-mail ou senha incorretos.';

  @override
  String get errOffline => 'Sem conexão com a internet.';

  @override
  String errGeneric(String details) {
    return 'Algo deu errado: $details';
  }

  @override
  String get modeSeniority => 'Sorteio com antiguidade de espera';

  @override
  String get modeSeniorityHelp =>
      'Um sorteio, mas quem perdeu várias vezes seguidas ganha um horário garantido na próxima vez. Ninguém espera para sempre.';

  @override
  String get errPlanRequired =>
      'Este modo de alocação não está no plano da sua organização. Faça upgrade do plano primeiro.';

  @override
  String get errNoShowPenalty =>
      'Você faltou ao seu último horário, por isso não pode se inscrever neste serviço por alguns dias.';

  @override
  String get errIdRequired =>
      'O modo antiguidade precisa de um campo de identificação (ex.: CPF ou RG) para que cada pessoa seja contada uma só vez.';

  @override
  String get errPlanLimit =>
      'Você atingiu o limite do seu plano. Faça upgrade para adicionar mais.';

  @override
  String get plansNameBusiness => 'Empresarial';

  @override
  String get plansSuitsBusiness =>
      'Para grandes centros que atendem milhares de clientes por mês.';

  @override
  String plansMonthly(String n) {
    return 'Até $n inscrições por mês';
  }

  @override
  String get plansMonthlyUnlimited => 'Inscrições ilimitadas';

  @override
  String get plansVolumeNote =>
      'O preço acompanha o seu tamanho: quando seus clientes ultrapassam o plano, você passa ao seguinte. Nenhum cliente é recusado.';

  @override
  String usageOf(String used, String limit) {
    return 'Este mês: $used de $limit inscrições';
  }

  @override
  String usageUnlimited(String used) {
    return 'Este mês: $used inscrições';
  }

  @override
  String get usageNear =>
      'Você usou quase todo o plano este mês. Faça upgrade para continuar abrindo janelas.';

  @override
  String usageGrace(String date) {
    return 'Você passou do limite do plano. Os clientes ainda podem se inscrever, e você pode abrir novas janelas até $date. Depois, faça upgrade.';
  }

  @override
  String get usageBlocked =>
      'Você passou do limite do plano. Faça upgrade para abrir novas janelas. Janelas abertas e agendamentos não são afetados.';

  @override
  String get errStoreUnavailable =>
      'O Google Play não está disponível neste aparelho. Instale ou atualize o Google Play e tente de novo.';

  @override
  String get homeNavEntries => 'Agenda';

  @override
  String get homeNavOrgs => 'Entidades';

  @override
  String get homeNavAbout => 'Sobre';

  @override
  String get aboutDeleteAccount => 'Excluir minha conta';

  @override
  String get aboutDeleteTitle => 'Excluir sua conta?';

  @override
  String get aboutDeleteBody =>
      'Sua conta e suas inscrições serão excluídas permanentemente, assim como qualquer organização da qual você seja o único administrador. Não é possível desfazer.';

  @override
  String get authTagline =>
      'Agendamentos sem corrida nem cambistas, para qualquer organização que atende clientes.';

  @override
  String get authConfirmSent =>
      'Enviamos um link de confirmação para o seu e-mail. Abra-o neste celular e o app fará seu login.';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authEmailInvalid => 'E-mail inválido';

  @override
  String get authPassword => 'Senha';

  @override
  String authPasswordShort(int count) {
    return 'Pelo menos $count caracteres';
  }

  @override
  String get authSignUp => 'Criar conta';

  @override
  String get authSignIn => 'Entrar';

  @override
  String get authHaveAccount => 'Já tenho conta: entrar';

  @override
  String get authNoAccount => 'Ainda não tenho conta: criar';

  @override
  String get homeTabExplore => 'Buscar';

  @override
  String get homeTabEntries => 'Meus agendamentos';

  @override
  String get homeTabOrgs => 'Minhas organizações';

  @override
  String get homeTabAbout => 'Sobre';

  @override
  String get homeExploreTitle => 'Encontrar uma organização';

  @override
  String get homeExploreHero =>
      'Olá! Digite o código de uma organização para ver seus serviços e se inscrever.';

  @override
  String get homeEnterCode => 'Digite o código da organização';

  @override
  String get homeEnterCodeHelp =>
      'A organização fornece um código como clinic-sami, ou um QR code para escanear.';

  @override
  String get homeOpen => 'Abrir';

  @override
  String get homeExploreNote =>
      'Um app para qualquer organização, mais útil quando a procura supera os horários disponíveis. Detalhes em \"Sobre\".';

  @override
  String get homeEntriesHero =>
      'Todos os agendamentos em que você se inscreveu e o resultado.';

  @override
  String get homeEntriesEmpty =>
      'Você ainda não se inscreveu em nenhum agendamento.';

  @override
  String get homeStatusCancelled => 'Cancelado';

  @override
  String homeStatusRegistered(String time) {
    return 'Inscrito · sorteio $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'Seu horário: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'Lista de espera · sua posição $rank';
  }

  @override
  String get homeOrgsHero => 'Organizações que você gerencia ou onde trabalha.';

  @override
  String get homeRoleAdmin => 'Admin';

  @override
  String get homeRoleStaff => 'Equipe';

  @override
  String get homeOrgsEmpty =>
      'Você não gerencia nenhuma organização. Se agenda atendimentos para clientes, crie a sua.';

  @override
  String get homeCreateOrg => 'Criar uma organização';

  @override
  String get aboutHero =>
      'Agendamentos justos: sem corrida, sem robôs, sem cambistas.';

  @override
  String get aboutWhoTitle => 'Para quem é este app?';

  @override
  String get aboutWhoBody =>
      'Para qualquer organização que agenda atendimentos: clínica, universidade, centro de formação, loja, escritório de serviços ou órgão público.';

  @override
  String get aboutWhereTitle => 'Onde ele mais ajuda?';

  @override
  String get aboutWhereBody =>
      'Quando a procura supera os horários disponíveis, as pessoas correm no primeiro segundo, robôs pegam os horários e cambistas os revendem:';

  @override
  String get aboutWhereList =>
      '• Um médico com agenda lotada por meses\n• Matrícula em cursos com vagas limitadas\n• Um lançamento de produto limitado\n• Um serviço público lotado';

  @override
  String get aboutWhenNotTitle => 'Quando você não precisa dele?';

  @override
  String get aboutWhenNotBody =>
      'Se seus horários dão para todos, qualquer app de agendamento comum serve. Você também pode escolher \"Por ordem de chegada\" aqui, e funciona como um agendamento normal.';

  @override
  String get aboutHowTitle => 'Como funciona?';

  @override
  String get aboutHowBody =>
      '1. A organização abre uma rodada de inscrição e publica a impressão digital de um número secreto antes de as inscrições começarem.\n2. Cada pessoa se inscreve uma vez, a qualquer momento durante a rodada. Rapidez não ajuda.\n3. Após o encerramento, o sorteio é feito e o segredo é revelado, então qualquer pessoa pode refazer o cálculo no celular e obter o mesmo resultado.\n4. O horário pertence ao titular e não pode ser transferido. Se for cancelado, passa automaticamente para o próximo da fila.';

  @override
  String get aboutFairTitle =>
      'Por que não por ordem de chegada? O sorteio é justo?';

  @override
  String get aboutFairBody =>
      '• Quando há menos horários que interessados, a ordem de chegada favorece robôs, internet mais rápida e cambistas que pegam tudo no primeiro segundo para revender.\n• No sorteio, todos que se inscrevem antes do prazo têm exatamente a mesma chance. Inscrever-se cedo não dá vantagem e inscrever-se tarde não tira; o prazo é público.\n• No modo ponderado, quem perdeu antes recebe chances extras, até 5 vezes.\n• Qualquer pessoa pode verificar o sorteio por conta própria.\n• Se houver horários para todos, a organização pode escolher \"Por ordem de chegada\".';

  @override
  String get aboutSignOut => 'Sair';

  @override
  String get orgTitle => 'Organização';

  @override
  String get orgNotFound => 'Nenhuma organização com este código.';

  @override
  String get orgYouAdmin => 'Você gerencia esta organização';

  @override
  String get orgYouStaff => 'Você trabalha nesta organização';

  @override
  String get orgManage => 'Gerenciar organização e serviços';

  @override
  String get orgNoServices => 'Ainda não há serviços.';

  @override
  String get orgNoWindow => 'Nenhuma rodada de inscrição no momento';

  @override
  String orgDrawn(String slots) {
    return 'Sorteio feito · $slots horários';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'Inscrições abertas até $time · $slots horários · $count inscritos';
  }

  @override
  String get orgClosed => 'Inscrições encerradas · aguardando o sorteio';

  @override
  String get orgOpen => 'Aberta';

  @override
  String get orgClosedChip => 'Encerrada';

  @override
  String get winTitle => 'Agendamentos';

  @override
  String get winDrawn => 'Sorteio feito';

  @override
  String get winOpen => 'Inscrições abertas';

  @override
  String get winClosed => 'Inscrições encerradas';

  @override
  String winClosesAt(String time) {
    return 'Fim das inscrições: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'Inscrições encerradas: $time';
  }

  @override
  String get winCommitLabel =>
      'Impressão digital do número secreto, publicada antes das inscrições';

  @override
  String get winCloseAndAssign => 'Encerrar inscrições e distribuir horários';

  @override
  String get winCloseAndDraw => 'Encerrar inscrições e fazer o sorteio';

  @override
  String get winDrawConfirmTitle => 'Fazer o sorteio?';

  @override
  String get winDrawConfirmBody =>
      'As inscrições serão encerradas imediatamente. Isso não pode ser desfeito.';

  @override
  String get winDrawDone => 'Sorteio concluído';

  @override
  String get winCounterCheck => 'Verificação no balcão';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'Esta conta ou $idLabel já está inscrita. Uma inscrição por pessoa.';
  }

  @override
  String get winIdentifier => 'identificador';

  @override
  String get winClosedNotRegistered =>
      'As inscrições estão encerradas. Você não se inscreveu nesta rodada.';

  @override
  String get winRegisterOnce => 'Inscreva-se uma vez';

  @override
  String get winNoRush =>
      'Sem pressa: o primeiro a se inscrever vale o mesmo que o último.';

  @override
  String get winFullName => 'Nome completo';

  @override
  String get winEnterName => 'Digite seu nome';

  @override
  String get winIdentHelper =>
      'Guardado como impressão digital criptografada, não como número. Será pedido no balcão.';

  @override
  String winEnterIdent(String idLabel) {
    return 'Digite $idLabel';
  }

  @override
  String get winRegister => 'Inscrever-se';

  @override
  String get winYouCancelled => 'Você cancelou sua inscrição nesta rodada.';

  @override
  String get winCancelConfirmTitle => 'Cancelar inscrição?';

  @override
  String get winCancelLoseSlot =>
      'Seu horário passará para o próximo da fila e não poderá ser recuperado.';

  @override
  String get winCancelNoDraw => 'Você não participará do sorteio.';

  @override
  String get winCancelled => 'Cancelado';

  @override
  String get winCancelMine => 'Cancelar minha inscrição';

  @override
  String get winYouAreRegistered => 'Você está inscrito';

  @override
  String winDrawAfter(String time) {
    return 'O sorteio será feito após $time. Volte depois para ver seu resultado.';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você tem $count chances porque não ganhou em rodadas anteriores.',
      one: 'Você tem 1 chance',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'Você está na lista de espera';

  @override
  String winWaitlistRank(int rank) {
    return 'Sua posição é $rank. Se alguém à sua frente cancelar, o horário passa para você automaticamente.';
  }

  @override
  String get winYouGotSlot => 'Você tem um horário';

  @override
  String get winShowCode =>
      'Mostre este código no balcão. Ele não pode ser transferido a ninguém.';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'Mostre este código com seu $idLabel no balcão. Ele não pode ser transferido a ninguém.';
  }

  @override
  String get winStatAttempts => 'Pedidos enviados';

  @override
  String get winStatRegistered => 'Inscritos';

  @override
  String get winStatRejected => 'Duplicados rejeitados';

  @override
  String get winStatSlots => 'Horários disponíveis';

  @override
  String get winBoardTitle => 'Resultado público';

  @override
  String get winBoardHint =>
      'Toque e segure um nome para cancelar o horário (ex.: não compareceu).';

  @override
  String get winBoardEmpty => 'Ninguém se inscreveu.';

  @override
  String get winStatusCancelled => 'Cancelado';

  @override
  String get winStatusWaitlist => 'Lista de espera';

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
  String get winYou => 'Você';

  @override
  String winCancelEntryTitle(String name) {
    return 'Cancelar o horário de $name?';
  }

  @override
  String get winCancelEntryBody => 'Ele passará para o próximo da fila.';

  @override
  String get winVerifyBadCommit =>
      'O número secreto não corresponde à impressão digital publicada antes das inscrições.';

  @override
  String get winVerifyOk =>
      'O número secreto corresponde à impressão digital, e a ordem calculada no seu celular é exatamente igual à publicada.';

  @override
  String get winVerifyBadOrder =>
      'O número secreto está correto, mas a ordem publicada não corresponde ao cálculo!';

  @override
  String get winVerifyTitle => 'Não confie em ninguém: verifique você mesmo';

  @override
  String get winVerifyBody =>
      'Este é o número secreto revelado após o sorteio. Seu celular calcula a ordem a partir dele sem consultar o servidor.';

  @override
  String get winVerifyButton => 'Recalcular no meu celular';

  @override
  String get counterTitle => 'Verificação no balcão';

  @override
  String get counterCode => 'Código do agendamento';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabel apresentado';
  }

  @override
  String get counterCheck => 'Verificar';

  @override
  String get counterValid => 'Agendamento válido';

  @override
  String get counterNoMatch =>
      'Sem correspondência: o código está errado, foi cancelado ou não pertence a esta pessoa.';

  @override
  String get adminNewOrg => 'Nova organização';

  @override
  String get adminNewOrgIntro =>
      'O app serve para qualquer organização que agenda atendimentos. Ajuda mais quando a procura pelos seus horários supera o que você consegue atender: o sorteio acaba com a corrida, as reservas por robôs e a revenda de horários.';

  @override
  String get adminOrgDetails => 'Dados da organização';

  @override
  String get adminOrgName => 'Nome da organização';

  @override
  String get adminOrgNameHint => 'Clínica do Dr. Sami';

  @override
  String get adminEnterName => 'Digite o nome';

  @override
  String get adminShareCode => 'Código de compartilhamento';

  @override
  String get adminShareCodeHelper => 'Os clientes digitam este código';

  @override
  String get adminSlugInvalid =>
      'Letras inglesas minúsculas, números e hifens (3–30)';

  @override
  String get adminShortDescOptional => 'Descrição curta (opcional)';

  @override
  String get adminCreate => 'Criar';

  @override
  String get adminShareTitle => 'Compartilhe sua organização com os clientes';

  @override
  String get adminShareHint =>
      'Os clientes digitam este código em \"Encontrar uma organização\".';

  @override
  String get adminServices => 'Serviços';

  @override
  String get adminNoServices => 'Ainda não há serviços';

  @override
  String get adminEdit => 'Editar';

  @override
  String get adminOpenWindowTooltip => 'Abrir uma rodada de inscrição';

  @override
  String get adminAddService => 'Adicionar serviço';

  @override
  String get adminTeam => 'Equipe';

  @override
  String get adminTeamHelp =>
      'A equipe verifica os agendamentos no balcão e cancela quem não comparece. Admins gerenciam tudo. A pessoa precisa entrar no app uma vez antes de ser adicionada.';

  @override
  String get adminEmail => 'E-mail';

  @override
  String get adminRoleStaff => 'Equipe';

  @override
  String get adminRoleAdmin => 'Admin';

  @override
  String get adminRoleCustomer => 'Cliente';

  @override
  String get adminAdded => 'Adicionado';

  @override
  String get adminAdd => 'Adicionar';

  @override
  String get adminNewService => 'Novo serviço';

  @override
  String get adminEditService => 'Editar serviço';

  @override
  String get adminServiceDetails => 'Dados do serviço';

  @override
  String get adminServiceName => 'Nome do serviço';

  @override
  String get adminServiceNameHint => 'Primeira consulta';

  @override
  String get adminBranchOptional => 'Filial ou local (opcional)';

  @override
  String get adminDescOptional => 'Descrição (opcional)';

  @override
  String get adminAllocationMode => 'Como os horários são distribuídos';

  @override
  String get adminPreventDuplicates => 'Impedir inscrições duplicadas';

  @override
  String get adminPreventDuplicatesHelp =>
      'Sempre: uma inscrição por conta. Você também pode exigir um número verificado no balcão, para que uma pessoa não se inscreva com várias contas.';

  @override
  String get adminRequireId => 'Pedir ao cliente um número de documento';

  @override
  String get adminFieldName => 'Nome do campo';

  @override
  String get adminFieldNameHint => 'CPF, nº do prontuário, nº de matrícula…';

  @override
  String get adminEnterFieldName => 'Digite o nome do campo';

  @override
  String get adminSave => 'Salvar';

  @override
  String get adminSaved => 'Salvo';

  @override
  String adminWindowTitle(String name) {
    return 'Rodada: $name';
  }

  @override
  String get adminWhenCloses => 'Quando as inscrições terminam?';

  @override
  String get adminFifoCloseHint =>
      'Você também pode distribuir os horários antes pela página da rodada.';

  @override
  String get adminLotteryCloseHint =>
      'Depois toque em \"Fazer o sorteio\" na página da rodada. Você também pode fazê-lo antes.';

  @override
  String get adminSlotsToHandOut => 'Horários a distribuir';

  @override
  String adminFromDay(String date) {
    return 'A partir de $date';
  }

  @override
  String get adminDaysCount => 'Número de dias';

  @override
  String adminFromTime(String time) {
    return 'Das $time';
  }

  @override
  String adminToTime(String time) {
    return 'Até $time';
  }

  @override
  String get adminSlotLength => 'Duração do horário';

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
      other: 'Total: $count horários',
      one: 'Total: 1 horário',
      zero: 'Nenhum horário',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose =>
      'O primeiro horário deve ser depois do fim das inscrições.';

  @override
  String adminMaxSlots(int max) {
    return 'No máximo $max horários por rodada.';
  }

  @override
  String adminMoreSlots(int count) {
    return '+$count a mais';
  }

  @override
  String get adminRegistrationOpened => 'Inscrições abertas';

  @override
  String get adminOpenAndPublish =>
      'Abrir inscrições e publicar a impressão digital do segredo';

  @override
  String get plansNameFree => 'Grátis';

  @override
  String get plansNameFair => 'Justo';

  @override
  String get plansNameSeniority => 'Antiguidade';

  @override
  String get plansTitle => 'Planos e preços';

  @override
  String get plansHero =>
      'A organização paga o plano. Os clientes sempre se inscrevem de graça.';

  @override
  String plansCurrentIs(String plan) {
    return 'Plano atual: $plan';
  }

  @override
  String get plansCurrent => 'Plano atual';

  @override
  String get plansUpgrade => 'Fazer upgrade';

  @override
  String get plansChoose => 'Escolher';

  @override
  String plansUpgraded(String plan) {
    return 'Sua organização agora está no plano $plan';
  }

  @override
  String get plansFreePrice => 'Grátis';

  @override
  String plansPerMonth(String price) {
    return '$price / mês';
  }

  @override
  String get plansSuitsFree =>
      'Para locais onde a procura raramente supera os horários: por ordem de chegada.';

  @override
  String get plansSuitsFair =>
      'Para locais movimentados onde as pessoas disputam os horários: um sorteio justo e verificável acaba com a corrida e com os bots.';

  @override
  String get plansSuitsSeniority =>
      'Para horários escassos onde algumas pessoas sempre perdem: quem esperou mais tem a vez garantida.';

  @override
  String get plansFeatFifo => 'Por ordem de chegada';

  @override
  String get plansFeatOneEntry => 'Uma inscrição por identificação';

  @override
  String get plansFeatSlotOwner =>
      'Horário vinculado ao titular, conferido no balcão';

  @override
  String get plansFeatReassign =>
      'Horários cancelados redistribuídos automaticamente';

  @override
  String get plansFeatLottery => 'Sorteio: sem corrida no segundo da abertura';

  @override
  String get plansFeatWeighted =>
      'Sorteio ponderado (grupos prioritários têm mais chances)';

  @override
  String get plansFeatVerifiable => 'Sorteio verificável por qualquer pessoa';

  @override
  String get plansFeatNoSprint =>
      'Sem disparada no segundo em que a inscrição abre';

  @override
  String get plansFeatBots => 'Bots têm só uma inscrição, como todo mundo';

  @override
  String get plansFeatSeniority =>
      'Sorteio com antiguidade de espera: após N derrotas seguidas, um horário garantido';

  @override
  String get plansFeatNoShow => 'Faltosos bloqueados por 14 dias';

  @override
  String get plansCompareTitle => 'Comparação justa';

  @override
  String get plansRowPrice => 'Inscrição grátis para os clientes';

  @override
  String get plansRowOneEntry => 'Uma inscrição por pessoa';

  @override
  String get plansRowNoRace => 'Sem corrida pelo primeiro segundo';

  @override
  String get plansRowBots => 'Bots não têm vantagem';

  @override
  String get plansRowVerifiable => 'O resultado pode ser verificado';

  @override
  String get plansRowPriority => 'Recompensa quem esperou';

  @override
  String get plansRowLosers => 'Horário garantido após derrotas repetidas';

  @override
  String get plansRowNoShow => 'Penalidade para faltosos';

  @override
  String get plansCompareLegend =>
      '✓ incluído · ◐ em parte (o sorteio ponderado dá mais chances, não uma garantia) · ✗ não incluído';

  @override
  String get plansNote =>
      'Os clientes sempre se inscrevem de graça. As assinaturas são renovadas mensalmente pelo Google Play e podem ser canceladas a qualquer momento.';

  @override
  String get plansTestMode => 'Modo de teste: sem pagamento real';

  @override
  String get adminPlanTitle => 'Plano';

  @override
  String get adminPlanHelp =>
      'Seu plano define quais modos de alocação seus serviços podem usar.';

  @override
  String get adminPlansButton => 'Planos e preços';

  @override
  String adminNeedsPlan(String plan) {
    return 'requer $plan';
  }

  @override
  String get adminSeniorTitle => 'Antiguidade de espera';

  @override
  String get adminSeniorAfter => 'Derrotas antes de um horário garantido';

  @override
  String get adminSeniorAfterHelp =>
      'Quem perdeu essa quantidade de sorteios seguidos recebe um horário primeiro (2–10).';

  @override
  String get adminSeniorShare => '% máx. de horários garantidos';

  @override
  String get adminSeniorShareHelp =>
      'O restante é sorteado normalmente (10–100).';

  @override
  String get adminSeniorDays => 'Dias até as derrotas expirarem';

  @override
  String get adminSeniorDaysHelp =>
      'Derrotas mais antigas deixam de contar (7–365).';

  @override
  String get adminSeniorNoShow =>
      'Quem falta ao seu horário fica bloqueado por 14 dias; a equipe marca as faltas no balcão.';

  @override
  String get adminSeniorNeedsId =>
      'Obrigatório para a antiguidade, para que as derrotas acompanhem a pessoa.';

  @override
  String adminNumberRange(int min, int max) {
    return 'Digite um número inteiro de $min a $max';
  }

  @override
  String get aboutPlansTitle => 'Planos';

  @override
  String get aboutPlansBody =>
      'As organizações escolhem um plano; os clientes sempre se inscrevem de graça.';

  @override
  String get aboutPlanFree => 'por ordem de chegada.';

  @override
  String get aboutPlanFair =>
      'por mês: sorteio, sorteio ponderado, sorteio verificável, sem corrida, bots têm uma só inscrição.';

  @override
  String get aboutPlanSeniority =>
      'por mês: tudo do Justo mais um horário garantido após derrotas repetidas e bloqueio para faltosos.';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'Antiguidade de espera: quem perdeu $after sorteios seguidos ganha um horário garantido desta vez. Até $share% dos horários vão para quem espera há mais tempo; o restante, por sorteio.';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Você esperou $n rodadas.',
      one: 'Você esperou $n rodada.',
      zero: 'Você ainda não perdeu nenhum sorteio.',
    );
    return '$_temp0 Após $after derrotas seguidas, seu horário é garantido.';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n de $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'Você tem direito a um horário garantido nesta rodada (até $share% dos horários vão para quem espera há mais tempo).';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Antiguidade · esperou $n rodadas',
      one: 'Antiguidade · esperou $n rodada',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'As linhas marcadas como Antiguidade vêm primeiro (mais derrotas primeiro), depois todos os outros pela pontuação do sorteio. A verificação também recalcula isso.';

  @override
  String get counterMarkNoShow => 'Marcar como falta';

  @override
  String get counterNoShowTitle => 'Marcar como falta?';

  @override
  String get counterNoShowBody =>
      'Use apenas se a pessoa não veio. No modo antiguidade, ela ficará bloqueada neste serviço por 14 dias.';

  @override
  String get counterNoShowDone => 'Marcado como falta';

  @override
  String get counterNoShowFailed => 'Nenhum horário correspondente para marcar';
}
