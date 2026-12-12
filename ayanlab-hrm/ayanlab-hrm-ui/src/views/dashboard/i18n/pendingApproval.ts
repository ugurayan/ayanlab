import type { AppLanguage } from "../../../i18n/localeCatalog";

export type PendingApprovalCopy = {
  title: string;
  body: string;
  verifyEmail: string;
  verifySms: string;
  settings: string;
  modalTitle: string;
  modalBody: string;
  verifyEmailArrow: string;
  verifySmsArrow: string;
  continue: string;
  loading: string;
};

/** Pending-profile gate; every Settings dropdown locale must be present. */
export const PENDING_APPROVAL_TEXTS: Record<AppLanguage, PendingApprovalCopy> = {
  en: {
    title: "Your profile is not approved yet",
    body: "An administrator must approve your profile before staffing menus and the full dashboard are available. You can verify your email and mobile number while you wait.",
    verifyEmail: "Verify email",
    verifySms: "Verify SMS",
    settings: "Settings",
    modalTitle: "Complete verification",
    modalBody: "Confirm your email and phone so we can reach you. Profile approval is still required for full access.",
    verifyEmailArrow: "Verify email →",
    verifySmsArrow: "Verify SMS →",
    continue: "Continue",
    loading: "Loading dashboard..."
  },
  zh: {
    title: "您的个人资料尚未获批",
    body: "管理员必须先批准您的个人资料，人员配置菜单和完整仪表板才会可用。等待期间您可以验证电子邮箱和手机号码。",
    verifyEmail: "验证邮箱",
    verifySms: "验证短信",
    settings: "设置",
    modalTitle: "完成验证",
    modalBody: "请确认您的电子邮箱和电话，以便我们联系您。完整访问仍需个人资料获批。",
    verifyEmailArrow: "验证邮箱 →",
    verifySmsArrow: "验证短信 →",
    continue: "继续",
    loading: "正在加载仪表板..."
  },
  hi: {
    title: "आपकी प्रोफ़ाइल अभी स्वीकृत नहीं है",
    body: "स्टाफिंग मेनू और पूरा डैशबोर्ड उपलब्ध होने से पहले एक व्यवस्थापक को आपकी प्रोफ़ाइल स्वीकृत करनी होगी। प्रतीक्षा के दौरान आप ईमेल और मोबाइल नंबर सत्यापित कर सकते हैं।",
    verifyEmail: "ईमेल सत्यापित करें",
    verifySms: "SMS सत्यापित करें",
    settings: "सेटिंग्स",
    modalTitle: "सत्यापन पूरा करें",
    modalBody: "हम आप तक पहुँच सकें, इसके लिए ईमेल और फ़ोन की पुष्टि करें। पूर्ण पहुँच के लिए प्रोफ़ाइल स्वीकृति अभी भी आवश्यक है।",
    verifyEmailArrow: "ईमेल सत्यापित करें →",
    verifySmsArrow: "SMS सत्यापित करें →",
    continue: "जारी रखें",
    loading: "डैशबोर्ड लोड हो रहा है..."
  },
  es: {
    title: "Tu perfil aún no está aprobado",
    body: "Un administrador debe aprobar tu perfil antes de que los menús de personal y el panel completo estén disponibles. Mientras esperas, puedes verificar tu correo y número móvil.",
    verifyEmail: "Verificar correo",
    verifySms: "Verificar SMS",
    settings: "Configuración",
    modalTitle: "Completar verificación",
    modalBody: "Confirma tu correo y teléfono para que podamos contactarte. La aprobación del perfil sigue siendo necesaria para el acceso completo.",
    verifyEmailArrow: "Verificar correo →",
    verifySmsArrow: "Verificar SMS →",
    continue: "Continuar",
    loading: "Cargando panel..."
  },
  ar: {
    title: "ملفك الشخصي لم يُعتمد بعد",
    body: "يجب أن يعتمد مسؤول ملفك الشخصي قبل أن تتوفر قوائم التوظيف ولوحة التحكم الكاملة. يمكنك التحقق من بريدك ورقم جوالك أثناء الانتظار.",
    verifyEmail: "تحقق من البريد",
    verifySms: "تحقق عبر SMS",
    settings: "الإعدادات",
    modalTitle: "إكمال التحقق",
    modalBody: "أكد بريدك وهاتفك حتى نتمكن من التواصل معك. ما زال اعتماد الملف مطلوبًا للوصول الكامل.",
    verifyEmailArrow: "تحقق من البريد →",
    verifySmsArrow: "تحقق عبر SMS →",
    continue: "متابعة",
    loading: "جارٍ تحميل لوحة التحكم..."
  },
  fr: {
    title: "Votre profil n’est pas encore approuvé",
    body: "Un administrateur doit approuver votre profil avant que les menus de staffing et le tableau de bord complet soient disponibles. Vous pouvez vérifier votre e-mail et votre mobile en attendant.",
    verifyEmail: "Vérifier l’e-mail",
    verifySms: "Vérifier par SMS",
    settings: "Paramètres",
    modalTitle: "Terminer la vérification",
    modalBody: "Confirmez votre e-mail et votre téléphone pour que nous puissions vous joindre. L’approbation du profil reste nécessaire pour un accès complet.",
    verifyEmailArrow: "Vérifier l’e-mail →",
    verifySmsArrow: "Vérifier par SMS →",
    continue: "Continuer",
    loading: "Chargement du tableau de bord..."
  },
  bn: {
    title: "আপনার প্রোফাইল এখনও অনুমোদিত নয়",
    body: "স্টাফিং মেনু এবং সম্পূর্ণ ড্যাশবোর্ড পাওয়ার আগে একজন প্রশাসককে আপনার প্রোফাইল অনুমোদন করতে হবে। অপেক্ষার সময় আপনি ইমেইল ও মোবাইল নম্বর যাচাই করতে পারেন।",
    verifyEmail: "ইমেইল যাচাই করুন",
    verifySms: "SMS যাচাই করুন",
    settings: "সেটিংস",
    modalTitle: "যাচাইকরণ সম্পূর্ণ করুন",
    modalBody: "আমরা আপনার সাথে যোগাযোগ করতে পারি বলে ইমেইল ও ফোন নিশ্চিত করুন। পূর্ণ অ্যাক্সেসের জন্য প্রোফাইল অনুমোদন এখনও প্রয়োজন।",
    verifyEmailArrow: "ইমেইল যাচাই করুন →",
    verifySmsArrow: "SMS যাচাই করুন →",
    continue: "চালিয়ে যান",
    loading: "ড্যাশবোর্ড লোড হচ্ছে..."
  },
  pt: {
    title: "Seu perfil ainda não foi aprovado",
    body: "Um administrador precisa aprovar seu perfil antes que os menus de staffing e o painel completo fiquem disponíveis. Enquanto espera, você pode verificar o e-mail e o celular.",
    verifyEmail: "Verificar e-mail",
    verifySms: "Verificar SMS",
    settings: "Configurações",
    modalTitle: "Concluir verificação",
    modalBody: "Confirme seu e-mail e telefone para podermos entrar em contato. A aprovação do perfil ainda é necessária para o acesso completo.",
    verifyEmailArrow: "Verificar e-mail →",
    verifySmsArrow: "Verificar SMS →",
    continue: "Continuar",
    loading: "Carregando painel..."
  },
  id: {
    title: "Profil Anda belum disetujui",
    body: "Administrator harus menyetujui profil Anda sebelum menu staffing dan dasbor lengkap tersedia. Saat menunggu, Anda dapat memverifikasi email dan nomor ponsel.",
    verifyEmail: "Verifikasi email",
    verifySms: "Verifikasi SMS",
    settings: "Pengaturan",
    modalTitle: "Selesaikan verifikasi",
    modalBody: "Konfirmasikan email dan telepon agar kami dapat menghubungi Anda. Persetujuan profil tetap diperlukan untuk akses penuh.",
    verifyEmailArrow: "Verifikasi email →",
    verifySmsArrow: "Verifikasi SMS →",
    continue: "Lanjutkan",
    loading: "Memuat dasbor..."
  },
  ur: {
    title: "آپ کا پروفائل ابھی منظور نہیں ہوا",
    body: "اسٹافنگ مینو اور مکمل ڈیش بورڈ دستیاب ہونے سے پہلے ایک منتظم کو آپ کا پروفائل منظور کرنا ہوگا۔ انتظار کے دوران آپ ای میل اور موبائل نمبر تصدیق کر سکتے ہیں۔",
    verifyEmail: "ای میل تصدیق کریں",
    verifySms: "SMS تصدیق کریں",
    settings: "ترتیبات",
    modalTitle: "تصدیق مکمل کریں",
    modalBody: "ہم آپ تک پہنچ سکیں اس لیے ای میل اور فون کی تصدیق کریں۔ مکمل رسائی کے لیے پروفائل کی منظوری اب بھی ضروری ہے۔",
    verifyEmailArrow: "ای میل تصدیق کریں →",
    verifySmsArrow: "SMS تصدیق کریں →",
    continue: "جاری رکھیں",
    loading: "ڈیش بورڈ لوڈ ہو رہا ہے..."
  },
  ru: {
    title: "Ваш профиль ещё не одобрен",
    body: "Администратор должен одобрить ваш профиль, прежде чем станут доступны меню кадрового обеспечения и полная панель. Пока вы ждёте, можно подтвердить email и мобильный номер.",
    verifyEmail: "Подтвердить email",
    verifySms: "Подтвердить SMS",
    settings: "Настройки",
    modalTitle: "Завершить проверку",
    modalBody: "Подтвердите email и телефон, чтобы мы могли связаться с вами. Для полного доступа по-прежнему требуется одобрение профиля.",
    verifyEmailArrow: "Подтвердить email →",
    verifySmsArrow: "Подтвердить SMS →",
    continue: "Продолжить",
    loading: "Загрузка панели..."
  },
  de: {
    title: "Ihr Profil ist noch nicht freigegeben",
    body: "Ein Administrator muss Ihr Profil freigeben, bevor Personalmenüs und das vollständige Dashboard verfügbar sind. Sie können E-Mail und Handynummer bereits verifizieren.",
    verifyEmail: "E-Mail verifizieren",
    verifySms: "SMS verifizieren",
    settings: "Einstellungen",
    modalTitle: "Verifizierung abschließen",
    modalBody: "Bestätigen Sie E-Mail und Telefon, damit wir Sie erreichen können. Für den vollen Zugriff ist weiterhin eine Profilfreigabe nötig.",
    verifyEmailArrow: "E-Mail verifizieren →",
    verifySmsArrow: "SMS verifizieren →",
    continue: "Weiter",
    loading: "Dashboard wird geladen..."
  },
  ja: {
    title: "プロフィールはまだ承認されていません",
    body: "スタッフィングメニューと完全なダッシュボードを利用するには、管理者がプロフィールを承認する必要があります。待機中にメールと携帯番号を確認できます。",
    verifyEmail: "メールを確認",
    verifySms: "SMSを確認",
    settings: "設定",
    modalTitle: "確認を完了",
    modalBody: "連絡できるようメールと電話を確認してください。フルアクセスには引き続きプロフィール承認が必要です。",
    verifyEmailArrow: "メールを確認 →",
    verifySmsArrow: "SMSを確認 →",
    continue: "続行",
    loading: "ダッシュボードを読み込み中..."
  },
  pcm: {
    title: "Dem never approve your profile",
    body: "Admin must approve your profile before staffing menu and full dashboard go dey available. You fit verify your email and mobile number while you dey wait.",
    verifyEmail: "Verify email",
    verifySms: "Verify SMS",
    settings: "Settings",
    modalTitle: "Finish verification",
    modalBody: "Confirm your email and phone so we fit reach you. Profile approval still dey need for full access.",
    verifyEmailArrow: "Verify email →",
    verifySmsArrow: "Verify SMS →",
    continue: "Continue",
    loading: "Dashboard dey load..."
  },
  mr: {
    title: "तुमची प्रोफाइल अद्याप मंजूर झालेली नाही",
    body: "स्टाफिंग मेनू आणि पूर्ण डॅशबोर्ड उपलब्ध होण्यापूर्वी प्रशासकाने तुमची प्रोफाइल मंजूर करणे आवश्यक आहे. वाट पाहताना तुम्ही ईमेल आणि मोबाइल क्रमांक पडताळू शकता.",
    verifyEmail: "ईमेल पडताळा",
    verifySms: "SMS पडताळा",
    settings: "सेटिंग्ज",
    modalTitle: "पडताळणी पूर्ण करा",
    modalBody: "आम्ही तुमच्याशी संपर्क साधू शकतो म्हणून ईमेल आणि फोनची पुष्टी करा. पूर्ण प्रवेशासाठी प्रोफाइल मंजुरी अजूनही आवश्यक आहे.",
    verifyEmailArrow: "ईमेल पडताळा →",
    verifySmsArrow: "SMS पडताळा →",
    continue: "सुरू ठेवा",
    loading: "डॅशबोर्ड लोड होत आहे..."
  },
  vi: {
    title: "Hồ sơ của bạn chưa được duyệt",
    body: "Quản trị viên phải duyệt hồ sơ trước khi menu nhân sự và bảng điều khiển đầy đủ khả dụng. Trong lúc chờ, bạn có thể xác minh email và số điện thoại.",
    verifyEmail: "Xác minh email",
    verifySms: "Xác minh SMS",
    settings: "Cài đặt",
    modalTitle: "Hoàn tất xác minh",
    modalBody: "Xác nhận email và điện thoại để chúng tôi liên hệ được với bạn. Duyệt hồ sơ vẫn cần thiết cho quyền truy cập đầy đủ.",
    verifyEmailArrow: "Xác minh email →",
    verifySmsArrow: "Xác minh SMS →",
    continue: "Tiếp tục",
    loading: "Đang tải bảng điều khiển..."
  },
  te: {
    title: "మీ ప్రొఫైల్ ఇంకా ఆమోదించబడలేదు",
    body: "స్టాఫింగ్ మెనూలు మరియు పూర్తి డాష్‌బోర్డ్ అందుబాటులోకి రావడానికి ముందు నిర్వాహకుడు మీ ప్రొఫైల్‌ను ఆమోదించాలి. వేచి ఉన్నప్పుడు మీరు ఇమెయిల్ మరియు మొబైల్ నంబర్‌ను ధృవీకరించవచ్చు.",
    verifyEmail: "ఇమెయిల్ ధృవీకరించండి",
    verifySms: "SMS ధృవీకరించండి",
    settings: "సెట్టింగ్‌లు",
    modalTitle: "ధృవీకరణ పూర్తి చేయండి",
    modalBody: "మేము మిమ్మల్ని సంప్రదించగలిగేలా ఇమెయిల్ మరియు ఫోన్‌ను నిర్ధారించండి. పూర్తి యాక్సెస్‌కు ప్రొఫైల్ ఆమోదం ఇంకా అవసరం.",
    verifyEmailArrow: "ఇమెయిల్ ధృవీకరించండి →",
    verifySmsArrow: "SMS ధృవీకరించండి →",
    continue: "కొనసాగించు",
    loading: "డాష్‌బోర్డ్ లోడ్ అవుతోంది..."
  },
  sw: {
    title: "Wasifu wako bado haujaidhinishwa",
    body: "Msimamizi lazima aidhinishe wasifu wako kabla ya menyu za uajiri na dashibodi kamili kupatikana. Unaposubiri unaweza kuthibitisha barua pepe na nambari ya simu.",
    verifyEmail: "Thibitisha barua pepe",
    verifySms: "Thibitisha SMS",
    settings: "Mipangilio",
    modalTitle: "Kamilisha uthibitishaji",
    modalBody: "Thibitisha barua pepe na simu ili tuweze kukufikia. Idhini ya wasifu bado inahitajika kwa ufikiaji kamili.",
    verifyEmailArrow: "Thibitisha barua pepe →",
    verifySmsArrow: "Thibitisha SMS →",
    continue: "Endelea",
    loading: "Dashibodi inapakia..."
  },
  ha: {
    title: "Har yanzu ba a amince da bayanan ka ba",
    body: "Mai gudanarwa dole ya amince da bayanan ka kafin menyoyin ma'aikata da cikakken dashboard su kasance. Yayin da kake jira za ka iya tabbatar da imel da lambar waya.",
    verifyEmail: "Tabbatar da imel",
    verifySms: "Tabbatar da SMS",
    settings: "Saituna",
    modalTitle: "Kammala tabbatarwa",
    modalBody: "Tabbatar da imel da waya domin mu iya tuntuɓar ka. Har yanzu ana buƙatar amincewa da bayani don cikakken damar shiga.",
    verifyEmailArrow: "Tabbatar da imel →",
    verifySmsArrow: "Tabbatar da SMS →",
    continue: "Ci gaba",
    loading: "Ana lodin dashboard..."
  },
  it: {
    title: "Il tuo profilo non è ancora approvato",
    body: "Un amministratore deve approvare il tuo profilo prima che i menu di staffing e la dashboard completa siano disponibili. Mentre aspetti puoi verificare email e numero di cellulare.",
    verifyEmail: "Verifica email",
    verifySms: "Verifica SMS",
    settings: "Impostazioni",
    modalTitle: "Completa la verifica",
    modalBody: "Conferma email e telefono così possiamo contattarti. L’approvazione del profilo è ancora necessaria per l’accesso completo.",
    verifyEmailArrow: "Verifica email →",
    verifySmsArrow: "Verifica SMS →",
    continue: "Continua",
    loading: "Caricamento dashboard..."
  },
  pl: {
    title: "Twój profil nie został jeszcze zatwierdzony",
    body: "Administrator musi zatwierdzić Twój profil, zanim menu kadrowe i pełny panel będą dostępne. W oczekiwaniu możesz zweryfikować e-mail i numer telefonu.",
    verifyEmail: "Zweryfikuj e-mail",
    verifySms: "Zweryfikuj SMS",
    settings: "Ustawienia",
    modalTitle: "Dokończ weryfikację",
    modalBody: "Potwierdź e-mail i telefon, abyśmy mogli się z Tobą skontaktować. Do pełnego dostępu nadal potrzebne jest zatwierdzenie profilu.",
    verifyEmailArrow: "Zweryfikuj e-mail →",
    verifySmsArrow: "Zweryfikuj SMS →",
    continue: "Kontynuuj",
    loading: "Ładowanie panelu..."
  },
  uk: {
    title: "Ваш профіль ще не затверджено",
    body: "Адміністратор має затвердити ваш профіль, перш ніж стануть доступні меню комплектування та повна панель. Поки чекаєте, можете підтвердити email і мобільний номер.",
    verifyEmail: "Підтвердити email",
    verifySms: "Підтвердити SMS",
    settings: "Налаштування",
    modalTitle: "Завершити перевірку",
    modalBody: "Підтвердьте email і телефон, щоб ми могли зв’язатися з вами. Для повного доступу все ще потрібне затвердження профілю.",
    verifyEmailArrow: "Підтвердити email →",
    verifySmsArrow: "Підтвердити SMS →",
    continue: "Продовжити",
    loading: "Завантаження панелі..."
  },
  ro: {
    title: "Profilul tău nu este încă aprobat",
    body: "Un administrator trebuie să îți aprobe profilul înainte ca meniurile de staffing și tabloul de bord complet să fie disponibile. În timp ce aștepți, poți verifica e-mailul și numărul de mobil.",
    verifyEmail: "Verifică e-mailul",
    verifySms: "Verifică SMS",
    settings: "Setări",
    modalTitle: "Finalizează verificarea",
    modalBody: "Confirmă e-mailul și telefonul ca să te putem contacta. Aprobarea profilului este încă necesară pentru acces complet.",
    verifyEmailArrow: "Verifică e-mailul →",
    verifySmsArrow: "Verifică SMS →",
    continue: "Continuă",
    loading: "Se încarcă tabloul de bord..."
  },
  nl: {
    title: "Je profiel is nog niet goedgekeurd",
    body: "Een beheerder moet je profiel goedkeuren voordat de staffingmenu’s en het volledige dashboard beschikbaar zijn. Terwijl je wacht kun je je e-mail en mobiele nummer verifiëren.",
    verifyEmail: "E-mail verifiëren",
    verifySms: "SMS verifiëren",
    settings: "Instellingen",
    modalTitle: "Verificatie voltooien",
    modalBody: "Bevestig je e-mail en telefoon zodat we je kunnen bereiken. Voor volledige toegang is nog steeds profielgoedkeuring nodig.",
    verifyEmailArrow: "E-mail verifiëren →",
    verifySmsArrow: "SMS verifiëren →",
    continue: "Doorgaan",
    loading: "Dashboard laden..."
  },
  tr: {
    title: "Profiliniz henüz onaylanmadı",
    body: "Personel menüleri ve tam panele erişmeden önce bir yöneticinin profilinizi onaylaması gerekir. Beklerken e-posta ve cep telefonunuzu doğrulayabilirsiniz.",
    verifyEmail: "E-postayı doğrula",
    verifySms: "SMS doğrula",
    settings: "Ayarlar",
    modalTitle: "Doğrulamayı tamamla",
    modalBody: "Size ulaşabilmemiz için e-posta ve telefonunuzu onaylayın. Tam erişim için profil onayı hâlâ gereklidir.",
    verifyEmailArrow: "E-postayı doğrula →",
    verifySmsArrow: "SMS doğrula →",
    continue: "Devam",
    loading: "Panel yükleniyor..."
  }
};
