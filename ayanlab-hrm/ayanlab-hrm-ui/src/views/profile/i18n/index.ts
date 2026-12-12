import type { AppLanguage } from "../../../i18n/localeCatalog";

export type ProfileShellCopy = {
  account: { title: string; signedIn: string };
  password: {
    title: string; current: string; next: string; confirm: string; update: string;
    updated: string; noUserId: string; tooShort: string; mismatch: string; failed: string;
  };
  delete: { title: string; hint: string; placeholder: string; action: string; unavailable: string };
  worker: { title: string; description: string; navTitle: string; navBody: string };
  user: { title: string; description: string; navTitle: string; navBody: string };
  employer: { title: string; description: string; navTitle: string; navBody: string };
  admin: {
    title: string; description: string; navTitle: string; verification: string;
    jobRoles: string; industries: string; skills: string; certificates: string; documentTypes: string;
  };
};

/** Shell account/security profile copy for every Settings dropdown locale. */
export const TEXTS: Record<AppLanguage, ProfileShellCopy> = {
  en: {
    account: {
      title: "Account",
      signedIn: "Signed in"
    },
    password: {
      title: "Change password",
      current: "Current password",
      next: "New password",
      confirm: "Confirm new password",
      update: "Update password",
      updated: "Password updated.",
      noUserId: "This session has no user id.",
      tooShort: "New password must be at least 8 characters.",
      mismatch: "New password and confirmation do not match.",
      failed: "Password was not changed."
    },
    delete: {
      title: "Delete account",
      hint: "Type DELETE to confirm. Account deletion is not available on the platform yet, so this does not send a request.",
      placeholder: "DELETE",
      action: "Delete account",
      unavailable: "Account deletion is not available."
    },
    worker: {
      title: "Worker profile",
      description: "Shifts, jobs, applications, and messages — menu filtered by permissions.",
      navTitle: "Primary navigation",
      navBody: "Mobile tabs for this shell: Shifts · Jobs · My work · Messages · Profile. Items without the matching permission are hidden."
    },
    user: {
      title: "User profile",
      description: "Narrow account shell: notifications, support, settings, and profile only.",
      navTitle: "Limited access",
      navBody: "Switch to Worker, Organization, or System Admin when your roles grant those shells."
    },
    employer: {
      title: "Organization profile",
      description: "Schedule, jobs, hours, and hiring — menu filtered by employer permissions.",
      navTitle: "Primary navigation",
      navBody: "Mobile tabs: Schedule · Jobs · Hours · Profile. Org viewer profiles without hours permission lose the Hours tab."
    },
    admin: {
      title: "System admin profile",
      description: "Account for the system admin profile. Catalogs stay in the admin menu.",
      navTitle: "Catalogs",
      verification: "Verification",
      jobRoles: "Job roles",
      industries: "Industries",
      skills: "Skills",
      certificates: "Certificates",
      documentTypes: "Document types"
    }
  },
  zh: {
    account: {
      title: "账户",
      signedIn: "已登录"
    },
    password: {
      title: "修改密码",
      current: "当前密码",
      next: "新密码",
      confirm: "确认新密码",
      update: "更新密码",
      updated: "密码已更新。",
      noUserId: "此会话没有用户 ID。",
      tooShort: "新密码至少需要 8 个字符。",
      mismatch: "新密码与确认不一致。",
      failed: "密码未更改。"
    },
    delete: {
      title: "删除账户",
      hint: "输入 DELETE 以确认。平台尚不支持删除账户，因此不会发送请求。",
      placeholder: "DELETE",
      action: "删除账户",
      unavailable: "暂不支持删除账户。"
    },
    worker: {
      title: "员工资料",
      description: "班次、工作、申请和消息 — 菜单按权限过滤。",
      navTitle: "主导航",
      navBody: "此外壳的移动标签：班次 · 工作 · 我的工作 · 消息 · 资料。没有匹配权限的项会隐藏。"
    },
    user: {
      title: "用户资料",
      description: "精简账户外壳：仅通知、支持、设置和资料。",
      navTitle: "受限访问",
      navBody: "当角色允许时，可切换到员工、组织或系统管理员外壳。"
    },
    employer: {
      title: "组织资料",
      description: "排班、工作、工时和招聘 — 菜单按雇主权限过滤。",
      navTitle: "主导航",
      navBody: "移动标签：排班 · 工作 · 工时 · 资料。没有工时权限的组织查看者会失去工时标签。"
    },
    admin: {
      title: "系统管理员资料",
      description: "系统管理员资料账户。目录保留在管理菜单中。",
      navTitle: "目录",
      verification: "验证",
      jobRoles: "职位角色",
      industries: "行业",
      skills: "技能",
      certificates: "证书",
      documentTypes: "文档类型"
    }
  },
  hi: {
    account: {
      title: "खाता",
      signedIn: "साइन इन"
    },
    password: {
      title: "पासवर्ड बदलें",
      current: "वर्तमान पासवर्ड",
      next: "नया पासवर्ड",
      confirm: "नया पासवर्ड पुष्टि करें",
      update: "पासवर्ड अपडेट करें",
      updated: "पासवर्ड अपडेट हो गया।",
      noUserId: "इस सत्र में उपयोगकर्ता आईडी नहीं है।",
      tooShort: "नया पासवर्ड कम से कम 8 अक्षरों का होना चाहिए।",
      mismatch: "नया पासवर्ड और पुष्टि मेल नहीं खाते।",
      failed: "पासवर्ड नहीं बदला गया।"
    },
    delete: {
      title: "खाता हटाएँ",
      hint: "पुष्टि के लिए DELETE टाइप करें। प्लेटफ़ॉर्म पर खाता हटाना अभी उपलब्ध नहीं है, इसलिए अनुरोध नहीं भेजा जाता।",
      placeholder: "DELETE",
      action: "खाता हटाएँ",
      unavailable: "खाता हटाना उपलब्ध नहीं है।"
    },
    worker: {
      title: "कर्मचारी प्रोफ़ाइल",
      description: "शिफ्ट, जॉब, आवेदन और संदेश — मेनू अनुमति से फ़िल्टर।",
      navTitle: "प्राथमिक नेविगेशन",
      navBody: "इस शेल के मोबाइल टैब: शिफ्ट · जॉब · मेरा काम · संदेश · प्रोफ़ाइल। मिलान अनुमति के बिना आइटम छिपे रहते हैं।"
    },
    user: {
      title: "उपयोगकर्ता प्रोफ़ाइल",
      description: "संकीर्ण खाता शेल: केवल सूचनाएँ, सहायता, सेटिंग्स और प्रोफ़ाइल।",
      navTitle: "सीमित पहुँच",
      navBody: "जब भूमिकाएँ अनुमति दें तो कर्मचारी, संगठन या सिस्टम एडमिन पर स्विच करें।"
    },
    employer: {
      title: "संगठन प्रोफ़ाइल",
      description: "शेड्यूल, जॉब, घंटे और हायरिंग — मेनू नियोक्ता अनुमति से फ़िल्टर।",
      navTitle: "प्राथमिक नेविगेशन",
      navBody: "मोबाइल टैब: शेड्यूल · जॉब · घंटे · प्रोफ़ाइल। घंटे अनुमति के बिना ऑर्ग व्यूअर घंटे टैब खो देते हैं।"
    },
    admin: {
      title: "सिस्टम एडमिन प्रोफ़ाइल",
      description: "सिस्टम एडमिन प्रोफ़ाइल खाता। कैटलॉग एडमिन मेनू में रहते हैं।",
      navTitle: "कैटलॉग",
      verification: "सत्यापन",
      jobRoles: "जॉब भूमिकाएँ",
      industries: "उद्योग",
      skills: "कौशल",
      certificates: "प्रमाणपत्र",
      documentTypes: "दस्तावेज़ प्रकार"
    }
  },
  es: {
    account: {
      title: "Cuenta",
      signedIn: "Sesión iniciada"
    },
    password: {
      title: "Cambiar contraseña",
      current: "Contraseña actual",
      next: "Nueva contraseña",
      confirm: "Confirmar nueva contraseña",
      update: "Actualizar contraseña",
      updated: "Contraseña actualizada.",
      noUserId: "Esta sesión no tiene id de usuario.",
      tooShort: "La nueva contraseña debe tener al menos 8 caracteres.",
      mismatch: "La nueva contraseña y la confirmación no coinciden.",
      failed: "No se cambió la contraseña."
    },
    delete: {
      title: "Eliminar cuenta",
      hint: "Escribe DELETE para confirmar. La eliminación de cuenta aún no está disponible en la plataforma, así que no se envía ninguna solicitud.",
      placeholder: "DELETE",
      action: "Eliminar cuenta",
      unavailable: "La eliminación de cuenta no está disponible."
    },
    worker: {
      title: "Perfil de trabajador",
      description: "Turnos, trabajos, solicitudes y mensajes — menú filtrado por permisos.",
      navTitle: "Navegación principal",
      navBody: "Pestañas móviles de este shell: Turnos · Trabajos · Mi trabajo · Mensajes · Perfil. Los elementos sin el permiso correspondiente se ocultan."
    },
    user: {
      title: "Perfil de usuario",
      description: "Shell de cuenta reducido: solo notificaciones, soporte, ajustes y perfil.",
      navTitle: "Acceso limitado",
      navBody: "Cambia a Trabajador, Organización o Administrador del sistema cuando tus roles lo permitan."
    },
    employer: {
      title: "Perfil de organización",
      description: "Horario, trabajos, horas y contratación — menú filtrado por permisos del empleador.",
      navTitle: "Navegación principal",
      navBody: "Pestañas móviles: Horario · Trabajos · Horas · Perfil. Los visores de org sin permiso de horas pierden la pestaña Horas."
    },
    admin: {
      title: "Perfil de administrador del sistema",
      description: "Cuenta del perfil de administrador del sistema. Los catálogos permanecen en el menú de administración.",
      navTitle: "Catálogos",
      verification: "Verificación",
      jobRoles: "Roles de trabajo",
      industries: "Industrias",
      skills: "Habilidades",
      certificates: "Certificados",
      documentTypes: "Tipos de documento"
    }
  },
  ar: {
    account: {
      title: "الحساب",
      signedIn: "تم تسجيل الدخول"
    },
    password: {
      title: "تغيير كلمة المرور",
      current: "كلمة المرور الحالية",
      next: "كلمة المرور الجديدة",
      confirm: "تأكيد كلمة المرور الجديدة",
      update: "تحديث كلمة المرور",
      updated: "تم تحديث كلمة المرور.",
      noUserId: "هذه الجلسة بلا معرّف مستخدم.",
      tooShort: "يجب أن تكون كلمة المرور الجديدة 8 أحرف على الأقل.",
      mismatch: "كلمة المرور الجديدة والتأكيد غير متطابقين.",
      failed: "لم يتم تغيير كلمة المرور."
    },
    delete: {
      title: "حذف الحساب",
      hint: "اكتب DELETE للتأكيد. حذف الحساب غير متاح على المنصة بعد، لذلك لا يُرسل أي طلب.",
      placeholder: "DELETE",
      action: "حذف الحساب",
      unavailable: "حذف الحساب غير متاح."
    },
    worker: {
      title: "ملف العامل",
      description: "الورديات والوظائف والطلبات والرسائل — القائمة مفلترة حسب الأذونات.",
      navTitle: "التنقل الرئيسي",
      navBody: "علامات الجوال لهذا الغلاف: الورديات · الوظائف · عملي · الرسائل · الملف. تُخفى العناصر بلا إذن مطابق."
    },
    user: {
      title: "ملف المستخدم",
      description: "غلاف حساب محدود: الإشعارات والدعم والإعدادات والملف فقط.",
      navTitle: "وصول محدود",
      navBody: "انتقل إلى عامل أو مؤسسة أو مسؤول النظام عندما تسمح أدوارك بذلك."
    },
    employer: {
      title: "ملف المؤسسة",
      description: "الجدول والوظائف والساعات والتوظيف — القائمة مفلترة حسب أذونات صاحب العمل.",
      navTitle: "التنقل الرئيسي",
      navBody: "علامات الجوال: الجدول · الوظائف · الساعات · الملف. عارضو المؤسسة بلا إذن الساعات يفقدون علامة الساعات."
    },
    admin: {
      title: "ملف مسؤول النظام",
      description: "حساب ملف مسؤول النظام. تبقى الكتالوجات في قائمة الإدارة.",
      navTitle: "الكتالوجات",
      verification: "التحقق",
      jobRoles: "أدوار الوظائف",
      industries: "القطاعات",
      skills: "المهارات",
      certificates: "الشهادات",
      documentTypes: "أنواع المستندات"
    }
  },
  fr: {
    account: {
      title: "Compte",
      signedIn: "Connecté"
    },
    password: {
      title: "Changer le mot de passe",
      current: "Mot de passe actuel",
      next: "Nouveau mot de passe",
      confirm: "Confirmer le nouveau mot de passe",
      update: "Mettre à jour le mot de passe",
      updated: "Mot de passe mis à jour.",
      noUserId: "Cette session n’a pas d’identifiant utilisateur.",
      tooShort: "Le nouveau mot de passe doit comporter au moins 8 caractères.",
      mismatch: "Le nouveau mot de passe et la confirmation ne correspondent pas.",
      failed: "Le mot de passe n’a pas été modifié."
    },
    delete: {
      title: "Supprimer le compte",
      hint: "Tapez DELETE pour confirmer. La suppression de compte n’est pas encore disponible sur la plateforme ; aucune requête n’est envoyée.",
      placeholder: "DELETE",
      action: "Supprimer le compte",
      unavailable: "La suppression de compte n’est pas disponible."
    },
    worker: {
      title: "Profil travailleur",
      description: "Équipes, emplois, candidatures et messages — menu filtré par permissions.",
      navTitle: "Navigation principale",
      navBody: "Onglets mobiles de ce shell : Équipes · Emplois · Mon travail · Messages · Profil. Les éléments sans permission correspondante sont masqués."
    },
    user: {
      title: "Profil utilisateur",
      description: "Shell de compte restreint : notifications, support, paramètres et profil uniquement.",
      navTitle: "Accès limité",
      navBody: "Passez à Travailleur, Organisation ou Admin système lorsque vos rôles le permettent."
    },
    employer: {
      title: "Profil organisation",
      description: "Planning, emplois, heures et recrutement — menu filtré par permissions employeur.",
      navTitle: "Navigation principale",
      navBody: "Onglets mobiles : Planning · Emplois · Heures · Profil. Les lecteurs org sans permission heures perdent l’onglet Heures."
    },
    admin: {
      title: "Profil admin système",
      description: "Compte du profil administrateur système. Les catalogues restent dans le menu admin.",
      navTitle: "Catalogues",
      verification: "Vérification",
      jobRoles: "Rôles de poste",
      industries: "Secteurs",
      skills: "Compétences",
      certificates: "Certificats",
      documentTypes: "Types de documents"
    }
  },
  bn: {
    account: {
      title: "অ্যাকাউন্ট",
      signedIn: "সাইন ইন করা"
    },
    password: {
      title: "পাসওয়ার্ড পরিবর্তন",
      current: "বর্তমান পাসওয়ার্ড",
      next: "নতুন পাসওয়ার্ড",
      confirm: "নতুন পাসওয়ার্ড নিশ্চিত করুন",
      update: "পাসওয়ার্ড আপডেট করুন",
      updated: "পাসওয়ার্ড আপডেট হয়েছে।",
      noUserId: "এই সেশনে ব্যবহারকারী আইডি নেই।",
      tooShort: "নতুন পাসওয়ার্ড কমপক্ষে ৮ অক্ষরের হতে হবে।",
      mismatch: "নতুন পাসওয়ার্ড ও নিশ্চিতকরণ মেলে না।",
      failed: "পাসওয়ার্ড পরিবর্তন হয়নি।"
    },
    delete: {
      title: "অ্যাকাউন্ট মুছুন",
      hint: "নিশ্চিত করতে DELETE টাইপ করুন। প্ল্যাটফর্মে অ্যাকাউন্ট মুছে ফেলা এখনও নেই, তাই অনুরোধ পাঠানো হয় না।",
      placeholder: "DELETE",
      action: "অ্যাকাউন্ট মুছুন",
      unavailable: "অ্যাকাউন্ট মুছে ফেলা উপলব্ধ নয়।"
    },
    worker: {
      title: "কর্মী প্রোফাইল",
      description: "শিফট, চাকরি, আবেদন ও বার্তা — মেনু অনুমতি অনুযায়ী ফিল্টার।",
      navTitle: "প্রাথমিক নেভিগেশন",
      navBody: "এই শেলের মোবাইল ট্যাব: শিফট · চাকরি · আমার কাজ · বার্তা · প্রোফাইল। মিল অনুমতি ছাড়া আইটেম লুকানো থাকে।"
    },
    user: {
      title: "ব্যবহারকারী প্রোফাইল",
      description: "সঙ্কুচিত অ্যাকাউন্ট শেল: শুধু বিজ্ঞপ্তি, সহায়তা, সেটিংস ও প্রোফাইল।",
      navTitle: "সীমিত অ্যাক্সেস",
      navBody: "ভূমিকা অনুমতি দিলে কর্মী, সংস্থা বা সিস্টেম অ্যাডমিনে যান।"
    },
    employer: {
      title: "সংস্থা প্রোফাইল",
      description: "সময়সূচি, চাকরি, ঘণ্টা ও নিয়োগ — মেনু নিয়োগকর্তার অনুমতি অনুযায়ী ফিল্টার।",
      navTitle: "প্রাথমিক নেভিগেশন",
      navBody: "মোবাইল ট্যাব: সময়সূচি · চাকরি · ঘণ্টা · প্রোফাইল। ঘণ্টা অনুমতি ছাড়া অর্গ ভিউয়ার ঘণ্টা ট্যাব হারায়।"
    },
    admin: {
      title: "সিস্টেম অ্যাডমিন প্রোফাইল",
      description: "সিস্টেম অ্যাডমিন প্রোফাইল অ্যাকাউন্ট। ক্যাটালগ অ্যাডমিন মেনুতে থাকে।",
      navTitle: "ক্যাটালগ",
      verification: "যাচাইকরণ",
      jobRoles: "চাকরির ভূমিকা",
      industries: "শিল্প",
      skills: "দক্ষতা",
      certificates: "সনদ",
      documentTypes: "নথির ধরন"
    }
  },
  pt: {
    account: {
      title: "Conta",
      signedIn: "Sessão iniciada"
    },
    password: {
      title: "Alterar senha",
      current: "Senha atual",
      next: "Nova senha",
      confirm: "Confirmar nova senha",
      update: "Atualizar senha",
      updated: "Senha atualizada.",
      noUserId: "Esta sessão não tem id de usuário.",
      tooShort: "A nova senha deve ter pelo menos 8 caracteres.",
      mismatch: "A nova senha e a confirmação não coincidem.",
      failed: "A senha não foi alterada."
    },
    delete: {
      title: "Excluir conta",
      hint: "Digite DELETE para confirmar. A exclusão de conta ainda não está disponível na plataforma, então nenhum pedido é enviado.",
      placeholder: "DELETE",
      action: "Excluir conta",
      unavailable: "A exclusão de conta não está disponível."
    },
    worker: {
      title: "Perfil do trabalhador",
      description: "Turnos, vagas, candidaturas e mensagens — menu filtrado por permissões.",
      navTitle: "Navegação principal",
      navBody: "Abas móveis deste shell: Turnos · Vagas · Meu trabalho · Mensagens · Perfil. Itens sem a permissão correspondente ficam ocultos."
    },
    user: {
      title: "Perfil do usuário",
      description: "Shell de conta restrito: apenas notificações, suporte, configurações e perfil.",
      navTitle: "Acesso limitado",
      navBody: "Mude para Trabalhador, Organização ou Admin do sistema quando seus papéis permitirem."
    },
    employer: {
      title: "Perfil da organização",
      description: "Agenda, vagas, horas e contratação — menu filtrado por permissões do empregador.",
      navTitle: "Navegação principal",
      navBody: "Abas móveis: Agenda · Vagas · Horas · Perfil. Visualizadores de org sem permissão de horas perdem a aba Horas."
    },
    admin: {
      title: "Perfil de admin do sistema",
      description: "Conta do perfil de administrador do sistema. Catálogos permanecem no menu admin.",
      navTitle: "Catálogos",
      verification: "Verificação",
      jobRoles: "Funções de trabalho",
      industries: "Setores",
      skills: "Competências",
      certificates: "Certificados",
      documentTypes: "Tipos de documento"
    }
  },
  id: {
    account: {
      title: "Akun",
      signedIn: "Sudah masuk"
    },
    password: {
      title: "Ubah kata sandi",
      current: "Kata sandi saat ini",
      next: "Kata sandi baru",
      confirm: "Konfirmasi kata sandi baru",
      update: "Perbarui kata sandi",
      updated: "Kata sandi diperbarui.",
      noUserId: "Sesi ini tidak memiliki id pengguna.",
      tooShort: "Kata sandi baru harus minimal 8 karakter.",
      mismatch: "Kata sandi baru dan konfirmasi tidak cocok.",
      failed: "Kata sandi tidak diubah."
    },
    delete: {
      title: "Hapus akun",
      hint: "Ketik DELETE untuk mengonfirmasi. Penghapusan akun belum tersedia di platform, jadi permintaan tidak dikirim.",
      placeholder: "DELETE",
      action: "Hapus akun",
      unavailable: "Penghapusan akun tidak tersedia."
    },
    worker: {
      title: "Profil pekerja",
      description: "Shift, pekerjaan, lamaran, dan pesan — menu difilter menurut izin.",
      navTitle: "Navigasi utama",
      navBody: "Tab seluler shell ini: Shift · Pekerjaan · Kerja saya · Pesan · Profil. Item tanpa izin yang cocok disembunyikan."
    },
    user: {
      title: "Profil pengguna",
      description: "Shell akun sempit: hanya notifikasi, dukungan, pengaturan, dan profil.",
      navTitle: "Akses terbatas",
      navBody: "Beralih ke Pekerja, Organisasi, atau Admin sistem saat peran Anda mengizinkan."
    },
    employer: {
      title: "Profil organisasi",
      description: "Jadwal, pekerjaan, jam, dan perekrutan — menu difilter menurut izin pemberi kerja.",
      navTitle: "Navigasi utama",
      navBody: "Tab seluler: Jadwal · Pekerjaan · Jam · Profil. Penampil org tanpa izin jam kehilangan tab Jam."
    },
    admin: {
      title: "Profil admin sistem",
      description: "Akun profil admin sistem. Katalog tetap di menu admin.",
      navTitle: "Katalog",
      verification: "Verifikasi",
      jobRoles: "Peran pekerjaan",
      industries: "Industri",
      skills: "Keterampilan",
      certificates: "Sertifikat",
      documentTypes: "Jenis dokumen"
    }
  },
  ur: {
    account: {
      title: "اکاؤنٹ",
      signedIn: "سائن ان"
    },
    password: {
      title: "پاس ورڈ تبدیل کریں",
      current: "موجودہ پاس ورڈ",
      next: "نیا پاس ورڈ",
      confirm: "نیا پاس ورڈ تصدیق کریں",
      update: "پاس ورڈ اپ ڈیٹ کریں",
      updated: "پاس ورڈ اپ ڈیٹ ہو گیا۔",
      noUserId: "اس سیشن میں صارف آئی ڈی نہیں ہے۔",
      tooShort: "نیا پاس ورڈ کم از کم ۸ حروف کا ہونا چاہیے۔",
      mismatch: "نیا پاس ورڈ اور تصدیق مماثل نہیں۔",
      failed: "پاس ورڈ تبدیل نہیں ہوا۔"
    },
    delete: {
      title: "اکاؤنٹ حذف کریں",
      hint: "تصدیق کے لیے DELETE لکھیں۔ پلیٹ فارم پر اکاؤنٹ حذف ابھی دستیاب نہیں، اس لیے درخواست نہیں بھیجی جاتی۔",
      placeholder: "DELETE",
      action: "اکاؤنٹ حذف کریں",
      unavailable: "اکاؤنٹ حذف دستیاب نہیں۔"
    },
    worker: {
      title: "ورکر پروفائل",
      description: "شفٹ، نوکریاں، درخواستیں اور پیغامات — مینو اجازتوں سے فلٹر۔",
      navTitle: "بنیادی نیویگیشن",
      navBody: "اس شیل کے موبائل ٹیب: شفٹ · نوکریاں · میرا کام · پیغامات · پروفائل۔ مماثل اجازت کے بغیر آئٹم چھپے رہتے ہیں۔"
    },
    user: {
      title: "صارف پروفائل",
      description: "تنگ اکاؤنٹ شیل: صرف اطلاعات، سپورٹ، ترتیبات اور پروفائل۔",
      navTitle: "محدود رسائی",
      navBody: "جب کردار اجازت دیں تو ورکر، تنظیم یا سسٹم ایڈمن پر سوئچ کریں۔"
    },
    employer: {
      title: "تنظیم کا پروفائل",
      description: "شیڈول، نوکریاں، گھنٹے اور ہائرنگ — مینو آجر کی اجازتوں سے فلٹر۔",
      navTitle: "بنیادی نیویگیشن",
      navBody: "موبائل ٹیب: شیڈول · نوکریاں · گھنٹے · پروفائل۔ گھنٹوں کی اجازت کے بغیر آرگ ویوور گھنٹے کا ٹیب کھو دیتے ہیں۔"
    },
    admin: {
      title: "سسٹم ایڈمن پروفائل",
      description: "سسٹم ایڈمن پروفائل اکاؤنٹ۔ کیٹلاگ ایڈمن مینو میں رہتے ہیں۔",
      navTitle: "کیٹلاگ",
      verification: "تصدیق",
      jobRoles: "نوکری کے کردار",
      industries: "صنعتیں",
      skills: "مہارتیں",
      certificates: "سرٹیفکیٹ",
      documentTypes: "دستاویز کی اقسام"
    }
  },
  ru: {
    account: {
      title: "Аккаунт",
      signedIn: "Вы вошли"
    },
    password: {
      title: "Сменить пароль",
      current: "Текущий пароль",
      next: "Новый пароль",
      confirm: "Подтвердите новый пароль",
      update: "Обновить пароль",
      updated: "Пароль обновлён.",
      noUserId: "В этой сессии нет идентификатора пользователя.",
      tooShort: "Новый пароль должен содержать не менее 8 символов.",
      mismatch: "Новый пароль и подтверждение не совпадают.",
      failed: "Пароль не изменён."
    },
    delete: {
      title: "Удалить аккаунт",
      hint: "Введите DELETE для подтверждения. Удаление аккаунта на платформе пока недоступно, поэтому запрос не отправляется.",
      placeholder: "DELETE",
      action: "Удалить аккаунт",
      unavailable: "Удаление аккаунта недоступно."
    },
    worker: {
      title: "Профиль работника",
      description: "Смены, вакансии, заявки и сообщения — меню фильтруется по правам.",
      navTitle: "Основная навигация",
      navBody: "Мобильные вкладки этой оболочки: Смены · Вакансии · Моя работа · Сообщения · Профиль. Пункты без нужного права скрыты."
    },
    user: {
      title: "Профиль пользователя",
      description: "Узкая оболочка аккаунта: только уведомления, поддержка, настройки и профиль.",
      navTitle: "Ограниченный доступ",
      navBody: "Переключитесь на Работника, Организацию или Системного админа, когда роли это позволяют."
    },
    employer: {
      title: "Профиль организации",
      description: "Расписание, вакансии, часы и найм — меню фильтруется по правам работодателя.",
      navTitle: "Основная навигация",
      navBody: "Мобильные вкладки: Расписание · Вакансии · Часы · Профиль. Просмотрщики org без права на часы теряют вкладку Часы."
    },
    admin: {
      title: "Профиль системного админа",
      description: "Аккаунт профиля системного администратора. Каталоги остаются в меню админа.",
      navTitle: "Каталоги",
      verification: "Проверка",
      jobRoles: "Роли должностей",
      industries: "Отрасли",
      skills: "Навыки",
      certificates: "Сертификаты",
      documentTypes: "Типы документов"
    }
  },
  de: {
    account: {
      title: "Konto",
      signedIn: "Angemeldet"
    },
    password: {
      title: "Passwort ändern",
      current: "Aktuelles Passwort",
      next: "Neues Passwort",
      confirm: "Neues Passwort bestätigen",
      update: "Passwort aktualisieren",
      updated: "Passwort aktualisiert.",
      noUserId: "Diese Sitzung hat keine Benutzer-ID.",
      tooShort: "Das neue Passwort muss mindestens 8 Zeichen haben.",
      mismatch: "Neues Passwort und Bestätigung stimmen nicht überein.",
      failed: "Passwort wurde nicht geändert."
    },
    delete: {
      title: "Konto löschen",
      hint: "Tippen Sie DELETE zur Bestätigung. Kontolöschung ist auf der Plattform noch nicht verfügbar; es wird keine Anfrage gesendet.",
      placeholder: "DELETE",
      action: "Konto löschen",
      unavailable: "Kontolöschung ist nicht verfügbar."
    },
    worker: {
      title: "Mitarbeiterprofil",
      description: "Schichten, Jobs, Bewerbungen und Nachrichten — Menü nach Berechtigungen gefiltert.",
      navTitle: "Primärnavigation",
      navBody: "Mobile Tabs für diese Shell: Schichten · Jobs · Meine Arbeit · Nachrichten · Profil. Einträge ohne passende Berechtigung sind ausgeblendet."
    },
    user: {
      title: "Benutzerprofil",
      description: "Eingeschränkte Shell: nur Benachrichtigungen, Support, Einstellungen und Profil.",
      navTitle: "Eingeschränkter Zugriff",
      navBody: "Wechseln Sie zu Mitarbeiter, Organisation oder Systemadmin, wenn Ihre Rollen das erlauben."
    },
    employer: {
      title: "Organisationsprofil",
      description: "Plan, Jobs, Stunden und Hiring — Menü nach Arbeitgeber-Berechtigungen gefiltert.",
      navTitle: "Primärnavigation",
      navBody: "Mobile Tabs: Plan · Jobs · Stunden · Profil. Org-Viewer ohne Stundenberechtigung verlieren den Stunden-Tab."
    },
    admin: {
      title: "Systemadmin-Profil",
      description: "Konto für das Systemadmin-Profil. Kataloge bleiben im Admin-Menü.",
      navTitle: "Kataloge",
      verification: "Verifizierung",
      jobRoles: "Jobrollen",
      industries: "Branchen",
      skills: "Skills",
      certificates: "Zertifikate",
      documentTypes: "Dokumenttypen"
    }
  },
  ja: {
    account: {
      title: "アカウント",
      signedIn: "サインイン済み"
    },
    password: {
      title: "パスワードを変更",
      current: "現在のパスワード",
      next: "新しいパスワード",
      confirm: "新しいパスワードを確認",
      update: "パスワードを更新",
      updated: "パスワードを更新しました。",
      noUserId: "このセッションにユーザー ID がありません。",
      tooShort: "新しいパスワードは 8 文字以上である必要があります。",
      mismatch: "新しいパスワードと確認が一致しません。",
      failed: "パスワードは変更されませんでした。"
    },
    delete: {
      title: "アカウントを削除",
      hint: "確認のため DELETE と入力してください。プラットフォームではまだアカウント削除が利用できないため、リクエストは送信されません。",
      placeholder: "DELETE",
      action: "アカウントを削除",
      unavailable: "アカウント削除は利用できません。"
    },
    worker: {
      title: "ワーカープロフィール",
      description: "シフト、求人、応募、メッセージ — メニューは権限でフィルタされます。",
      navTitle: "メインナビゲーション",
      navBody: "このシェルのモバイルタブ: シフト · 求人 · 自分の仕事 · メッセージ · プロフィール。一致する権限のない項目は非表示です。"
    },
    user: {
      title: "ユーザープロフィール",
      description: "狭いアカウントシェル: 通知、サポート、設定、プロフィールのみ。",
      navTitle: "制限付きアクセス",
      navBody: "ロールが許可する場合、ワーカー、組織、またはシステム管理者に切り替えてください。"
    },
    employer: {
      title: "組織プロフィール",
      description: "スケジュール、求人、時間、採用 — メニューは雇用主の権限でフィルタされます。",
      navTitle: "メインナビゲーション",
      navBody: "モバイルタブ: スケジュール · 求人 · 時間 · プロフィール。時間権限のない組織ビューアは時間タブを失います。"
    },
    admin: {
      title: "システム管理者プロフィール",
      description: "システム管理者プロフィールのアカウント。カタログは管理メニューに残ります。",
      navTitle: "カタログ",
      verification: "検証",
      jobRoles: "職務ロール",
      industries: "業種",
      skills: "スキル",
      certificates: "証明書",
      documentTypes: "書類タイプ"
    }
  },
  pcm: {
    account: {
      title: "Account",
      signedIn: "You don sign in"
    },
    password: {
      title: "Change password",
      current: "Current password",
      next: "New password",
      confirm: "Confirm new password",
      update: "Update password",
      updated: "Password don update.",
      noUserId: "Dis session no get user id.",
      tooShort: "New password must reach 8 characters.",
      mismatch: "New password and confirmation no match.",
      failed: "Password no change."
    },
    delete: {
      title: "Delete account",
      hint: "Type DELETE make you confirm. Account deletion never dey available for platform yet, so e no send request.",
      placeholder: "DELETE",
      action: "Delete account",
      unavailable: "Account deletion no dey available."
    },
    worker: {
      title: "Worker profile",
      description: "Shifts, jobs, applications, and messages — menu filtered by permissions.",
      navTitle: "Primary navigation",
      navBody: "Mobile tabs for this shell: Shifts · Jobs · My work · Messages · Profile. Items wey no get matching permission dey hide."
    },
    user: {
      title: "User profile",
      description: "Small account shell: notifications, support, settings, and profile only.",
      navTitle: "Limited access",
      navBody: "Switch to Worker, Organization, or System Admin when your roles allow am."
    },
    employer: {
      title: "Organization profile",
      description: "Schedule, jobs, hours, and hiring — menu filtered by employer permissions.",
      navTitle: "Primary navigation",
      navBody: "Mobile tabs: Schedule · Jobs · Hours · Profile. Org viewer wey no get hours permission go lose Hours tab."
    },
    admin: {
      title: "System admin profile",
      description: "Account for system admin profile. Catalogs dey remain for admin menu.",
      navTitle: "Catalogs",
      verification: "Verification",
      jobRoles: "Job roles",
      industries: "Industries",
      skills: "Skills",
      certificates: "Certificates",
      documentTypes: "Document types"
    }
  },
  mr: {
    account: {
      title: "खाते",
      signedIn: "साइन इन"
    },
    password: {
      title: "पासवर्ड बदला",
      current: "सध्याचा पासवर्ड",
      next: "नवीन पासवर्ड",
      confirm: "नवीन पासवर्ड पुष्टी करा",
      update: "पासवर्ड अपडेट करा",
      updated: "पासवर्ड अपडेट झाला.",
      noUserId: "या सत्रात वापरकर्ता आयडी नाही.",
      tooShort: "नवीन पासवर्ड किमान ८ अक्षरांचा असावा.",
      mismatch: "नवीन पासवर्ड आणि पुष्टी जुळत नाहीत.",
      failed: "पासवर्ड बदलला नाही."
    },
    delete: {
      title: "खाते हटवा",
      hint: "पुष्टीसाठी DELETE टाइप करा. प्लॅटफॉर्मवर खाते हटवणे अद्याप उपलब्ध नाही, म्हणून विनंती पाठवली जात नाही.",
      placeholder: "DELETE",
      action: "खाते हटवा",
      unavailable: "खाते हटवणे उपलब्ध नाही."
    },
    worker: {
      title: "कर्मचारी प्रोफाइल",
      description: "शिफ्ट, जॉब, अर्ज आणि संदेश — मेनू परवानग्यानुसार फिल्टर.",
      navTitle: "प्राथमिक नेव्हिगेशन",
      navBody: "या शेलसाठी मोबाइल टॅब: शिफ्ट · जॉब · माझे काम · संदेश · प्रोफाइल. जुळणारी परवानगी नसलेल्या वस्तू लपवल्या जातात."
    },
    user: {
      title: "वापरकर्ता प्रोफाइल",
      description: "संकुचित खाते शेल: फक्त सूचना, सपोर्ट, सेटिंग्ज आणि प्रोफाइल.",
      navTitle: "मर्यादित प्रवेश",
      navBody: "भूमिका परवानगी देतात तेव्हा कर्मचारी, संस्था किंवा सिस्टम अॅडमिनवर स्विच करा."
    },
    employer: {
      title: "संस्था प्रोफाइल",
      description: "वेळापत्रक, जॉब, तास आणि हायरिंग — मेनू नियोक्ता परवानग्यानुसार फिल्टर.",
      navTitle: "प्राथमिक नेव्हिगेशन",
      navBody: "मोबाइल टॅब: वेळापत्रक · जॉब · तास · प्रोफाइल. तास परवानगी नसलेल्या ऑर्ग व्यूअरचा तास टॅब जातो."
    },
    admin: {
      title: "सिस्टम अॅडमिन प्रोफाइल",
      description: "सिस्टम अॅडमिन प्रोफाइल खाते. कॅटलॉग अॅडमिन मेनूमध्ये राहतात.",
      navTitle: "कॅटलॉग",
      verification: "पडताळणी",
      jobRoles: "जॉब भूमिका",
      industries: "उद्योग",
      skills: "कौशल्ये",
      certificates: "प्रमाणपत्रे",
      documentTypes: "दस्तऐवज प्रकार"
    }
  },
  vi: {
    account: {
      title: "Tài khoản",
      signedIn: "Đã đăng nhập"
    },
    password: {
      title: "Đổi mật khẩu",
      current: "Mật khẩu hiện tại",
      next: "Mật khẩu mới",
      confirm: "Xác nhận mật khẩu mới",
      update: "Cập nhật mật khẩu",
      updated: "Đã cập nhật mật khẩu.",
      noUserId: "Phiên này không có id người dùng.",
      tooShort: "Mật khẩu mới phải có ít nhất 8 ký tự.",
      mismatch: "Mật khẩu mới và xác nhận không khớp.",
      failed: "Mật khẩu chưa được đổi."
    },
    delete: {
      title: "Xóa tài khoản",
      hint: "Gõ DELETE để xác nhận. Xóa tài khoản chưa khả dụng trên nền tảng nên không gửi yêu cầu.",
      placeholder: "DELETE",
      action: "Xóa tài khoản",
      unavailable: "Xóa tài khoản không khả dụng."
    },
    worker: {
      title: "Hồ sơ nhân viên",
      description: "Ca làm, việc làm, đơn ứng tuyển và tin nhắn — menu lọc theo quyền.",
      navTitle: "Điều hướng chính",
      navBody: "Tab di động của shell này: Ca · Việc · Việc của tôi · Tin nhắn · Hồ sơ. Mục không có quyền khớp sẽ bị ẩn."
    },
    user: {
      title: "Hồ sơ người dùng",
      description: "Shell tài khoản hẹp: chỉ thông báo, hỗ trợ, cài đặt và hồ sơ.",
      navTitle: "Truy cập hạn chế",
      navBody: "Chuyển sang Nhân viên, Tổ chức hoặc Quản trị hệ thống khi vai trò cho phép."
    },
    employer: {
      title: "Hồ sơ tổ chức",
      description: "Lịch, việc làm, giờ và tuyển dụng — menu lọc theo quyền nhà tuyển dụng.",
      navTitle: "Điều hướng chính",
      navBody: "Tab di động: Lịch · Việc · Giờ · Hồ sơ. Người xem org không có quyền giờ sẽ mất tab Giờ."
    },
    admin: {
      title: "Hồ sơ quản trị hệ thống",
      description: "Tài khoản hồ sơ quản trị hệ thống. Danh mục vẫn ở menu quản trị.",
      navTitle: "Danh mục",
      verification: "Xác minh",
      jobRoles: "Vai trò công việc",
      industries: "Ngành",
      skills: "Kỹ năng",
      certificates: "Chứng chỉ",
      documentTypes: "Loại tài liệu"
    }
  },
  te: {
    account: {
      title: "ఖాతా",
      signedIn: "సైన్ ఇన్ అయ్యారు"
    },
    password: {
      title: "పాస్‌వర్డ్ మార్చండి",
      current: "ప్రస్తుత పాస్‌వర్డ్",
      next: "కొత్త పాస్‌వర్డ్",
      confirm: "కొత్త పాస్‌వర్డ్ నిర్ధారించండి",
      update: "పాస్‌వర్డ్ అప్‌డేట్ చేయండి",
      updated: "పాస్‌వర్డ్ అప్‌డేట్ అయింది.",
      noUserId: "ఈ సెషన్‌లో వినియోగదారు ఐడి లేదు.",
      tooShort: "కొత్త పాస్‌వర్డ్ కనీసం 8 అక్షరాలు ఉండాలి.",
      mismatch: "కొత్త పాస్‌వర్డ్ మరియు నిర్ధారణ సరిపోలడం లేదు.",
      failed: "పాస్‌వర్డ్ మార్చబడలేదు."
    },
    delete: {
      title: "ఖాతా తొలగించండి",
      hint: "నిర్ధారించడానికి DELETE టైప్ చేయండి. ప్లాట్‌ఫామ్‌లో ఖాతా తొలగింపు ఇంకా అందుబాటులో లేదు, కాబట్టి అభ్యర్థన పంపబడదు.",
      placeholder: "DELETE",
      action: "ఖాతా తొలగించండి",
      unavailable: "ఖాతా తొలగింపు అందుబాటులో లేదు."
    },
    worker: {
      title: "వర్కర్ ప్రొఫైల్",
      description: "షిఫ్ట్‌లు, ఉద్యోగాలు, దరఖాస్తులు మరియు సందేశాలు — మెనూ అనుమతుల ప్రకారం ఫిల్టర్.",
      navTitle: "ప్రాథమిక నావిగేషన్",
      navBody: "ఈ షెల్ మొబైల్ ట్యాబ్‌లు: షిఫ్ట్‌లు · ఉద్యోగాలు · నా పని · సందేశాలు · ప్రొఫైల్. సరిపోలే అనుమతి లేని అంశాలు దాచబడతాయి."
    },
    user: {
      title: "వినియోగదారు ప్రొఫైల్",
      description: "ఇరుకైన ఖాతా షెల్: నోటిఫికేషన్‌లు, మద్దతు, సెట్టింగ్‌లు మరియు ప్రొఫైల్ మాత్రమే.",
      navTitle: "పరిమిత యాక్సెస్",
      navBody: "మీ పాత్రలు అనుమతించినప్పుడు వర్కర్, సంస్థ లేదా సిస్టమ్ అడ్మిన్‌కు మారండి."
    },
    employer: {
      title: "సంస్థ ప్రొఫైల్",
      description: "షెడ్యూల్, ఉద్యోగాలు, గంటలు మరియు హైరింగ్ — మెనూ యజమాని అనుమతుల ప్రకారం ఫిల్టర్.",
      navTitle: "ప్రాథమిక నావిగేషన్",
      navBody: "మొబైల్ ట్యాబ్‌లు: షెడ్యూల్ · ఉద్యోగాలు · గంటలు · ప్రొఫైల్. గంటల అనుమతి లేని org వ్యూయర్‌లు గంటల ట్యాబ్‌ను కోల్పోతారు."
    },
    admin: {
      title: "సిస్టమ్ అడ్మిన్ ప్రొఫైల్",
      description: "సిస్టమ్ అడ్మిన్ ప్రొఫైల్ ఖాతా. కేటలాగ్‌లు అడ్మిన్ మెనూలో ఉంటాయి.",
      navTitle: "కేటలాగ్‌లు",
      verification: "ధృవీకరణ",
      jobRoles: "ఉద్యోగ పాత్రలు",
      industries: "పరిశ్రమలు",
      skills: "నైపుణ్యాలు",
      certificates: "సర్టిఫికెట్‌లు",
      documentTypes: "డాక్యుమెంట్ రకాలు"
    }
  },
  sw: {
    account: {
      title: "Akaunti",
      signedIn: "Umeingia"
    },
    password: {
      title: "Badilisha nenosiri",
      current: "Nenosiri la sasa",
      next: "Nenosiri jipya",
      confirm: "Thibitisha nenosiri jipya",
      update: "Sasisha nenosiri",
      updated: "Nenosiri limesasishwa.",
      noUserId: "Kikao hiki hakina kitambulisho cha mtumiaji.",
      tooShort: "Nenosiri jipya lazima liwe na angalau herufi 8.",
      mismatch: "Nenosiri jipya na uthibitisho haviendani.",
      failed: "Nenosiri halikubadilishwa."
    },
    delete: {
      title: "Futa akaunti",
      hint: "Andika DELETE kuthibitisha. Kufuta akaunti bado hakupatikani kwenye jukwaa, kwa hivyo ombi halitumwi.",
      placeholder: "DELETE",
      action: "Futa akaunti",
      unavailable: "Kufuta akaunti hakupatikani."
    },
    worker: {
      title: "Wasifu wa mfanyakazi",
      description: "Zamu, kazi, maombi na ujumbe — menyu inachujwa kwa ruhusa.",
      navTitle: "Urambazaji mkuu",
      navBody: "Vichupo vya simu vya shell hii: Zamu · Kazi · Kazi yangu · Ujumbe · Wasifu. Vipengee bila ruhusa inayolingana hufichwa."
    },
    user: {
      title: "Wasifu wa mtumiaji",
      description: "Shell finyu ya akaunti: arifa, usaidizi, mipangilio na wasifu pekee.",
      navTitle: "Ufikiaji mdogo",
      navBody: "Badili kwenda Mfanyakazi, Shirika au Msimamizi wa mfumo majukumu yako yanaporuhusu."
    },
    employer: {
      title: "Wasifu wa shirika",
      description: "Ratiba, kazi, saa na uajiri — menyu inachujwa kwa ruhusa za mwajiri.",
      navTitle: "Urambazaji mkuu",
      navBody: "Vichupo vya simu: Ratiba · Kazi · Saa · Wasifu. Watazamaji wa org bila ruhusa ya saa hupoteza kichupo cha Saa."
    },
    admin: {
      title: "Wasifu wa msimamizi wa mfumo",
      description: "Akaunti ya wasifu wa msimamizi wa mfumo. Katalogi zinabaki kwenye menyu ya admin.",
      navTitle: "Katalogi",
      verification: "Uthibitishaji",
      jobRoles: "Majukumu ya kazi",
      industries: "Viwanda",
      skills: "Ujuzi",
      certificates: "Vyeti",
      documentTypes: "Aina za hati"
    }
  },
  ha: {
    account: {
      title: "Asusu",
      signedIn: "An shiga"
    },
    password: {
      title: "Canza kalmar sirri",
      current: "Kalmar sirri ta yanzu",
      next: "Sabuwar kalmar sirri",
      confirm: "Tabbatar da sabuwar kalmar sirri",
      update: "Sabunta kalmar sirri",
      updated: "An sabunta kalmar sirri.",
      noUserId: "Wannan zama ba shi da id ɗin mai amfani.",
      tooShort: "Sabuwar kalmar sirri dole ta kai aƙalla haruffa 8.",
      mismatch: "Sabuwar kalmar sirri da tabbatarwa ba su dace ba.",
      failed: "Ba a canza kalmar sirri ba."
    },
    delete: {
      title: "Share asusu",
      hint: "Rubuta DELETE don tabbatarwa. Share asusu har yanzu ba ya samuwa a dandamali, don haka ba a aika buƙata ba.",
      placeholder: "DELETE",
      action: "Share asusu",
      unavailable: "Share asusu ba ya samuwa."
    },
    worker: {
      title: "Bayanan ma'aikaci",
      description: "Shift, ayyuka, aikace-aikace, da saƙonni — menu an tace bisa izini.",
      navTitle: "Kewayawa na farko",
      navBody: "Tab ɗin waya na wannan shell: Shift · Ayyuka · Aikina · Saƙonni · Bayani. Abubuwan da ba su da izinin da ya dace an ɓoye su."
    },
    user: {
      title: "Bayanan mai amfani",
      description: "Ƙaramin shell ɗin asusu: sanarwa, tallafi, saituna, da bayani kawai.",
      navTitle: "Iyakantaccen shiga",
      navBody: "Canza zuwa Ma'aikaci, Ƙungiya, ko Admin na tsarin lokacin da rawar ka ta ba da izini."
    },
    employer: {
      title: "Bayanan ƙungiya",
      description: "Jadawali, ayyuka, awanni, da ɗaukar ma'aikata — menu an tace bisa izininsu na mai ɗauka.",
      navTitle: "Kewayawa na farko",
      navBody: "Tab ɗin waya: Jadawali · Ayyuka · Awanni · Bayani. Masu kallo na org ba tare da izin awanni ba za su rasa tab ɗin Awanni."
    },
    admin: {
      title: "Bayanan admin na tsarin",
      description: "Asusun bayanan admin na tsarin. Catalogs suna kasancewa a menu na admin.",
      navTitle: "Catalogs",
      verification: "Tabbatarwa",
      jobRoles: "Rawar aiki",
      industries: "Masana'antu",
      skills: "Ƙwarewa",
      certificates: "Takardun shaida",
      documentTypes: "Nau'ikan takardu"
    }
  },
  it: {
    account: {
      title: "Account",
      signedIn: "Accesso effettuato"
    },
    password: {
      title: "Cambia password",
      current: "Password attuale",
      next: "Nuova password",
      confirm: "Conferma nuova password",
      update: "Aggiorna password",
      updated: "Password aggiornata.",
      noUserId: "Questa sessione non ha un id utente.",
      tooShort: "La nuova password deve avere almeno 8 caratteri.",
      mismatch: "La nuova password e la conferma non corrispondono.",
      failed: "La password non è stata modificata."
    },
    delete: {
      title: "Elimina account",
      hint: "Digita DELETE per confermare. L’eliminazione dell’account non è ancora disponibile sulla piattaforma, quindi non viene inviata alcuna richiesta.",
      placeholder: "DELETE",
      action: "Elimina account",
      unavailable: "L’eliminazione dell’account non è disponibile."
    },
    worker: {
      title: "Profilo lavoratore",
      description: "Turni, lavori, candidature e messaggi — menu filtrato per autorizzazioni.",
      navTitle: "Navigazione principale",
      navBody: "Schede mobili di questo shell: Turni · Lavori · Il mio lavoro · Messaggi · Profilo. Gli elementi senza l’autorizzazione corrispondente sono nascosti."
    },
    user: {
      title: "Profilo utente",
      description: "Shell account ristretto: solo notifiche, supporto, impostazioni e profilo.",
      navTitle: "Accesso limitato",
      navBody: "Passa a Lavoratore, Organizzazione o Amministratore di sistema quando i ruoli lo consentono."
    },
    employer: {
      title: "Profilo organizzazione",
      description: "Programma, lavori, ore e assunzioni — menu filtrato per autorizzazioni del datore.",
      navTitle: "Navigazione principale",
      navBody: "Schede mobili: Programma · Lavori · Ore · Profilo. I visualizzatori org senza autorizzazione ore perdono la scheda Ore."
    },
    admin: {
      title: "Profilo admin di sistema",
      description: "Account del profilo amministratore di sistema. I cataloghi restano nel menu admin.",
      navTitle: "Cataloghi",
      verification: "Verifica",
      jobRoles: "Ruoli lavorativi",
      industries: "Settori",
      skills: "Competenze",
      certificates: "Certificati",
      documentTypes: "Tipi di documento"
    }
  },
  pl: {
    account: {
      title: "Konto",
      signedIn: "Zalogowano"
    },
    password: {
      title: "Zmień hasło",
      current: "Aktualne hasło",
      next: "Nowe hasło",
      confirm: "Potwierdź nowe hasło",
      update: "Zaktualizuj hasło",
      updated: "Hasło zaktualizowane.",
      noUserId: "Ta sesja nie ma id użytkownika.",
      tooShort: "Nowe hasło musi mieć co najmniej 8 znaków.",
      mismatch: "Nowe hasło i potwierdzenie nie są zgodne.",
      failed: "Hasło nie zostało zmienione."
    },
    delete: {
      title: "Usuń konto",
      hint: "Wpisz DELETE, aby potwierdzić. Usuwanie konta nie jest jeszcze dostępne na platformie, więc żądanie nie jest wysyłane.",
      placeholder: "DELETE",
      action: "Usuń konto",
      unavailable: "Usuwanie konta jest niedostępne."
    },
    worker: {
      title: "Profil pracownika",
      description: "Zmiany, oferty, aplikacje i wiadomości — menu filtrowane według uprawnień.",
      navTitle: "Nawigacja główna",
      navBody: "Karty mobilne tej powłoki: Zmiany · Oferty · Moja praca · Wiadomości · Profil. Elementy bez pasującego uprawnienia są ukryte."
    },
    user: {
      title: "Profil użytkownika",
      description: "Wąska powłoka konta: tylko powiadomienia, wsparcie, ustawienia i profil.",
      navTitle: "Ograniczony dostęp",
      navBody: "Przełącz na Pracownika, Organizację lub Administratora systemu, gdy role na to pozwalają."
    },
    employer: {
      title: "Profil organizacji",
      description: "Harmonogram, oferty, godziny i rekrutacja — menu filtrowane według uprawnień pracodawcy.",
      navTitle: "Nawigacja główna",
      navBody: "Karty mobilne: Harmonogram · Oferty · Godziny · Profil. Widzowie org bez uprawnienia godzin tracą kartę Godziny."
    },
    admin: {
      title: "Profil administratora systemu",
      description: "Konto profilu administratora systemu. Katalogi pozostają w menu admina.",
      navTitle: "Katalogi",
      verification: "Weryfikacja",
      jobRoles: "Role stanowisk",
      industries: "Branże",
      skills: "Umiejętności",
      certificates: "Certyfikaty",
      documentTypes: "Typy dokumentów"
    }
  },
  uk: {
    account: {
      title: "Обліковий запис",
      signedIn: "Увійшли"
    },
    password: {
      title: "Змінити пароль",
      current: "Поточний пароль",
      next: "Новий пароль",
      confirm: "Підтвердіть новий пароль",
      update: "Оновити пароль",
      updated: "Пароль оновлено.",
      noUserId: "У цій сесії немає ідентифікатора користувача.",
      tooShort: "Новий пароль має містити щонайменше 8 символів.",
      mismatch: "Новий пароль і підтвердження не збігаються.",
      failed: "Пароль не змінено."
    },
    delete: {
      title: "Видалити обліковий запис",
      hint: "Введіть DELETE для підтвердження. Видалення облікового запису на платформі ще недоступне, тому запит не надсилається.",
      placeholder: "DELETE",
      action: "Видалити обліковий запис",
      unavailable: "Видалення облікового запису недоступне."
    },
    worker: {
      title: "Профіль працівника",
      description: "Зміни, вакансії, заявки та повідомлення — меню фільтрується за дозволами.",
      navTitle: "Основна навігація",
      navBody: "Мобільні вкладки цієї оболонки: Зміни · Вакансії · Моя робота · Повідомлення · Профіль. Елементи без відповідного дозволу приховані."
    },
    user: {
      title: "Профіль користувача",
      description: "Вузька оболонка облікового запису: лише сповіщення, підтримка, налаштування та профіль.",
      navTitle: "Обмежений доступ",
      navBody: "Перейдіть до Працівника, Організації або Системного адміна, коли ролі це дозволяють."
    },
    employer: {
      title: "Профіль організації",
      description: "Розклад, вакансії, години та найм — меню фільтрується за дозволами роботодавця.",
      navTitle: "Основна навігація",
      navBody: "Мобільні вкладки: Розклад · Вакансії · Години · Профіль. Переглядачі org без дозволу годин втрачають вкладку Години."
    },
    admin: {
      title: "Профіль системного адміна",
      description: "Обліковий запис профілю системного адміністратора. Каталоги залишаються в меню адміна.",
      navTitle: "Каталоги",
      verification: "Перевірка",
      jobRoles: "Ролі посад",
      industries: "Галузі",
      skills: "Навички",
      certificates: "Сертифікати",
      documentTypes: "Типи документів"
    }
  },
  ro: {
    account: {
      title: "Cont",
      signedIn: "Autentificat"
    },
    password: {
      title: "Schimbă parola",
      current: "Parola curentă",
      next: "Parolă nouă",
      confirm: "Confirmă parola nouă",
      update: "Actualizează parola",
      updated: "Parola a fost actualizată.",
      noUserId: "Această sesiune nu are id de utilizator.",
      tooShort: "Parola nouă trebuie să aibă cel puțin 8 caractere.",
      mismatch: "Parola nouă și confirmarea nu coincid.",
      failed: "Parola nu a fost schimbată."
    },
    delete: {
      title: "Șterge contul",
      hint: "Tastează DELETE pentru confirmare. Ștergerea contului nu este încă disponibilă pe platformă, deci nu se trimite nicio cerere.",
      placeholder: "DELETE",
      action: "Șterge contul",
      unavailable: "Ștergerea contului nu este disponibilă."
    },
    worker: {
      title: "Profil lucrător",
      description: "Ture, joburi, aplicații și mesaje — meniu filtrat după permisiuni.",
      navTitle: "Navigare principală",
      navBody: "Taburi mobile pentru acest shell: Ture · Joburi · Munca mea · Mesaje · Profil. Elementele fără permisiunea potrivită sunt ascunse."
    },
    user: {
      title: "Profil utilizator",
      description: "Shell de cont restrâns: doar notificări, suport, setări și profil.",
      navTitle: "Acces limitat",
      navBody: "Treci la Lucrător, Organizație sau Admin de sistem când rolurile tale permit."
    },
    employer: {
      title: "Profil organizație",
      description: "Program, joburi, ore și angajare — meniu filtrat după permisiunile angajatorului.",
      navTitle: "Navigare principală",
      navBody: "Taburi mobile: Program · Joburi · Ore · Profil. Vizualizatorii org fără permisiune ore pierd tab-ul Ore."
    },
    admin: {
      title: "Profil admin de sistem",
      description: "Contul profilului de administrator de sistem. Cataloagele rămân în meniul admin.",
      navTitle: "Cataloage",
      verification: "Verificare",
      jobRoles: "Roluri de job",
      industries: "Industrii",
      skills: "Competențe",
      certificates: "Certificate",
      documentTypes: "Tipuri de document"
    }
  },
  nl: {
    account: {
      title: "Account",
      signedIn: "Ingelogd"
    },
    password: {
      title: "Wachtwoord wijzigen",
      current: "Huidig wachtwoord",
      next: "Nieuw wachtwoord",
      confirm: "Bevestig nieuw wachtwoord",
      update: "Wachtwoord bijwerken",
      updated: "Wachtwoord bijgewerkt.",
      noUserId: "Deze sessie heeft geen gebruikers-id.",
      tooShort: "Het nieuwe wachtwoord moet minstens 8 tekens hebben.",
      mismatch: "Nieuw wachtwoord en bevestiging komen niet overeen.",
      failed: "Wachtwoord is niet gewijzigd."
    },
    delete: {
      title: "Account verwijderen",
      hint: "Typ DELETE om te bevestigen. Accountverwijdering is nog niet beschikbaar op het platform, dus er wordt geen verzoek verzonden.",
      placeholder: "DELETE",
      action: "Account verwijderen",
      unavailable: "Accountverwijdering is niet beschikbaar."
    },
    worker: {
      title: "Medewerkersprofiel",
      description: "Diensten, banen, sollicitaties en berichten — menu gefilterd op rechten.",
      navTitle: "Primaire navigatie",
      navBody: "Mobiele tabs voor deze shell: Diensten · Banen · Mijn werk · Berichten · Profiel. Items zonder bijpassende rechten zijn verborgen."
    },
    user: {
      title: "Gebruikersprofiel",
      description: "Smalle account-shell: alleen meldingen, support, instellingen en profiel.",
      navTitle: "Beperkte toegang",
      navBody: "Schakel over naar Medewerker, Organisatie of Systeembeheerder wanneer je rollen dat toestaan."
    },
    employer: {
      title: "Organisatieprofiel",
      description: "Planning, banen, uren en hiring — menu gefilterd op werkgeversrechten.",
      navTitle: "Primaire navigatie",
      navBody: "Mobiele tabs: Planning · Banen · Uren · Profiel. Org-viewers zonder urenrechten verliezen de Uren-tab."
    },
    admin: {
      title: "Systeembeheerderprofiel",
      description: "Account voor het systeembeheerderprofiel. Catalogi blijven in het admin-menu.",
      navTitle: "Catalogi",
      verification: "Verificatie",
      jobRoles: "Functierollen",
      industries: "Branches",
      skills: "Vaardigheden",
      certificates: "Certificaten",
      documentTypes: "Documenttypen"
    }
  },
  tr: {
    account: {
      title: "Hesap",
      signedIn: "Oturum açık"
    },
    password: {
      title: "Şifre değiştir",
      current: "Mevcut şifre",
      next: "Yeni şifre",
      confirm: "Yeni şifreyi onayla",
      update: "Şifreyi güncelle",
      updated: "Şifre güncellendi.",
      noUserId: "Bu oturumda kullanıcı kimliği yok.",
      tooShort: "Yeni şifre en az 8 karakter olmalı.",
      mismatch: "Yeni şifre ve onay eşleşmiyor.",
      failed: "Şifre değiştirilemedi."
    },
    delete: {
      title: "Hesabı sil",
      hint: "Onaylamak için DELETE yazın. Hesap silme platformda henüz yok; bu istek göndermez.",
      placeholder: "DELETE",
      action: "Hesabı sil",
      unavailable: "Hesap silme kullanılamıyor."
    },
    worker: {
      title: "Çalışan profili",
      description: "Vardiyalar, işler, başvurular ve mesajlar — menü izinlere göre filtrelenir.",
      navTitle: "Birincil navigasyon",
      navBody: "Bu kabuk için mobil sekmeler: Vardiyalar · İşler · Çalışmalarım · Mesajlar · Profil. Eşleşen izni olmayan öğeler gizlenir."
    },
    user: {
      title: "Kullanıcı profili",
      description: "Dar hesap kabuğu: yalnızca bildirimler, destek, ayarlar ve profil.",
      navTitle: "Sınırlı erişim",
      navBody: "Rolleriniz izin verdiğinde Çalışan, Organizasyon veya Sistem Yöneticisi kabuğuna geçin."
    },
    employer: {
      title: "Organizasyon profili",
      description: "Program, işler, saatler ve işe alım — menü işveren izinlerine göre filtrelenir.",
      navTitle: "Birincil navigasyon",
      navBody: "Mobil sekmeler: Program · İşler · Saatler · Profil. Saat izni olmayan org görüntüleyici profillerinde Saatler sekmesi kalkar."
    },
    admin: {
      title: "Sistem yöneticisi profili",
      description: "Sistem yöneticisi profili hesabı. Kataloglar yönetici menüsünde kalır.",
      navTitle: "Kataloglar",
      verification: "Doğrulama",
      jobRoles: "İş rolleri",
      industries: "Sektörler",
      skills: "Yetenekler",
      certificates: "Sertifikalar",
      documentTypes: "Belge türleri"
    }
  }
};
