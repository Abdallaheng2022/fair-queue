// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'คิวยุติธรรม';

  @override
  String get notConfigured =>
      'บิลด์นี้ไม่มีที่อยู่เซิร์ฟเวอร์\nโปรดบิลด์ใหม่ด้วย SUPABASE_URL และ SUPABASE_ANON_KEY';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get language => 'ภาษา';

  @override
  String get systemLanguage => 'ภาษาของอุปกรณ์';

  @override
  String get modeLottery => 'จับฉลาก';

  @override
  String get modeWeighted => 'จับฉลากแบบถ่วงน้ำหนัก';

  @override
  String get modeFifo => 'มาก่อนได้ก่อน';

  @override
  String get modeLotteryHelp =>
      'ทุกคนลงทะเบียนในช่วงเวลาที่กำหนด แล้วจับฉลากที่ใครก็ตรวจสอบได้ เวลาที่ลงทะเบียนไม่มีผล';

  @override
  String get modeWeightedHelp =>
      'เหมือนการจับฉลาก แต่ผู้ที่ไม่ได้รับเลือกในรอบก่อนจะมีโอกาสมากขึ้น (สูงสุด 5 เท่า)';

  @override
  String get modeFifoHelp =>
      'ใครลงทะเบียนก่อนได้คิวแรก เหมาะเมื่อคิวมีพอสำหรับทุกคน';

  @override
  String get errNotAllowed => 'คุณไม่มีสิทธิ์ทำรายการนี้';

  @override
  String get errWindowClosed => 'ปิดรับลงทะเบียนแล้ว';

  @override
  String get errWindowOpen => 'บริการนี้มีรอบที่เปิดอยู่แล้ว โปรดจับฉลากก่อน';

  @override
  String get errUserNotFound =>
      'ไม่พบผู้ใช้อีเมลนี้ ผู้ใช้ต้องเข้าสู่ระบบแอปหนึ่งครั้งก่อน';

  @override
  String get errInvalidInput => 'ข้อมูลไม่ถูกต้อง โปรดตรวจสอบช่องข้อมูล';

  @override
  String get errSignIn => 'โปรดเข้าสู่ระบบก่อน';

  @override
  String get errSlugTaken => 'รหัสองค์กรนี้ถูกใช้แล้ว โปรดเลือกรหัสอื่น';

  @override
  String get errSlugFormat =>
      'รหัส: อักษรภาษาอังกฤษตัวเล็ก ตัวเลข และขีดกลาง 3 ถึง 30 ตัวอักษร';

  @override
  String get errLogin => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get errOffline => 'ไม่มีการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String errGeneric(String details) {
    return 'เกิดข้อผิดพลาด: $details';
  }

  @override
  String get modeSeniority => 'จับฉลากพร้อมสิทธิ์ผู้รอนาน';

  @override
  String get modeSeniorityHelp =>
      'จับฉลาก แต่ผู้ที่ไม่ได้รับคัดเลือกหลายครั้งติดต่อกันจะได้รับคิวรับประกันในครั้งถัดไป ไม่มีใครต้องรอตลอดไป';

  @override
  String get errPlanRequired =>
      'รูปแบบการจัดสรรนี้ไม่อยู่ในแพ็กเกจขององค์กรคุณ โปรดอัปเกรดแพ็กเกจก่อน';

  @override
  String get errNoShowPenalty =>
      'คุณไม่ได้มาตามนัดครั้งล่าสุด จึงไม่สามารถลงทะเบียนบริการนี้ได้สักระยะ';

  @override
  String get errIdRequired =>
      'โหมดสิทธิ์ผู้รอนานต้องมีช่อง ID (เช่น เลขบัตรประชาชน) เพื่อให้นับแต่ละคนเพียงครั้งเดียว';

  @override
  String get errPlanLimit =>
      'คุณใช้ครบขีดจำกัดของแพ็กเกจแล้ว อัปเกรดแพ็กเกจเพื่อเพิ่มอีก';

  @override
  String get plansNameBusiness => 'ธุรกิจ';

  @override
  String get plansSuitsBusiness =>
      'สำหรับศูนย์ขนาดใหญ่ที่ให้บริการลูกค้าหลายพันคนต่อเดือน';

  @override
  String plansMonthly(String n) {
    return 'ลงทะเบียนได้สูงสุด $n รายการต่อเดือน';
  }

  @override
  String get plansMonthlyUnlimited => 'ลงทะเบียนไม่จำกัด';

  @override
  String get plansVolumeNote =>
      'ราคาเป็นไปตามขนาดของคุณ: เมื่อลูกค้าเกินแพ็กเกจ คุณก็ย้ายไปแพ็กเกจถัดไป เราไม่เคยปฏิเสธลูกค้า';

  @override
  String usageOf(String used, String limit) {
    return 'เดือนนี้: $used จาก $limit รายการ';
  }

  @override
  String usageUnlimited(String used) {
    return 'เดือนนี้: $used รายการ';
  }

  @override
  String get usageNear =>
      'เดือนนี้คุณใช้แพ็กเกจไปเกือบหมดแล้ว อัปเกรดเพื่อเปิดช่วงลงทะเบียนต่อได้';

  @override
  String usageGrace(String date) {
    return 'คุณใช้เกินขีดจำกัดของแพ็กเกจแล้ว ลูกค้ายังลงทะเบียนได้ และคุณเปิดช่วงใหม่ได้จนถึง $date หลังจากนั้นโปรดอัปเกรด';
  }

  @override
  String get usageBlocked =>
      'คุณใช้เกินขีดจำกัดของแพ็กเกจแล้ว อัปเกรดเพื่อเปิดช่วงใหม่ ช่วงที่เปิดอยู่และนัดหมายไม่ได้รับผลกระทบ';

  @override
  String get errStoreUnavailable =>
      'อุปกรณ์นี้ใช้ Google Play ไม่ได้ ติดตั้งหรืออัปเดต Google Play แล้วลองอีกครั้ง';

  @override
  String get homeNavEntries => 'นัดหมาย';

  @override
  String get homeNavOrgs => 'องค์กร';

  @override
  String get homeNavAbout => 'เกี่ยวกับ';

  @override
  String get aboutDeleteAccount => 'ลบบัญชีของฉัน';

  @override
  String get aboutDeleteTitle => 'ลบบัญชีของคุณ?';

  @override
  String get aboutDeleteBody =>
      'บัญชีและการลงทะเบียนของคุณจะถูกลบถาวร รวมถึงองค์กรที่คุณเป็นผู้ดูแลเพียงคนเดียว ไม่สามารถย้อนกลับได้';

  @override
  String get authTagline =>
      'นัดหมายโดยไม่ต้องแย่งและไม่มีนายหน้า สำหรับทุกองค์กรที่รับนัดลูกค้า';

  @override
  String get authConfirmSent =>
      'เราส่งลิงก์ยืนยันไปที่อีเมลของคุณแล้ว เปิดบนโทรศัพท์เครื่องนี้แล้วแอปจะพาคุณเข้าสู่ระบบ';

  @override
  String get authEmail => 'อีเมล';

  @override
  String get authEmailInvalid => 'อีเมลไม่ถูกต้อง';

  @override
  String get authPassword => 'รหัสผ่าน';

  @override
  String authPasswordShort(int count) {
    return 'อย่างน้อย $count ตัวอักษร';
  }

  @override
  String get authSignUp => 'สร้างบัญชี';

  @override
  String get authSignIn => 'เข้าสู่ระบบ';

  @override
  String get authHaveAccount => 'มีบัญชีแล้ว: เข้าสู่ระบบ';

  @override
  String get authNoAccount => 'ยังไม่มีบัญชี: สร้างบัญชี';

  @override
  String get homeTabExplore => 'ค้นหา';

  @override
  String get homeTabEntries => 'นัดของฉัน';

  @override
  String get homeTabOrgs => 'องค์กรของฉัน';

  @override
  String get homeTabAbout => 'เกี่ยวกับ';

  @override
  String get homeExploreTitle => 'ค้นหาองค์กร';

  @override
  String get homeExploreHero =>
      'สวัสดี! ใส่รหัสองค์กรเพื่อดูบริการและลงทะเบียน';

  @override
  String get homeEnterCode => 'ใส่รหัสองค์กร';

  @override
  String get homeEnterCodeHelp =>
      'องค์กรจะให้รหัสเช่น clinic-sami หรือ QR โค้ดสำหรับสแกน';

  @override
  String get homeOpen => 'เปิด';

  @override
  String get homeExploreNote =>
      'แอปทั่วไปสำหรับทุกองค์กร มีประโยชน์ที่สุดเมื่อความต้องการมากกว่าคิวที่มี รายละเอียดใน \"เกี่ยวกับ\"';

  @override
  String get homeEntriesHero => 'นัดหมายทั้งหมดที่คุณลงทะเบียนและผลลัพธ์';

  @override
  String get homeEntriesEmpty => 'คุณยังไม่ได้ลงทะเบียนนัดหมายใดเลย';

  @override
  String get homeStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String homeStatusRegistered(String time) {
    return 'ลงทะเบียนแล้ว · จับฉลาก $time';
  }

  @override
  String homeStatusSlot(String time) {
    return 'นัดของคุณ: $time';
  }

  @override
  String homeStatusWaiting(String rank) {
    return 'รายชื่อสำรอง · ลำดับที่ $rank';
  }

  @override
  String get homeOrgsHero => 'องค์กรที่คุณดูแลหรือทำงานอยู่';

  @override
  String get homeRoleAdmin => 'ผู้ดูแล';

  @override
  String get homeRoleStaff => 'เจ้าหน้าที่';

  @override
  String get homeOrgsEmpty =>
      'คุณยังไม่ได้ดูแลองค์กรใด หากคุณรับนัดลูกค้า ให้สร้างองค์กรของคุณ';

  @override
  String get homeCreateOrg => 'สร้างองค์กรใหม่';

  @override
  String get aboutHero =>
      'นัดหมายอย่างยุติธรรม: ไม่ต้องแย่ง ไม่มีบอท ไม่มีนายหน้า';

  @override
  String get aboutWhoTitle => 'แอปนี้เหมาะกับใคร?';

  @override
  String get aboutWhoBody =>
      'ทุกองค์กรที่รับนัดลูกค้า: คลินิก มหาวิทยาลัย ศูนย์ฝึกอบรม ร้านค้า สำนักงานบริการ หรือหน่วยงานรัฐ';

  @override
  String get aboutWhereTitle => 'ช่วยได้มากที่สุดเมื่อไหร่?';

  @override
  String get aboutWhereBody =>
      'เมื่อความต้องการมากกว่าคิวที่มี ผู้คนแย่งกันในวินาทีแรก บอทแย่งคิว และนายหน้านำไปขายต่อ:';

  @override
  String get aboutWhereList =>
      '• แพทย์ที่คิวเต็มยาวหลายเดือน\n• ลงทะเบียนเรียนที่มีที่นั่งจำกัด\n• สินค้าจำนวนจำกัด\n• บริการสาธารณะที่คนแน่น';

  @override
  String get aboutWhenNotTitle => 'เมื่อไหร่ที่ไม่จำเป็น?';

  @override
  String get aboutWhenNotBody =>
      'ถ้าคิวมีพอสำหรับทุกคน แอปจองทั่วไปก็เพียงพอ คุณยังเลือก \"มาก่อนได้ก่อน\" ที่นี่ได้ และจะทำงานเหมือนการจองปกติ';

  @override
  String get aboutHowTitle => 'ทำงานอย่างไร?';

  @override
  String get aboutHowBody =>
      '1. องค์กรเปิดรอบลงทะเบียน และเผยแพร่ลายนิ้วมือของตัวเลขลับก่อนเริ่มลงทะเบียน\n2. ทุกคนลงทะเบียนครั้งเดียว เมื่อไหร่ก็ได้ในรอบนั้น ความเร็วไม่ช่วยอะไร\n3. หลังปิดรับ ระบบจับฉลากและเปิดเผยตัวเลขลับ ทุกคนจึงคำนวณซ้ำบนโทรศัพท์ของตัวเองและได้ผลเดียวกัน\n4. นัดหมายเป็นของเจ้าของและโอนให้ผู้อื่นไม่ได้ หากถูกยกเลิก จะส่งต่อให้คนถัดไปโดยอัตโนมัติ';

  @override
  String get aboutFairTitle =>
      'ทำไมไม่ใช้มาก่อนได้ก่อน? การจับฉลากยุติธรรมไหม?';

  @override
  String get aboutFairBody =>
      '• เมื่อคิวน้อยกว่าผู้สมัคร การมาก่อนได้ก่อนเป็นประโยชน์กับบอท คนที่เน็ตเร็วกว่า และนายหน้าที่แย่งคิวทั้งหมดในวินาทีแรกไปขายต่อ\n• ในการจับฉลาก ทุกคนที่ลงทะเบียนก่อนหมดเขตมีโอกาสเท่ากันทุกประการ ลงทะเบียนก่อนไม่ได้เปรียบ ลงทีหลังไม่เสียเปรียบ และเวลาหมดเขตเปิดเผยต่อสาธารณะ\n• ในโหมดถ่วงน้ำหนัก ผู้ที่ไม่ได้รับเลือกก่อนหน้านี้จะได้โอกาสเพิ่ม สูงสุด 5 เท่า\n• ทุกคนตรวจสอบการจับฉลากได้ด้วยตัวเอง\n• ถ้าคิวมีพอสำหรับทุกคน องค์กรเลือก \"มาก่อนได้ก่อน\" ได้';

  @override
  String get aboutSignOut => 'ออกจากระบบ';

  @override
  String get orgTitle => 'องค์กร';

  @override
  String get orgNotFound => 'ไม่พบองค์กรที่ใช้รหัสนี้';

  @override
  String get orgYouAdmin => 'คุณเป็นผู้ดูแลองค์กรนี้';

  @override
  String get orgYouStaff => 'คุณทำงานที่องค์กรนี้';

  @override
  String get orgManage => 'จัดการองค์กรและบริการ';

  @override
  String get orgNoServices => 'ยังไม่มีบริการ';

  @override
  String get orgNoWindow => 'ขณะนี้ไม่มีรอบลงทะเบียน';

  @override
  String orgDrawn(String slots) {
    return 'จับฉลากแล้ว · $slots คิว';
  }

  @override
  String orgOpenUntil(String time, String slots, String count) {
    return 'เปิดรับถึง $time · $slots คิว · ลงทะเบียน $count คน';
  }

  @override
  String get orgClosed => 'ปิดรับลงทะเบียน · รอจับฉลาก';

  @override
  String get orgOpen => 'เปิดรับ';

  @override
  String get orgClosedChip => 'ปิดแล้ว';

  @override
  String get winTitle => 'นัดหมาย';

  @override
  String get winDrawn => 'จับฉลากแล้ว';

  @override
  String get winOpen => 'เปิดรับลงทะเบียน';

  @override
  String get winClosed => 'ปิดรับลงทะเบียน';

  @override
  String winClosesAt(String time) {
    return 'ปิดรับลงทะเบียน: $time';
  }

  @override
  String winClosedAt(String time) {
    return 'ปิดรับเมื่อ: $time';
  }

  @override
  String get winCommitLabel => 'ลายนิ้วมือของตัวเลขลับ เผยแพร่ก่อนลงทะเบียน';

  @override
  String get winCloseAndAssign => 'ปิดรับลงทะเบียนและจัดสรรคิว';

  @override
  String get winCloseAndDraw => 'ปิดรับลงทะเบียนและจับฉลาก';

  @override
  String get winDrawConfirmTitle => 'จับฉลากเลยไหม?';

  @override
  String get winDrawConfirmBody =>
      'การลงทะเบียนจะปิดทันที ไม่สามารถย้อนกลับได้';

  @override
  String get winDrawDone => 'จับฉลากเสร็จแล้ว';

  @override
  String get winCounterCheck => 'ตรวจที่เคาน์เตอร์';

  @override
  String winAlreadyRegistered(String idLabel) {
    return 'บัญชีนี้หรือ$idLabelนี้ลงทะเบียนแล้ว หนึ่งคนลงทะเบียนได้ครั้งเดียว';
  }

  @override
  String get winIdentifier => 'หมายเลขประจำตัว';

  @override
  String get winClosedNotRegistered =>
      'ปิดรับลงทะเบียนแล้ว คุณไม่ได้ลงทะเบียนในรอบนี้';

  @override
  String get winRegisterOnce => 'ลงทะเบียนครั้งเดียว';

  @override
  String get winNoRush => 'ไม่ต้องรีบ: คนแรกที่ลงทะเบียนเท่ากับคนสุดท้าย';

  @override
  String get winFullName => 'ชื่อ-นามสกุล';

  @override
  String get winEnterName => 'ใส่ชื่อของคุณ';

  @override
  String get winIdentHelper =>
      'จัดเก็บเป็นลายนิ้วมือที่เข้ารหัส ไม่ใช่ตัวเลข คุณจะถูกขอให้แสดงที่เคาน์เตอร์';

  @override
  String winEnterIdent(String idLabel) {
    return 'ใส่$idLabel';
  }

  @override
  String get winRegister => 'ลงทะเบียน';

  @override
  String get winYouCancelled => 'คุณยกเลิกการลงทะเบียนในรอบนี้แล้ว';

  @override
  String get winCancelConfirmTitle => 'ยกเลิกการลงทะเบียน?';

  @override
  String get winCancelLoseSlot =>
      'คิวของคุณจะส่งต่อให้คนถัดไปและเรียกคืนไม่ได้';

  @override
  String get winCancelNoDraw => 'คุณจะไม่ได้เข้าร่วมการจับฉลาก';

  @override
  String get winCancelled => 'ยกเลิกแล้ว';

  @override
  String get winCancelMine => 'ยกเลิกการลงทะเบียนของฉัน';

  @override
  String get winYouAreRegistered => 'คุณลงทะเบียนแล้ว';

  @override
  String winDrawAfter(String time) {
    return 'จะจับฉลากหลัง $time กลับมาดูผลอีกครั้งตอนนั้น';
  }

  @override
  String winYourChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'คุณมี $count สิทธิ์ เพราะไม่ได้รับเลือกในรอบก่อน',
    );
    return '$_temp0';
  }

  @override
  String get winWaitlist => 'คุณอยู่ในรายชื่อสำรอง';

  @override
  String winWaitlistRank(int rank) {
    return 'คุณอยู่ลำดับที่ $rank หากคนข้างหน้ายกเลิก คิวจะส่งมาให้คุณโดยอัตโนมัติ';
  }

  @override
  String get winYouGotSlot => 'คุณได้นัดหมายแล้ว';

  @override
  String get winShowCode => 'แสดงรหัสนี้ที่เคาน์เตอร์ โอนให้ผู้อื่นไม่ได้';

  @override
  String winShowCodeWithId(String idLabel) {
    return 'แสดงรหัสนี้พร้อม$idLabelของคุณที่เคาน์เตอร์ โอนให้ผู้อื่นไม่ได้';
  }

  @override
  String get winStatAttempts => 'คำขอที่ส่ง';

  @override
  String get winStatRegistered => 'ลงทะเบียนแล้ว';

  @override
  String get winStatRejected => 'ปฏิเสธรายการซ้ำ';

  @override
  String get winStatSlots => 'คิวที่มี';

  @override
  String get winBoardTitle => 'ผลแบบเปิดเผย';

  @override
  String get winBoardHint => 'กดชื่อค้างไว้เพื่อยกเลิกนัด (เช่น ไม่มาตามนัด)';

  @override
  String get winBoardEmpty => 'ไม่มีผู้ลงทะเบียน';

  @override
  String get winStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get winStatusWaitlist => 'รายชื่อสำรอง';

  @override
  String winChances(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count สิทธิ์',
    );
    return '$_temp0';
  }

  @override
  String get winYou => 'คุณ';

  @override
  String winCancelEntryTitle(String name) {
    return 'ยกเลิกนัดของ $name?';
  }

  @override
  String get winCancelEntryBody => 'คิวจะส่งต่อให้คนถัดไป';

  @override
  String get winVerifyBadCommit =>
      'ตัวเลขลับไม่ตรงกับลายนิ้วมือที่เผยแพร่ก่อนลงทะเบียน';

  @override
  String get winVerifyOk =>
      'ตัวเลขลับตรงกับลายนิ้วมือ และลำดับที่คำนวณบนโทรศัพท์ของคุณตรงกับที่เผยแพร่ทุกประการ';

  @override
  String get winVerifyBadOrder =>
      'ตัวเลขลับถูกต้อง แต่ลำดับที่เผยแพร่ไม่ตรงกับการคำนวณ!';

  @override
  String get winVerifyTitle => 'ไม่ต้องเชื่อใคร: ตรวจสอบด้วยตัวเอง';

  @override
  String get winVerifyBody =>
      'นี่คือตัวเลขลับที่เปิดเผยหลังจับฉลาก โทรศัพท์ของคุณคำนวณลำดับจากตัวเลขนี้โดยไม่ต้องถามเซิร์ฟเวอร์';

  @override
  String get winVerifyButton => 'คำนวณใหม่บนโทรศัพท์ของฉัน';

  @override
  String get counterTitle => 'ตรวจที่เคาน์เตอร์';

  @override
  String get counterCode => 'รหัสนัดหมาย';

  @override
  String counterShownIdent(String idLabel) {
    return '$idLabelที่แสดง';
  }

  @override
  String get counterCheck => 'ตรวจสอบ';

  @override
  String get counterValid => 'นัดหมายถูกต้อง';

  @override
  String get counterNoMatch =>
      'ไม่ตรงกัน: รหัสผิด ถูกยกเลิก หรือไม่ใช่ของบุคคลนี้';

  @override
  String get adminNewOrg => 'องค์กรใหม่';

  @override
  String get adminNewOrgIntro =>
      'แอปนี้ใช้ได้กับทุกองค์กรที่นัดหมาย ช่วยได้มากที่สุดเมื่อความต้องการเกินกว่าที่คุณรองรับได้: การจับฉลากยุติการแย่งคิว การจองด้วยบอท และการขายคิวต่อ';

  @override
  String get adminOrgDetails => 'รายละเอียดองค์กร';

  @override
  String get adminOrgName => 'ชื่อองค์กร';

  @override
  String get adminOrgNameHint => 'คลินิกหมอซามี';

  @override
  String get adminEnterName => 'ใส่ชื่อ';

  @override
  String get adminShareCode => 'รหัสแชร์';

  @override
  String get adminShareCodeHelper => 'ลูกค้าพิมพ์รหัสนี้';

  @override
  String get adminSlugInvalid =>
      'อักษรภาษาอังกฤษตัวเล็ก ตัวเลข และขีดกลาง (3–30)';

  @override
  String get adminShortDescOptional => 'คำอธิบายสั้น (ไม่บังคับ)';

  @override
  String get adminCreate => 'สร้าง';

  @override
  String get adminShareTitle => 'แชร์องค์กรของคุณกับลูกค้า';

  @override
  String get adminShareHint => 'ลูกค้าพิมพ์รหัสนี้ใน \"ค้นหาองค์กร\"';

  @override
  String get adminServices => 'บริการ';

  @override
  String get adminNoServices => 'ยังไม่มีบริการ';

  @override
  String get adminEdit => 'แก้ไข';

  @override
  String get adminOpenWindowTooltip => 'เปิดรอบลงทะเบียน';

  @override
  String get adminAddService => 'เพิ่มบริการ';

  @override
  String get adminTeam => 'ทีม';

  @override
  String get adminTeamHelp =>
      'เจ้าหน้าที่ตรวจนัดที่เคาน์เตอร์และยกเลิกผู้ที่ไม่มา ผู้ดูแลจัดการได้ทุกอย่าง ผู้ที่จะถูกเพิ่มต้องเข้าสู่ระบบแอปหนึ่งครั้งก่อน';

  @override
  String get adminEmail => 'อีเมล';

  @override
  String get adminRoleStaff => 'เจ้าหน้าที่';

  @override
  String get adminRoleAdmin => 'ผู้ดูแล';

  @override
  String get adminRoleCustomer => 'ลูกค้า';

  @override
  String get adminAdded => 'เพิ่มแล้ว';

  @override
  String get adminAdd => 'เพิ่ม';

  @override
  String get adminNewService => 'บริการใหม่';

  @override
  String get adminEditService => 'แก้ไขบริการ';

  @override
  String get adminServiceDetails => 'รายละเอียดบริการ';

  @override
  String get adminServiceName => 'ชื่อบริการ';

  @override
  String get adminServiceNameHint => 'ตรวจครั้งแรก';

  @override
  String get adminBranchOptional => 'สาขาหรือสถานที่ (ไม่บังคับ)';

  @override
  String get adminDescOptional => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get adminAllocationMode => 'วิธีจัดสรรคิว';

  @override
  String get adminPreventDuplicates => 'ป้องกันการลงทะเบียนซ้ำ';

  @override
  String get adminPreventDuplicatesHelp =>
      'เสมอ: หนึ่งบัญชีลงทะเบียนได้ครั้งเดียว คุณยังกำหนดให้ใส่หมายเลขที่ตรวจที่เคาน์เตอร์ได้ เพื่อไม่ให้คนเดียวลงทะเบียนด้วยหลายบัญชี';

  @override
  String get adminRequireId => 'ขอหมายเลขประจำตัวจากลูกค้า';

  @override
  String get adminFieldName => 'ชื่อช่องข้อมูล';

  @override
  String get adminFieldNameHint => 'เลขบัตรประชาชน เลขแฟ้ม รหัสนักศึกษา…';

  @override
  String get adminEnterFieldName => 'ใส่ชื่อช่องข้อมูล';

  @override
  String get adminSave => 'บันทึก';

  @override
  String get adminSaved => 'บันทึกแล้ว';

  @override
  String adminWindowTitle(String name) {
    return 'รอบ: $name';
  }

  @override
  String get adminWhenCloses => 'ปิดรับลงทะเบียนเมื่อไหร่?';

  @override
  String get adminFifoCloseHint => 'คุณยังจัดสรรคิวก่อนกำหนดได้จากหน้ารอบ';

  @override
  String get adminLotteryCloseHint =>
      'จากนั้นกด \"จับฉลาก\" ในหน้ารอบ คุณยังจับฉลากก่อนกำหนดได้';

  @override
  String get adminSlotsToHandOut => 'คิวที่จะจัดสรร';

  @override
  String adminFromDay(String date) {
    return 'ตั้งแต่ $date';
  }

  @override
  String get adminDaysCount => 'จำนวนวัน';

  @override
  String adminFromTime(String time) {
    return 'ตั้งแต่ $time';
  }

  @override
  String adminToTime(String time) {
    return 'ถึง $time';
  }

  @override
  String get adminSlotLength => 'ระยะเวลาต่อคิว';

  @override
  String adminMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
      one: '1 นาที',
    );
    return '$_temp0';
  }

  @override
  String adminTotalSlots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รวม: $count คิว',
      one: 'รวม: 1 คิว',
      zero: 'ไม่มีคิว',
    );
    return '$_temp0';
  }

  @override
  String get adminFirstSlotAfterClose => 'คิวแรกต้องอยู่หลังปิดรับลงทะเบียน';

  @override
  String adminMaxSlots(int max) {
    return 'สูงสุด $max คิวต่อรอบ';
  }

  @override
  String adminMoreSlots(int count) {
    return '+อีก $count';
  }

  @override
  String get adminRegistrationOpened => 'เปิดรับลงทะเบียนแล้ว';

  @override
  String get adminOpenAndPublish =>
      'เปิดรับลงทะเบียนและเผยแพร่ลายนิ้วมือของตัวเลขลับ';

  @override
  String get plansNameFree => 'ฟรี';

  @override
  String get plansNameFair => 'ยุติธรรม';

  @override
  String get plansNameSeniority => 'ผู้รอนาน';

  @override
  String get plansTitle => 'แพ็กเกจและราคา';

  @override
  String get plansHero => 'องค์กรเป็นผู้จ่ายค่าแพ็กเกจ ลูกค้าลงทะเบียนฟรีเสมอ';

  @override
  String plansCurrentIs(String plan) {
    return 'แพ็กเกจปัจจุบัน: $plan';
  }

  @override
  String get plansCurrent => 'แพ็กเกจปัจจุบัน';

  @override
  String get plansUpgrade => 'อัปเกรด';

  @override
  String get plansChoose => 'เลือก';

  @override
  String plansUpgraded(String plan) {
    return 'ตอนนี้องค์กรของคุณใช้แพ็กเกจ $plan แล้ว';
  }

  @override
  String get plansFreePrice => 'ฟรี';

  @override
  String plansPerMonth(String price) {
    return '$price / เดือน';
  }

  @override
  String get plansSuitsFree =>
      'สำหรับสถานที่ที่ความต้องการแทบไม่เกินจำนวนคิว: มาก่อนได้ก่อน';

  @override
  String get plansSuitsFair =>
      'สำหรับสถานที่คนแน่นที่ผู้คนแย่งคิว: การจับฉลากที่ยุติธรรมและตรวจสอบได้ช่วยยุติการแย่งและบอต';

  @override
  String get plansSuitsSeniority =>
      'สำหรับคิวที่มีน้อยและบางคนพลาดซ้ำ ๆ: ผู้ที่รอนานที่สุดได้รับคิวรับประกัน';

  @override
  String get plansFeatFifo => 'มาก่อนได้ก่อน';

  @override
  String get plansFeatOneEntry => 'ลงทะเบียนได้หนึ่งครั้งต่อ ID';

  @override
  String get plansFeatSlotOwner => 'คิวผูกกับเจ้าของ ตรวจที่เคาน์เตอร์';

  @override
  String get plansFeatReassign => 'คิวที่ถูกยกเลิกจะจัดสรรใหม่โดยอัตโนมัติ';

  @override
  String get plansFeatLottery => 'จับฉลาก: ไม่ต้องแย่งในวินาทีที่เปิด';

  @override
  String get plansFeatWeighted =>
      'จับฉลากแบบถ่วงน้ำหนัก (กลุ่มที่มีสิทธิ์ก่อนได้โอกาสมากขึ้น)';

  @override
  String get plansFeatVerifiable => 'การจับฉลากที่ใครก็ตรวจสอบได้';

  @override
  String get plansFeatNoSprint => 'ไม่ต้องรีบในวินาทีที่เปิดลงทะเบียน';

  @override
  String get plansFeatBots => 'บอตได้ลงทะเบียนเพียงครั้งเดียวเหมือนทุกคน';

  @override
  String get plansFeatSeniority =>
      'จับฉลากพร้อมสิทธิ์ผู้รอนาน: หลังพลาด N ครั้งติดต่อกัน ได้รับคิวรับประกัน';

  @override
  String get plansFeatNoShow => 'ผู้ไม่มาตามนัดถูกระงับ 14 วัน';

  @override
  String get plansCompareTitle => 'เปรียบเทียบอย่างยุติธรรม';

  @override
  String get plansRowPrice => 'ลูกค้าลงทะเบียนฟรี';

  @override
  String get plansRowOneEntry => 'ลงทะเบียนได้คนละหนึ่งครั้ง';

  @override
  String get plansRowNoRace => 'ไม่ต้องแย่งในวินาทีแรก';

  @override
  String get plansRowBots => 'บอตไม่ได้เปรียบ';

  @override
  String get plansRowVerifiable => 'ตรวจสอบผลได้';

  @override
  String get plansRowPriority => 'ตอบแทนผู้ที่รอ';

  @override
  String get plansRowLosers => 'คิวรับประกันหลังพลาดซ้ำ ๆ';

  @override
  String get plansRowNoShow => 'บทลงโทษผู้ไม่มาตามนัด';

  @override
  String get plansCompareLegend =>
      '✓ มี · ◐ บางส่วน (จับฉลากแบบถ่วงน้ำหนักเพิ่มโอกาส ไม่ใช่การรับประกัน) · ✗ ไม่มี';

  @override
  String get plansNote =>
      'ลูกค้าลงทะเบียนฟรีเสมอ การสมัครสมาชิกต่ออายุรายเดือนผ่าน Google Play และยกเลิกได้ทุกเมื่อ';

  @override
  String get plansTestMode => 'โหมดทดสอบ: ไม่มีการชำระเงินจริง';

  @override
  String get adminPlanTitle => 'แพ็กเกจ';

  @override
  String get adminPlanHelp =>
      'แพ็กเกจของคุณกำหนดว่าบริการของคุณใช้รูปแบบการจัดสรรใดได้บ้าง';

  @override
  String get adminPlansButton => 'แพ็กเกจและราคา';

  @override
  String adminNeedsPlan(String plan) {
    return 'ต้องใช้ $plan';
  }

  @override
  String get adminSeniorTitle => 'สิทธิ์ผู้รอนาน';

  @override
  String get adminSeniorAfter => 'จำนวนครั้งที่พลาดก่อนได้คิวรับประกัน';

  @override
  String get adminSeniorAfterHelp =>
      'ผู้ที่พลาดติดต่อกันครบจำนวนนี้จะได้คิวก่อน (2–10)';

  @override
  String get adminSeniorShare => '% สูงสุดของคิวที่รับประกัน';

  @override
  String get adminSeniorShareHelp => 'ที่เหลือจับฉลากตามปกติ (10–100)';

  @override
  String get adminSeniorDays => 'จำนวนวันก่อนที่การพลาดจะหมดอายุ';

  @override
  String get adminSeniorDaysHelp => 'การพลาดที่เก่ากว่านี้จะไม่นับ (7–365)';

  @override
  String get adminSeniorNoShow =>
      'ผู้ที่ไม่มาตามคิวจะถูกระงับ 14 วัน เจ้าหน้าที่บันทึกการไม่มาที่เคาน์เตอร์';

  @override
  String get adminSeniorNeedsId =>
      'จำเป็นสำหรับสิทธิ์ผู้รอนาน เพื่อให้การพลาดติดตามตัวบุคคล';

  @override
  String adminNumberRange(int min, int max) {
    return 'กรอกจำนวนเต็มตั้งแต่ $min ถึง $max';
  }

  @override
  String get aboutPlansTitle => 'แพ็กเกจ';

  @override
  String get aboutPlansBody => 'องค์กรเลือกแพ็กเกจ ลูกค้าลงทะเบียนฟรีเสมอ';

  @override
  String get aboutPlanFree => 'มาก่อนได้ก่อน';

  @override
  String get aboutPlanFair =>
      'ต่อเดือน: จับฉลาก จับฉลากแบบถ่วงน้ำหนัก การจับฉลากที่ตรวจสอบได้ ไม่ต้องแย่ง บอตได้ลงทะเบียนครั้งเดียว';

  @override
  String get aboutPlanSeniority =>
      'ต่อเดือน: ทุกอย่างในแพ็กเกจยุติธรรม พร้อมคิวรับประกันหลังพลาดซ้ำ ๆ และการระงับผู้ไม่มาตามนัด';

  @override
  String winSeniorityExplain(int after, int share) {
    return 'สิทธิ์ผู้รอนาน: ผู้ที่พลาด $after ครั้งติดต่อกันจะได้คิวรับประกันในครั้งนี้ สูงสุด $share% ของคิวมอบให้ผู้ที่รอนานที่สุด ที่เหลือใช้การจับฉลาก';
  }

  @override
  String winSeniorityWaited(int n, int after) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'คุณรอมาแล้ว $n รอบ',
      one: 'คุณรอมาแล้ว 1 รอบ',
      zero: 'คุณยังไม่เคยพลาดการจับฉลาก',
    );
    return '$_temp0 หลังพลาด $after ครั้งติดต่อกัน คิวของคุณจะได้รับการรับประกัน';
  }

  @override
  String winSeniorityProgress(int n, int after) {
    return '$n จาก $after';
  }

  @override
  String winSeniorityQualify(int share) {
    return 'คุณมีสิทธิ์ได้คิวรับประกันในรอบนี้ (สูงสุด $share% ของคิวมอบให้ผู้ที่รอนานที่สุด)';
  }

  @override
  String winSeniorityTag(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ผู้รอนาน · รอ $n รอบ',
      one: 'ผู้รอนาน · รอ 1 รอบ',
    );
    return '$_temp0';
  }

  @override
  String get winVerifySeniority =>
      'แถวที่มีป้ายผู้รอนานจะเรียงก่อน (พลาดมากที่สุดก่อน) จากนั้นคนอื่นตามคะแนนจับฉลาก การตรวจสอบจะคำนวณส่วนนี้ใหม่ด้วย';

  @override
  String get counterMarkNoShow => 'บันทึกว่าไม่มา';

  @override
  String get counterNoShowTitle => 'บันทึกว่าไม่มาหรือไม่';

  @override
  String get counterNoShowBody =>
      'ใช้เฉพาะเมื่อบุคคลนั้นไม่มาเท่านั้น ในโหมดสิทธิ์ผู้รอนาน เขาจะถูกระงับจากบริการนี้ 14 วัน';

  @override
  String get counterNoShowDone => 'บันทึกว่าไม่มาแล้ว';

  @override
  String get counterNoShowFailed => 'ไม่มีนัดที่ตรงกันให้บันทึก';
}
