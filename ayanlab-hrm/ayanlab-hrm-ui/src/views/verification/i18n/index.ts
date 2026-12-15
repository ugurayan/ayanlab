export const TEXTS = {
  en: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "Enter a valid mobile number",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "Unassigned",
      title: "Document Verification",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "Worker",
        type: "Type",
        category: "Category",
        status: "Status",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "Actions"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "Certificates",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "Address",
        driving_licence: "Driving Licence",
        ssn: "SSN",
        work_permit: "Work Permit",
        itin: "ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "Other"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "Worker",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "Documents",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  zh: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "请输入有效的手机号码",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "未分配",
      title: "文件验证",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "工人",
        type: "Type",
        category: "Category",
        status: "状态",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "行动"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "证书",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "地址",
        driving_licence: "Driving Licence",
        ssn: "社会保障号",
        work_permit: "Work Permit",
        itin: "个人信息识别号码",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "其他"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "工人",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "文件",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  hi: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "कृपया मान्य मोबाइल नंबर दर्ज करें",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "असाइन नहीं",
      title: "दस्तावेज़ सत्यापन",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "कार्यकर्ता",
        type: "Type",
        category: "Category",
        status: "स्थिति",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "कार्रवाई"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "प्रमाणपत्र",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "पता",
        driving_licence: "Driving Licence",
        ssn: "एसएसएन",
        work_permit: "Work Permit",
        itin: "आईटीआईएन",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "अन्य"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "कार्यकर्ता",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "दस्तावेज़",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  es: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "Introduce un número de móvil válido",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "Sin asignar",
      title: "Verificación de documentos",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "trabajador",
        type: "Type",
        category: "Category",
        status: "Estado",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "Comportamiento"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "Certificados",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "Dirección",
        driving_licence: "Driving Licence",
        ssn: "número de seguro social",
        work_permit: "Work Permit",
        itin: "ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "Otro"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "trabajador",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "Documentos",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  ar: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "أدخل رقم جوال صالحاً",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "غير مُعيَّن",
      title: "التحقق من الوثيقة",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "عامل",
        type: "Type",
        category: "Category",
        status: "الحالة",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "الإجراءات"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "الشهادات",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "العنوان",
        driving_licence: "Driving Licence",
        ssn: "رقم الضمان الاجتماعي",
        work_permit: "Work Permit",
        itin: "رقم ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "أخرى"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "عامل",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "المستندات",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  fr: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "Saisissez un numéro de mobile valide",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "Non attribué",
      title: "Vérification des documents",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "Ouvrier",
        type: "Type",
        category: "Category",
        status: "Statut",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "Actes"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "Certificats",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "Adresse",
        driving_licence: "Driving Licence",
        ssn: "Numéro de sécurité sociale",
        work_permit: "Work Permit",
        itin: "ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "Autre"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "Ouvrier",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "Documents",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  bn: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "একটি বৈধ মোবাইল নম্বর লিখুন",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "অনির্ধারিত",
      title: "ডকুমেন্ট ভেরিফিকেশন",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "কর্মী",
        type: "প্রকার",
        category: "Category",
        status: "স্ট্যাটাস",
        priority: "Priority",
        submittedAt: "জমা দেওয়া হয়েছে",
        actions: "কর্ম"
      },
      categories: {
        identity: "পরিচয় যাচাইকরণ",
        address: "ঠিকানার প্রমাণ",
        workEligibility: "কাজের যোগ্যতা",
        certificate: "সার্টিফিকেট",
        photo: "ছবি",
        background: "ব্যাকগ্রাউন্ড চেক"
      },
      types: {
        name_surname: "নাম এবং উপাধি",
        address: "ঠিকানা",
        driving_licence: "ড্রাইভিং লাইসেন্স",
        ssn: "এসএসএন",
        work_permit: "ওয়ার্ক পারমিট",
        itin: "আইটিআইএন",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "জন্ম সনদ",
        utility_bill: "ইউটিলিটি বিল",
        bank_statement: "ব্যাংক স্টেটমেন্ট",
        lease_contract: "লিজ চুক্তি",
        green_card: "গ্রিন কার্ড",
        tax_document: "ট্যাক্স ডকুমেন্ট",
        training_certificate: "ট্রেনিং সার্টিফিকেট",
        education_diploma: "শিক্ষা ডিপ্লোমা",
        safety_certificate: "নিরাপত্তা শংসাপত্র",
        criminal_record: "ফৌজদারি রেকর্ড",
        reference_letter: "রেফারেন্স লেটার",
        photo: "ছবি",
        other: "অন্যান্য"
      },
      statuses: {
        pending: "Pending",
        reviewing: "পর্যালোচনা করা হচ্ছে",
        accepted: "স্বীকৃত",
        rejected: "প্রত্যাখ্যাত",
        needs_attention: "মনোযোগ প্রয়োজন",
        needs_interview: "ইন্টারভিউ লাগবে"
      },
      priorities: {
        low: "কম",
        medium: "মাঝারি",
        high: "উচ্চ"
      },
      modal: {
        title: "পর্যালোচনা নথি",
        worker: "কর্মী",
        type: "প্রকার",
        category: "Category",
        submittedAt: "জমা দিয়েছেন এ",
        documents: "নথিপত্র",
        notes: "পর্যালোচনা নোট",
        notesPlaceholder: "এই যাচাইকরণ সম্পর্কে কোনো নোট যোগ করুন..."
      },
      actions: {
        accept: "গ্রহণ করুন",
        reject: "প্রত্যাখ্যান করুন",
        needsAttention: "মনোযোগ প্রয়োজন",
        needsInterview: "ইন্টারভিউ লাগবে"
      }
    }
  },
  pt: {
    mobile: {
      title: "Verificar número de celular",
      labels: {
        mobile: "Número de celular",
        code: "Código de verificação"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Enviar código de verificação",
        verify: "Verify",
        changeMobile: "Alterar número",
        resendCode: "Reenviar código",
        retry: "Tente novamente"
      },
      hints: {
        codeSent: "Enviamos um código de verificação para {mobile}",
        resendIn: "Reenviar código em {seconds} segundos"
      },
      success: {
        title: "Celular verificado!",
        message: "Seu número de celular foi verificado com sucesso."
      },
      errors: {
        invalidMobile: "Insira um número de celular válido",
        title: "Falha na verificação",
        required: "O número do celular é obrigatório",
        codeRequired: "O código de verificação é obrigatório",
        sendFailed: "Falha ao enviar o código de verificação. Por favor, tente novamente.",
        verifyFailed: "Falha ao verificar o código. Por favor, tente novamente."
      }
    },
    email: {
      title: "Verifique o endereço de e-mail",
      labels: {
        email: "Endereço de e-mail",
        code: "Código de verificação"
      },
      placeholders: {
        email: "usuário@exemplo.com",
        code: "000000"
      },
      actions: {
        sendCode: "Enviar código de verificação",
        verify: "Verify",
        changeEmail: "Alterar e-mail",
        resendCode: "Reenviar código",
        retry: "Tente novamente"
      },
      hints: {
        codeSent: "Enviamos um código de verificação para {email}",
        resendIn: "Reenviar código em {seconds} segundos"
      },
      success: {
        title: "E-mail verificado!",
        message: "Seu endereço de e-mail foi verificado com sucesso."
      },
      errors: {
        title: "Falha na verificação",
        invalidEmail: "Por favor insira um endereço de e-mail válido",
        codeRequired: "O código de verificação é obrigatório",
        sendFailed: "Falha ao enviar o código de verificação. Por favor, tente novamente.",
        verifyFailed: "Falha ao verificar o código. Por favor, tente novamente."
      }
    },
    document: {
      unassigned: "Não atribuído",
      title: "Verificação de documentos",
      subtitle: "Revise e verifique os documentos enviados",
      empty: "Nenhuma tarefa de verificação disponível.",
      table: {
        worker: "Trabalhador",
        type: "Tipo",
        category: "Categoria",
        status: "Estado",
        priority: "Prioridade",
        submittedAt: "Enviado",
        actions: "Ações"
      },
      categories: {
        identity: "Verificação de identidade",
        address: "Comprovante de endereço",
        workEligibility: "Elegibilidade para trabalho",
        certificate: "Certificados",
        photo: "Foto",
        background: "Verificação de antecedentes"
      },
      types: {
        name_surname: "Nome e Sobrenome",
        address: "Endereço",
        driving_licence: "Carta de condução",
        ssn: "SSN",
        work_permit: "Permissão de Trabalho",
        itin: "ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Certidão de Nascimento",
        utility_bill: "Conta de serviços públicos",
        bank_statement: "Extrato Bancário",
        lease_contract: "Contrato de Locação",
        green_card: "Cartão Verde",
        tax_document: "Documento Fiscal",
        training_certificate: "Certificado de treinamento",
        education_diploma: "Diploma de Educação",
        safety_certificate: "Certificado de Segurança",
        criminal_record: "Registro Criminal",
        reference_letter: "Carta de Referência",
        photo: "Foto",
        other: "Outro"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Revisão",
        accepted: "Aceito",
        rejected: "Rejeitado",
        needs_attention: "Precisa de atenção",
        needs_interview: "Precisa de Entrevista"
      },
      priorities: {
        low: "Baixo",
        medium: "Médio",
        high: "Alto"
      },
      modal: {
        title: "Revisar Documento",
        worker: "Trabalhador",
        type: "Tipo",
        category: "Categoria",
        submittedAt: "Enviado em",
        documents: "Documentos",
        notes: "Revisar Notas",
        notesPlaceholder: "Adicione notas sobre esta verificação..."
      },
      actions: {
        accept: "Aceitar",
        reject: "Rejeitar",
        needsAttention: "Precisa de atenção",
        needsInterview: "Precisa de Entrevista"
      }
    }
  },
  id: {
    mobile: {
      title: "Verifikasi Nomor Ponsel",
      labels: {
        mobile: "Nomor Ponsel",
        code: "Kode Verifikasi"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Kirim Kode Verifikasi",
        verify: "Verify",
        changeMobile: "Ganti Nomor",
        resendCode: "Kirim Ulang Kode",
        retry: "Coba Lagi"
      },
      hints: {
        codeSent: "Kami mengirimkan kode verifikasi ke {mobile}",
        resendIn: "Kirim ulang kode dalam {detik} detik"
      },
      success: {
        title: "Seluler Terverifikasi!",
        message: "Nomor ponsel Anda telah berhasil diverifikasi."
      },
      errors: {
        invalidMobile: "Masukkan nomor ponsel yang valid",
        title: "Verifikasi Gagal",
        required: "Nomor ponsel diperlukan",
        codeRequired: "Kode verifikasi diperlukan",
        sendFailed: "Gagal mengirim kode verifikasi. Silakan coba lagi.",
        verifyFailed: "Gagal memverifikasi kode. Silakan coba lagi."
      }
    },
    email: {
      title: "Verifikasi Alamat Email",
      labels: {
        email: "Alamat Email",
        code: "Kode Verifikasi"
      },
      placeholders: {
        email: "pengguna@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Kirim Kode Verifikasi",
        verify: "Verify",
        changeEmail: "Ganti Email",
        resendCode: "Kirim Ulang Kode",
        retry: "Coba Lagi"
      },
      hints: {
        codeSent: "Kami mengirimkan kode verifikasi ke {email}",
        resendIn: "Kirim ulang kode dalam {detik} detik"
      },
      success: {
        title: "Email Terverifikasi!",
        message: "Alamat email Anda telah berhasil diverifikasi."
      },
      errors: {
        title: "Verifikasi Gagal",
        invalidEmail: "Silakan masukkan alamat email yang valid",
        codeRequired: "Kode verifikasi diperlukan",
        sendFailed: "Gagal mengirim kode verifikasi. Silakan coba lagi.",
        verifyFailed: "Gagal memverifikasi kode. Silakan coba lagi."
      }
    },
    document: {
      unassigned: "Belum ditugaskan",
      title: "Verifikasi Dokumen",
      subtitle: "Tinjau dan verifikasi dokumen yang diserahkan",
      empty: "Tidak ada tugas verifikasi yang tersedia.",
      table: {
        worker: "Pekerja",
        type: "Jenis",
        category: "Kategori",
        status: "Status",
        priority: "Prioritas",
        submittedAt: "Dikirim",
        actions: "Tindakan"
      },
      categories: {
        identity: "Verifikasi Identitas",
        address: "Bukti Alamat",
        workEligibility: "Kelayakan Kerja",
        certificate: "Sertifikat",
        photo: "Foto",
        background: "Pemeriksaan Latar Belakang"
      },
      types: {
        name_surname: "Nama & Nama Belakang",
        address: "Alamat",
        driving_licence: "SIM",
        ssn: "SSN",
        work_permit: "Izin Kerja",
        itin: "ITU",
        employer_id: "ID Perusahaan",
        national_id: "National ID",
        birth_certificate: "Akta Kelahiran",
        utility_bill: "Tagihan Utilitas",
        bank_statement: "Laporan Bank",
        lease_contract: "Kontrak Sewa",
        green_card: "Kartu Hijau",
        tax_document: "Dokumen Pajak",
        training_certificate: "Sertifikat Pelatihan",
        education_diploma: "Ijazah Pendidikan",
        safety_certificate: "Sertifikat Keamanan",
        criminal_record: "Catatan Pidana",
        reference_letter: "Surat Referensi",
        photo: "Foto",
        other: "Lainnya"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Meninjau",
        accepted: "Diterima",
        rejected: "Ditolak",
        needs_attention: "Perlu Perhatian",
        needs_interview: "Perlu Wawancara"
      },
      priorities: {
        low: "Rendah",
        medium: "Sedang",
        high: "Tinggi"
      },
      modal: {
        title: "Tinjau Dokumen",
        worker: "Pekerja",
        type: "Jenis",
        category: "Kategori",
        submittedAt: "Dikirim ke",
        documents: "Dokumen",
        notes: "Tinjau Catatan",
        notesPlaceholder: "Tambahkan catatan apa pun tentang verifikasi ini..."
      },
      actions: {
        accept: "Terima",
        reject: "Tolak",
        needsAttention: "Perlu Perhatian",
        needsInterview: "Perlu Wawancara"
      }
    }
  },
  ur: {
    mobile: {
      title: "موبائل نمبر کی تصدیق کریں۔",
      labels: {
        mobile: "موبائل نمبر",
        code: "توثیقی کوڈ"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "توثیقی کوڈ بھیجیں۔",
        verify: "تصدیق کریں۔",
        changeMobile: "نمبر تبدیل کریں۔",
        resendCode: "کوڈ دوبارہ بھیجیں۔",
        retry: "دوبارہ کوشش کریں۔"
      },
      hints: {
        codeSent: "ہم نے {mobile} پر ایک تصدیقی کوڈ بھیجا",
        resendIn: "کوڈ {سیکنڈ} سیکنڈ میں دوبارہ بھیجیں۔"
      },
      success: {
        title: "موبائل تصدیق شدہ!",
        message: "آپ کے موبائل نمبر کی کامیابی سے تصدیق ہو گئی ہے۔"
      },
      errors: {
        invalidMobile: "درست موبائل نمبر درج کریں",
        title: "توثیق ناکام ہو گئی۔",
        required: "موبائل نمبر درکار ہے۔",
        codeRequired: "توثیقی کوڈ درکار ہے۔",
        sendFailed: "توثیقی کوڈ بھیجنے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔",
        verifyFailed: "کوڈ کی تصدیق کرنے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔"
      }
    },
    email: {
      title: "ای میل ایڈریس کی تصدیق کریں۔",
      labels: {
        email: "ای میل ایڈریس",
        code: "توثیقی کوڈ"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "توثیقی کوڈ بھیجیں۔",
        verify: "تصدیق کریں۔",
        changeEmail: "ای میل تبدیل کریں۔",
        resendCode: "کوڈ دوبارہ بھیجیں۔",
        retry: "دوبارہ کوشش کریں۔"
      },
      hints: {
        codeSent: "ہم نے {email} پر ایک تصدیقی کوڈ بھیجا",
        resendIn: "کوڈ {سیکنڈ} سیکنڈ میں دوبارہ بھیجیں۔"
      },
      success: {
        title: "ای میل تصدیق شدہ!",
        message: "آپ کے ای میل ایڈریس کی کامیابی سے تصدیق ہو گئی ہے۔"
      },
      errors: {
        title: "توثیق ناکام ہو گئی۔",
        invalidEmail: "براہ کرم ایک درست ای میل ایڈریس درج کریں۔",
        codeRequired: "توثیقی کوڈ درکار ہے۔",
        sendFailed: "توثیقی کوڈ بھیجنے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔",
        verifyFailed: "کوڈ کی تصدیق کرنے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔"
      }
    },
    document: {
      unassigned: "تفویض نہیں ہوا",
      title: "دستاویز کی تصدیق",
      subtitle: "جمع کرائے گئے دستاویزات کا جائزہ لیں اور ان کی تصدیق کریں۔",
      empty: "کوئی تصدیقی کام دستیاب نہیں ہے۔",
      table: {
        worker: "ورکر",
        type: "قسم",
        category: "زمرہ",
        status: "حیثیت",
        priority: "ترجیح",
        submittedAt: "جمع کرایا گیا۔",
        actions: "اعمال"
      },
      categories: {
        identity: "شناخت کی تصدیق",
        address: "ایڈریس کا ثبوت",
        workEligibility: "کام کی اہلیت",
        certificate: "سرٹیفکیٹس",
        photo: "تصویر",
        background: "پس منظر کی جانچ"
      },
      types: {
        name_surname: "نام اور کنیت",
        address: "پتہ",
        driving_licence: "ڈرائیونگ لائسنس",
        ssn: "SSN",
        work_permit: "ورک پرمٹ",
        itin: "ITIN",
        employer_id: "آجر کی شناخت",
        national_id: "National ID",
        birth_certificate: "برتھ سرٹیفکیٹ",
        utility_bill: "یوٹیلٹی بل",
        bank_statement: "بینک اسٹیٹمنٹ",
        lease_contract: "لیز کا معاہدہ",
        green_card: "گرین کارڈ",
        tax_document: "ٹیکس دستاویز",
        training_certificate: "ٹریننگ سرٹیفکیٹ",
        education_diploma: "ایجوکیشن ڈپلومہ",
        safety_certificate: "حفاظتی سرٹیفکیٹ",
        criminal_record: "مجرمانہ ریکارڈ",
        reference_letter: "حوالہ خط",
        photo: "تصویر",
        other: "دیگر"
      },
      statuses: {
        pending: "Pending",
        reviewing: "جائزہ لے رہا ہے۔",
        accepted: "قبول کر لیا گیا۔",
        rejected: "مسترد کر دیا گیا۔",
        needs_attention: "توجہ کی ضرورت ہے۔",
        needs_interview: "انٹرویو کی ضرورت ہے۔"
      },
      priorities: {
        low: "کم",
        medium: "میڈیم",
        high: "اونچی"
      },
      modal: {
        title: "جائزہ دستاویز",
        worker: "ورکر",
        type: "قسم",
        category: "زمرہ",
        submittedAt: "جمع کرایا گیا بوقت",
        documents: "دستاویزات",
        notes: "جائزہ نوٹس",
        notesPlaceholder: "اس تصدیق کے بارے میں کوئی نوٹس شامل کریں..."
      },
      actions: {
        accept: "قبول کریں۔",
        reject: "رد کریں۔",
        needsAttention: "توجہ کی ضرورت ہے۔",
        needsInterview: "انٹرویو کی ضرورت ہے۔"
      }
    }
  },
  ru: {
    mobile: {
      title: "Подтвердить номер мобильного телефона",
      labels: {
        mobile: "Номер мобильного телефона",
        code: "Проверочный код"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Отправить код подтверждения",
        verify: "Подтвердить",
        changeMobile: "Изменить номер",
        resendCode: "Отправить код повторно",
        retry: "Попробуй еще раз"
      },
      hints: {
        codeSent: "Мы отправили код подтверждения на {mobile}.",
        resendIn: "Отправьте код повторно через {секунды} секунд."
      },
      success: {
        title: "Проверено на мобильных устройствах!",
        message: "Ваш номер мобильного телефона успешно подтвержден."
      },
      errors: {
        invalidMobile: "Введите корректный номер телефона",
        title: "Проверка не удалась",
        required: "Требуется номер мобильного телефона.",
        codeRequired: "Требуется код подтверждения.",
        sendFailed: "Не удалось отправить код подтверждения. Пожалуйста, попробуйте еще раз.",
        verifyFailed: "Не удалось проверить код. Пожалуйста, попробуйте еще раз."
      }
    },
    email: {
      title: "Подтвердить адрес электронной почты",
      labels: {
        email: "Адрес электронной почты",
        code: "Проверочный код"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Отправить код подтверждения",
        verify: "Подтвердить",
        changeEmail: "Изменить адрес электронной почты",
        resendCode: "Отправить код повторно",
        retry: "Попробуй еще раз"
      },
      hints: {
        codeSent: "Мы отправили код подтверждения на {email}.",
        resendIn: "Отправьте код повторно через {секунды} секунд."
      },
      success: {
        title: "Электронная почта проверена!",
        message: "Ваш адрес электронной почты успешно подтвержден."
      },
      errors: {
        title: "Проверка не удалась",
        invalidEmail: "Пожалуйста, введите действительный адрес электронной почты.",
        codeRequired: "Требуется код подтверждения.",
        sendFailed: "Не удалось отправить код подтверждения. Пожалуйста, попробуйте еще раз.",
        verifyFailed: "Не удалось проверить код. Пожалуйста, попробуйте еще раз."
      }
    },
    document: {
      unassigned: "Не назначено",
      title: "Проверка документов",
      subtitle: "Просмотр и проверка представленных документов.",
      empty: "Нет доступных задач проверки.",
      table: {
        worker: "Рабочий",
        type: "Тип",
        category: "Категория",
        status: "Статус",
        priority: "Приоритет",
        submittedAt: "Отправлено",
        actions: "Действия"
      },
      categories: {
        identity: "Подтверждение личности",
        address: "Подтверждение адреса",
        workEligibility: "Право на работу",
        certificate: "Сертификаты",
        photo: "Фото",
        background: "Проверка анкетных данных"
      },
      types: {
        name_surname: "Имя и фамилия",
        address: "Адрес",
        driving_licence: "Водительские права",
        ssn: "ССН",
        work_permit: "Разрешение на работу",
        itin: "ИНН",
        employer_id: "Идентификатор работодателя",
        national_id: "National ID",
        birth_certificate: "Свидетельство о рождении",
        utility_bill: "Счет за коммунальные услуги",
        bank_statement: "Выписка из банка",
        lease_contract: "Договор аренды",
        green_card: "Зеленая карта",
        tax_document: "Налоговый документ",
        training_certificate: "Сертификат об обучении",
        education_diploma: "Диплом об образовании",
        safety_certificate: "Сертификат безопасности",
        criminal_record: "Уголовное дело",
        reference_letter: "Рекомендательное письмо",
        photo: "Фото",
        other: "Другое"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Обзор",
        accepted: "Принято",
        rejected: "Отклонено",
        needs_attention: "Требует внимания",
        needs_interview: "Требуется собеседование"
      },
      priorities: {
        low: "Низкий",
        medium: "Средний",
        high: "Высокая"
      },
      modal: {
        title: "Просмотр документа",
        worker: "Рабочий",
        type: "Тип",
        category: "Категория",
        submittedAt: "Отправлено в",
        documents: "Документы",
        notes: "Обзор примечаний",
        notesPlaceholder: "Добавьте примечания к этой проверке..."
      },
      actions: {
        accept: "Принять",
        reject: "Отклонить",
        needsAttention: "Требует внимания",
        needsInterview: "Требуется собеседование"
      }
    }
  },
  de: {
    mobile: {
      title: "Handynummer bestätigen",
      labels: {
        mobile: "Handynummer",
        code: "Bestätigungscode"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Bestätigungscode senden",
        verify: "Bestätigen",
        changeMobile: "Nummer ändern",
        resendCode: "Code erneut senden",
        retry: "Erneut versuchen"
      },
      hints: {
        codeSent: "Wir haben einen Bestätigungscode an {mobile} gesendet",
        resendIn: "Code erneut senden in {seconds} Sekunden"
      },
      success: {
        title: "Handynummer bestätigt!",
        message: "Ihre Handynummer wurde erfolgreich bestätigt."
      },
      errors: {
        invalidMobile: "Bitte gültige Mobilnummer eingeben",
        title: "Bestätigung fehlgeschlagen",
        required: "Handynummer ist erforderlich",
        codeRequired: "Bestätigungscode ist erforderlich",
        sendFailed: "Bestätigungscode konnte nicht gesendet werden. Bitte versuchen Sie es erneut.",
        verifyFailed: "Code konnte nicht bestätigt werden. Bitte versuchen Sie es erneut."
      }
    },
    email: {
      title: "E-Mail-Adresse bestätigen",
      labels: {
        email: "E-Mail-Adresse",
        code: "Bestätigungscode"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Bestätigungscode senden",
        verify: "Bestätigen",
        changeEmail: "E-Mail ändern",
        resendCode: "Code erneut senden",
        retry: "Erneut versuchen"
      },
      hints: {
        codeSent: "Wir haben einen Bestätigungscode an {email} gesendet",
        resendIn: "Code erneut senden in {seconds} Sekunden"
      },
      success: {
        title: "E-Mail bestätigt!",
        message: "Ihre E-Mail-Adresse wurde erfolgreich bestätigt."
      },
      errors: {
        title: "Bestätigung fehlgeschlagen",
        invalidEmail: "Bitte geben Sie eine gültige E-Mail-Adresse ein",
        codeRequired: "Bestätigungscode ist erforderlich",
        sendFailed: "Bestätigungscode konnte nicht gesendet werden. Bitte versuchen Sie es erneut.",
        verifyFailed: "Code konnte nicht bestätigt werden. Bitte versuchen Sie es erneut."
      }
    },
    document: {
      unassigned: "Nicht zugewiesen",
      title: "Dokumentenprüfung",
      subtitle: "Eingereichte Dokumente prüfen und bestätigen",
      empty: "Keine Prüfaufgaben verfügbar.",
      table: {
        worker: "Mitarbeiter",
        type: "Typ",
        category: "Kategorie",
        status: "Status",
        priority: "Priorität",
        submittedAt: "Eingereicht",
        actions: "Aktionen"
      },
      categories: {
        identity: "Identitätsprüfung",
        address: "Adressnachweis",
        workEligibility: "Arbeitserlaubnis",
        certificate: "Zertifikate",
        photo: "Foto",
        background: "Background-Check"
      },
      types: {
        name_surname: "Name & Nachname",
        address: "Adresse",
        driving_licence: "Führerschein",
        ssn: "Sozialversicherungsnummer",
        work_permit: "Arbeitsbewilligung",
        itin: "ITIN",
        employer_id: "Arbeitgeber-ID",
        national_id: "Personalausweis",
        birth_certificate: "Geburtsurkunde",
        utility_bill: "Strom-/Nebenkostenrechnung",
        bank_statement: "Kontoauszug",
        lease_contract: "Mietvertrag",
        green_card: "Aufenthaltskarte",
        tax_document: "Steuerdokument",
        training_certificate: "Schulungszertifikat",
        education_diploma: "Diplom",
        safety_certificate: "Sicherheitszertifikat",
        criminal_record: "Strafregisterauszug",
        reference_letter: "Referenzschreiben",
        photo: "Foto",
        other: "Sonstiges"
      },
      statuses: {
        pending: "Ausstehend",
        reviewing: "In Prüfung",
        accepted: "Akzeptiert",
        rejected: "Abgelehnt",
        needs_attention: "Benötigt Aufmerksamkeit",
        needs_interview: "Benötigt Interview"
      },
      priorities: {
        low: "Niedrig",
        medium: "Mittel",
        high: "Hoch"
      },
      modal: {
        title: "Dokument prüfen",
        worker: "Mitarbeiter",
        type: "Typ",
        category: "Kategorie",
        submittedAt: "Eingereicht am",
        documents: "Dokumente",
        notes: "Prüfnotizen",
        notesPlaceholder: "Notizen zu dieser Prüfung hinzufügen..."
      },
      actions: {
        accept: "Akzeptieren",
        reject: "Ablehnen",
        needsAttention: "Benötigt Aufmerksamkeit",
        needsInterview: "Benötigt Interview"
      }
    }
  },
  ja: {
    mobile: {
      title: "携帯電話番号を確認してください",
      labels: {
        mobile: "携帯電話番号",
        code: "認証コード"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "認証コードを送信",
        verify: "確認する",
        changeMobile: "番号を変更",
        resendCode: "コードを再送信",
        retry: "もう一度試してください"
      },
      hints: {
        codeSent: "確認コードを {mobile} に送信しました",
        resendIn: "{秒} 秒以内にコードを再送信します"
      },
      success: {
        title: "モバイル認証済み!",
        message: "あなたの携帯電話番号は正常に認証されました。"
      },
      errors: {
        invalidMobile: "有効な携帯番号を入力してください",
        title: "検証に失敗しました",
        required: "携帯電話番号は必須です",
        codeRequired: "認証コードが必要です",
        sendFailed: "確認コードの送信に失敗しました。もう一度試してください。",
        verifyFailed: "コードの検証に失敗しました。もう一度試してください。"
      }
    },
    email: {
      title: "メールアドレスを確認してください",
      labels: {
        email: "メールアドレス",
        code: "認証コード"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "認証コードを送信",
        verify: "確認する",
        changeEmail: "メールアドレスの変更",
        resendCode: "コードを再送信",
        retry: "もう一度試してください"
      },
      hints: {
        codeSent: "確認コードを {email} に送信しました",
        resendIn: "{秒} 秒以内にコードを再送信します"
      },
      success: {
        title: "メールアドレスが認証されました!",
        message: "あなたのメールアドレスは正常に認証されました。"
      },
      errors: {
        title: "検証に失敗しました",
        invalidEmail: "有効なメールアドレスを入力してください",
        codeRequired: "認証コードが必要です",
        sendFailed: "確認コードの送信に失敗しました。もう一度試してください。",
        verifyFailed: "コードの検証に失敗しました。もう一度試してください。"
      }
    },
    document: {
      unassigned: "未割り当て",
      title: "書類の検証",
      subtitle: "提出された書類を確認して確認します",
      empty: "利用可能な検証タスクはありません。",
      table: {
        worker: "労働者",
        type: "タイプ",
        category: "カテゴリー",
        status: "ステータス",
        priority: "優先",
        submittedAt: "送信済み",
        actions: "アクション"
      },
      categories: {
        identity: "本人確認",
        address: "住所証明",
        workEligibility: "就労資格",
        certificate: "証明書",
        photo: "写真",
        background: "身元調査"
      },
      types: {
        name_surname: "名前と姓",
        address: "住所",
        driving_licence: "運転免許証",
        ssn: "SSN",
        work_permit: "労働許可証",
        itin: "ITIN",
        employer_id: "雇用主ID",
        national_id: "National ID",
        birth_certificate: "出生証明書",
        utility_bill: "公共料金請求書",
        bank_statement: "銀行取引明細書",
        lease_contract: "賃貸借契約",
        green_card: "グリーンカード",
        tax_document: "税務書類",
        training_certificate: "トレーニング証明書",
        education_diploma: "教育卒業証書",
        safety_certificate: "安全証明書",
        criminal_record: "犯罪歴",
        reference_letter: "参照レター",
        photo: "写真",
        other: "その他"
      },
      statuses: {
        pending: "Pending",
        reviewing: "復習する",
        accepted: "承認されました",
        rejected: "拒否されました",
        needs_attention: "注意が必要です",
        needs_interview: "面接が必要です"
      },
      priorities: {
        low: "低い",
        medium: "中",
        high: "高"
      },
      modal: {
        title: "ドキュメントの確認",
        worker: "労働者",
        type: "タイプ",
        category: "カテゴリー",
        submittedAt: "提出先",
        documents: "書類",
        notes: "レビューノート",
        notesPlaceholder: "この検証に関するメモを追加します..."
      },
      actions: {
        accept: "受け入れる",
        reject: "拒否",
        needsAttention: "注意が必要です",
        needsInterview: "面接が必要です"
      }
    }
  },
  pcm: {
    mobile: {
      title: "Verify Mobile Number",
      labels: {
        mobile: "Mobile Number",
        code: "Verification Code"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeMobile: "Change Number",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {mobile}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Mobile Verified!",
        message: "Your mobile number has been successfully verified."
      },
      errors: {
        invalidMobile: "Put correct mobile number",
        title: "Verification Failed",
        required: "Mobile number is required",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    email: {
      title: "Verify Email Address",
      labels: {
        email: "Email Address",
        code: "Verification Code"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Send Verification Code",
        verify: "Verify",
        changeEmail: "Change Email",
        resendCode: "Resend Code",
        retry: "Try Again"
      },
      hints: {
        codeSent: "We sent a verification code to {email}",
        resendIn: "Resend code in {seconds} seconds"
      },
      success: {
        title: "Email Verified!",
        message: "Your email address has been successfully verified."
      },
      errors: {
        title: "Verification Failed",
        invalidEmail: "Please enter a valid email address",
        codeRequired: "Verification code is required",
        sendFailed: "Failed to send verification code. Please try again.",
        verifyFailed: "Failed to verify code. Please try again."
      }
    },
    document: {
      unassigned: "Nobody no dey assign am",
      title: "Document Verification",
      subtitle: "Review and verify submitted documents",
      empty: "No verification tasks available.",
      table: {
        worker: "Worker",
        type: "Type",
        category: "Category",
        status: "Status",
        priority: "Priority",
        submittedAt: "Submitted",
        actions: "Actions"
      },
      categories: {
        identity: "Identity Verification",
        address: "Proof of Address",
        workEligibility: "Work Eligibility",
        certificate: "Certificates",
        photo: "Photo",
        background: "Background Check"
      },
      types: {
        name_surname: "Name & Surname",
        address: "Address",
        driving_licence: "Driving Licence",
        ssn: "SSN",
        work_permit: "Work Permit",
        itin: "ITIN",
        employer_id: "Employer ID",
        national_id: "National ID",
        birth_certificate: "Birth Certificate",
        utility_bill: "Utility Bill",
        bank_statement: "Bank Statement",
        lease_contract: "Lease Contract",
        green_card: "Green Card",
        tax_document: "Tax Document",
        training_certificate: "Training Certificate",
        education_diploma: "Education Diploma",
        safety_certificate: "Safety Certificate",
        criminal_record: "Criminal Record",
        reference_letter: "Reference Letter",
        photo: "Photo",
        other: "Other"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Reviewing",
        accepted: "Accepted",
        rejected: "Rejected",
        needs_attention: "Needs Attention",
        needs_interview: "Needs Interview"
      },
      priorities: {
        low: "Low",
        medium: "Medium",
        high: "High"
      },
      modal: {
        title: "Review Document",
        worker: "Worker",
        type: "Type",
        category: "Category",
        submittedAt: "Submitted At",
        documents: "Documents",
        notes: "Review Notes",
        notesPlaceholder: "Add any notes about this verification..."
      },
      actions: {
        accept: "Accept",
        reject: "Reject",
        needsAttention: "Needs Attention",
        needsInterview: "Needs Interview"
      }
    }
  },
  mr: {
    mobile: {
      title: "मोबाईल नंबर सत्यापित करा",
      labels: {
        mobile: "मोबाइल नंबर",
        code: "सत्यापन कोड"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "पडताळणी कोड पाठवा",
        verify: "पडताळणी करा",
        changeMobile: "क्रमांक बदला",
        resendCode: "कोड पुन्हा पाठवा",
        retry: "पुन्हा प्रयत्न करा"
      },
      hints: {
        codeSent: "आम्ही {mobile} वर पडताळणी कोड पाठवला",
        resendIn: "कोड {सेकंद} सेकंदात पुन्हा पाठवा"
      },
      success: {
        title: "मोबाइल सत्यापित!",
        message: "तुमचा मोबाईल नंबर यशस्वीरित्या सत्यापित झाला आहे."
      },
      errors: {
        invalidMobile: "वैध मोबाइल नंबर टाका",
        title: "पडताळणी अयशस्वी",
        required: "मोबाईल नंबर आवश्यक आहे",
        codeRequired: "सत्यापन कोड आवश्यक आहे",
        sendFailed: "सत्यापन कोड पाठवण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.",
        verifyFailed: "कोड सत्यापित करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा."
      }
    },
    email: {
      title: "ईमेल पत्ता सत्यापित करा",
      labels: {
        email: "ईमेल पत्ता",
        code: "सत्यापन कोड"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "पडताळणी कोड पाठवा",
        verify: "पडताळणी करा",
        changeEmail: "ईमेल बदला",
        resendCode: "कोड पुन्हा पाठवा",
        retry: "पुन्हा प्रयत्न करा"
      },
      hints: {
        codeSent: "आम्ही {email} वर पडताळणी कोड पाठवला",
        resendIn: "कोड {सेकंद} सेकंदात पुन्हा पाठवा"
      },
      success: {
        title: "ईमेल सत्यापित!",
        message: "तुमचा ईमेल पत्ता यशस्वीरित्या सत्यापित केला गेला आहे."
      },
      errors: {
        title: "पडताळणी अयशस्वी",
        invalidEmail: "कृपया वैध ईमेल पत्ता प्रविष्ट करा",
        codeRequired: "सत्यापन कोड आवश्यक आहे",
        sendFailed: "सत्यापन कोड पाठवण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.",
        verifyFailed: "कोड सत्यापित करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा."
      }
    },
    document: {
      unassigned: "नियुक्त नाही",
      title: "दस्तऐवज पडताळणी",
      subtitle: "पुनरावलोकन करा आणि सबमिट केलेल्या कागदपत्रांची पडताळणी करा",
      empty: "कोणतेही सत्यापन कार्य उपलब्ध नाहीत.",
      table: {
        worker: "कामगार",
        type: "प्रकार",
        category: "श्रेणी",
        status: "स्थिती",
        priority: "प्राधान्य",
        submittedAt: "सबमिट केले",
        actions: "क्रिया"
      },
      categories: {
        identity: "ओळख पडताळणी",
        address: "पत्त्याचा पुरावा",
        workEligibility: "कामाची पात्रता",
        certificate: "प्रमाणपत्रे",
        photo: "फोटो",
        background: "पार्श्वभूमी तपासणी"
      },
      types: {
        name_surname: "नाव आणि आडनाव",
        address: "पत्ता",
        driving_licence: "ड्रायव्हिंग लायसन्स",
        ssn: "SSN",
        work_permit: "वर्क परमिट",
        itin: "ITIN",
        employer_id: "नियोक्ता आयडी",
        national_id: "National ID",
        birth_certificate: "जन्म प्रमाणपत्र",
        utility_bill: "उपयोगिता बिल",
        bank_statement: "बँक स्टेटमेंट",
        lease_contract: "लीज करार",
        green_card: "ग्रीन कार्ड",
        tax_document: "कर दस्तऐवज",
        training_certificate: "प्रशिक्षण प्रमाणपत्र",
        education_diploma: "शिक्षण डिप्लोमा",
        safety_certificate: "सुरक्षा प्रमाणपत्र",
        criminal_record: "गुन्हेगारी रेकॉर्ड",
        reference_letter: "संदर्भ पत्र",
        photo: "फोटो",
        other: "इतर"
      },
      statuses: {
        pending: "Pending",
        reviewing: "पुनरावलोकन करत आहे",
        accepted: "स्वीकृत",
        rejected: "नाकारले",
        needs_attention: "लक्ष देणे आवश्यक आहे",
        needs_interview: "मुलाखत आवश्यक आहे"
      },
      priorities: {
        low: "कमी",
        medium: "मध्यम",
        high: "उच्च"
      },
      modal: {
        title: "पुनरावलोकन दस्तऐवज",
        worker: "कामगार",
        type: "प्रकार",
        category: "श्रेणी",
        submittedAt: "येथे सबमिट केले",
        documents: "कागदपत्रे",
        notes: "पुनरावलोकन नोट्स",
        notesPlaceholder: "या पडताळणीबद्दल कोणत्याही टिपा जोडा..."
      },
      actions: {
        accept: "स्वीकार करा",
        reject: "नकार द्या",
        needsAttention: "लक्ष देणे आवश्यक आहे",
        needsInterview: "मुलाखत आवश्यक आहे"
      }
    }
  },
  vi: {
    mobile: {
      title: "Xác minh số điện thoại di động",
      labels: {
        mobile: "Số di động",
        code: "Mã xác minh"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Gửi mã xác minh",
        verify: "Xác minh",
        changeMobile: "Đổi số",
        resendCode: "Gửi lại mã",
        retry: "Thử lại"
      },
      hints: {
        codeSent: "Chúng tôi đã gửi mã xác minh tới {mobile}",
        resendIn: "Gửi lại mã sau {giây} giây"
      },
      success: {
        title: "Đã xác minh trên thiết bị di động!",
        message: "Số điện thoại di động của bạn đã được xác minh thành công."
      },
      errors: {
        invalidMobile: "Nhập số điện thoại hợp lệ",
        title: "Xác minh không thành công",
        required: "Cần có số điện thoại di động",
        codeRequired: "Cần có mã xác minh",
        sendFailed: "Không gửi được mã xác minh. Vui lòng thử lại.",
        verifyFailed: "Không thể xác minh mã. Vui lòng thử lại."
      }
    },
    email: {
      title: "Xác minh địa chỉ email",
      labels: {
        email: "Địa chỉ Email",
        code: "Mã xác minh"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Gửi mã xác minh",
        verify: "Xác minh",
        changeEmail: "Thay đổi email",
        resendCode: "Gửi lại mã",
        retry: "Thử lại"
      },
      hints: {
        codeSent: "Chúng tôi đã gửi mã xác minh tới {email}",
        resendIn: "Gửi lại mã sau {giây} giây"
      },
      success: {
        title: "Email đã được xác minh!",
        message: "Địa chỉ email của bạn đã được xác minh thành công."
      },
      errors: {
        title: "Xác minh không thành công",
        invalidEmail: "Vui lòng nhập địa chỉ email hợp lệ",
        codeRequired: "Cần có mã xác minh",
        sendFailed: "Không gửi được mã xác minh. Vui lòng thử lại.",
        verifyFailed: "Không thể xác minh mã. Vui lòng thử lại."
      }
    },
    document: {
      unassigned: "Chưa phân công",
      title: "Xác minh tài liệu",
      subtitle: "Xem xét và xác minh các tài liệu đã gửi",
      empty: "Không có nhiệm vụ xác minh nào.",
      table: {
        worker: "công nhân",
        type: "Loại",
        category: "Danh mục",
        status: "Trạng thái",
        priority: "Ưu tiên",
        submittedAt: "Đã gửi",
        actions: "hành động"
      },
      categories: {
        identity: "Xác minh danh tính",
        address: "Bằng chứng về địa chỉ",
        workEligibility: "Điều kiện làm việc",
        certificate: "Chứng chỉ",
        photo: "Ảnh",
        background: "Kiểm tra lý lịch"
      },
      types: {
        name_surname: "Họ và Tên",
        address: "Địa chỉ",
        driving_licence: "Giấy phép lái xe",
        ssn: "SSN",
        work_permit: "Giấy phép lao động",
        itin: "ITIN",
        employer_id: "ID nhà tuyển dụng",
        national_id: "National ID",
        birth_certificate: "Giấy khai sinh",
        utility_bill: "Hóa đơn điện nước",
        bank_statement: "Sao kê ngân hàng",
        lease_contract: "Hợp đồng thuê",
        green_card: "Thẻ xanh",
        tax_document: "Tài liệu thuế",
        training_certificate: "Chứng chỉ đào tạo",
        education_diploma: "Bằng tốt nghiệp",
        safety_certificate: "Giấy chứng nhận an toàn",
        criminal_record: "Lý lịch tư pháp",
        reference_letter: "Thư giới thiệu",
        photo: "Ảnh",
        other: "Khác"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Đánh giá",
        accepted: "Được chấp nhận",
        rejected: "Bị từ chối",
        needs_attention: "Cần chú ý",
        needs_interview: "Cần Phỏng vấn"
      },
      priorities: {
        low: "Thấp",
        medium: "Trung bình",
        high: "Cao"
      },
      modal: {
        title: "Xem xét tài liệu",
        worker: "công nhân",
        type: "Loại",
        category: "Danh mục",
        submittedAt: "Gửi tại",
        documents: "Tài liệu",
        notes: "Xem lại ghi chú",
        notesPlaceholder: "Thêm bất kỳ ghi chú nào về việc xác minh này..."
      },
      actions: {
        accept: "Chấp nhận",
        reject: "Từ chối",
        needsAttention: "Cần chú ý",
        needsInterview: "Cần Phỏng vấn"
      }
    }
  },
  te: {
    mobile: {
      title: "మొబైల్ నంబర్‌ని ధృవీకరించండి",
      labels: {
        mobile: "మొబైల్ నంబర్",
        code: "ధృవీకరణ కోడ్"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "ధృవీకరణ కోడ్‌ను పంపండి",
        verify: "ధృవీకరించండి",
        changeMobile: "సంఖ్యను మార్చండి",
        resendCode: "కోడ్‌ను మళ్లీ పంపండి",
        retry: "మళ్లీ ప్రయత్నించండి"
      },
      hints: {
        codeSent: "మేము {mobile}కి ధృవీకరణ కోడ్‌ని పంపాము",
        resendIn: "{సెకన్ల} సెకన్లలో కోడ్‌ను మళ్లీ పంపండి"
      },
      success: {
        title: "మొబైల్ ధృవీకరించబడింది!",
        message: "మీ మొబైల్ నంబర్ విజయవంతంగా ధృవీకరించబడింది."
      },
      errors: {
        invalidMobile: "చెల్లుబాటు అయ్యే మొబైల్ నంబర్ నమోదు చేయండి",
        title: "ధృవీకరణ విఫలమైంది",
        required: "మొబైల్ నంబర్ అవసరం",
        codeRequired: "ధృవీకరణ కోడ్ అవసరం",
        sendFailed: "ధృవీకరణ కోడ్‌ని పంపడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.",
        verifyFailed: "కోడ్‌ని ధృవీకరించడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి."
      }
    },
    email: {
      title: "ఇమెయిల్ చిరునామాను ధృవీకరించండి",
      labels: {
        email: "ఇమెయిల్ చిరునామా",
        code: "ధృవీకరణ కోడ్"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "ధృవీకరణ కోడ్‌ను పంపండి",
        verify: "ధృవీకరించండి",
        changeEmail: "ఇమెయిల్‌ని మార్చండి",
        resendCode: "కోడ్‌ను మళ్లీ పంపండి",
        retry: "మళ్లీ ప్రయత్నించండి"
      },
      hints: {
        codeSent: "మేము {email}కి ధృవీకరణ కోడ్‌ని పంపాము",
        resendIn: "{సెకన్ల} సెకన్లలో కోడ్‌ను మళ్లీ పంపండి"
      },
      success: {
        title: "ఇమెయిల్ ధృవీకరించబడింది!",
        message: "మీ ఇమెయిల్ చిరునామా విజయవంతంగా ధృవీకరించబడింది."
      },
      errors: {
        title: "ధృవీకరణ విఫలమైంది",
        invalidEmail: "దయచేసి చెల్లుబాటు అయ్యే ఇమెయిల్ చిరునామాను నమోదు చేయండి",
        codeRequired: "ధృవీకరణ కోడ్ అవసరం",
        sendFailed: "ధృవీకరణ కోడ్‌ని పంపడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.",
        verifyFailed: "కోడ్‌ని ధృవీకరించడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి."
      }
    },
    document: {
      unassigned: "కేటాయించబడలేదు",
      title: "డాక్యుమెంట్ వెరిఫికేషన్",
      subtitle: "సమర్పించబడిన పత్రాలను సమీక్షించండి మరియు ధృవీకరించండి",
      empty: "ధృవీకరణ పనులు అందుబాటులో లేవు.",
      table: {
        worker: "కార్మికుడు",
        type: "రకం",
        category: "వర్గం",
        status: "స్థితి",
        priority: "ప్రాధాన్యత",
        submittedAt: "సమర్పించబడింది",
        actions: "చర్యలు"
      },
      categories: {
        identity: "గుర్తింపు ధృవీకరణ",
        address: "చిరునామా రుజువు",
        workEligibility: "పని అర్హత",
        certificate: "సర్టిఫికెట్లు",
        photo: "ఫోటో",
        background: "నేపథ్య తనిఖీ"
      },
      types: {
        name_surname: "పేరు & ఇంటిపేరు",
        address: "చిరునామా",
        driving_licence: "డ్రైవింగ్ లైసెన్స్",
        ssn: "SSN",
        work_permit: "వర్క్ పర్మిట్",
        itin: "ITIN",
        employer_id: "యజమాని ID",
        national_id: "National ID",
        birth_certificate: "జనన ధృవీకరణ పత్రం",
        utility_bill: "యుటిలిటీ బిల్లు",
        bank_statement: "బ్యాంక్ స్టేట్‌మెంట్",
        lease_contract: "లీజు ఒప్పందం",
        green_card: "గ్రీన్ కార్డ్",
        tax_document: "పన్ను పత్రం",
        training_certificate: "శిక్షణ సర్టిఫికేట్",
        education_diploma: "ఎడ్యుకేషన్ డిప్లొమా",
        safety_certificate: "సేఫ్టీ సర్టిఫికేట్",
        criminal_record: "క్రిమినల్ రికార్డ్",
        reference_letter: "సూచన లేఖ",
        photo: "ఫోటో",
        other: "ఇతర"
      },
      statuses: {
        pending: "Pending",
        reviewing: "సమీక్షిస్తోంది",
        accepted: "అంగీకరించబడింది",
        rejected: "తిరస్కరించబడింది",
        needs_attention: "శ్రద్ధ అవసరం",
        needs_interview: "ఇంటర్వ్యూ అవసరం"
      },
      priorities: {
        low: "తక్కువ",
        medium: "మీడియం",
        high: "ఎక్కువ"
      },
      modal: {
        title: "రివ్యూ డాక్యుమెంట్",
        worker: "కార్మికుడు",
        type: "రకం",
        category: "వర్గం",
        submittedAt: "లో సమర్పించబడింది",
        documents: "పత్రాలు",
        notes: "రివ్యూ నోట్స్",
        notesPlaceholder: "ఈ ధృవీకరణ గురించి ఏవైనా గమనికలను జోడించండి..."
      },
      actions: {
        accept: "అంగీకరించు",
        reject: "తిరస్కరించు",
        needsAttention: "శ్రద్ధ అవసరం",
        needsInterview: "ఇంటర్వ్యూ అవసరం"
      }
    }
  },
  sw: {
    mobile: {
      title: "Thibitisha Nambari ya Simu ya Mkononi",
      labels: {
        mobile: "Nambari ya Simu",
        code: "Nambari ya Uthibitishaji"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Tuma Nambari ya Uthibitishaji",
        verify: "Thibitisha",
        changeMobile: "Badilisha Nambari",
        resendCode: "Tuma tena Msimbo",
        retry: "Jaribu Tena"
      },
      hints: {
        codeSent: "Tulituma nambari ya kuthibitisha kwa {mobile}",
        resendIn: "Tuma tena nambari ya kuthibitisha baada ya sekunde {seconds}"
      },
      success: {
        title: "Rununu Imethibitishwa!",
        message: "Nambari yako ya simu imethibitishwa."
      },
      errors: {
        invalidMobile: "Weka nambari halali ya simu",
        title: "Uthibitishaji Umeshindwa",
        required: "Nambari ya simu inahitajika",
        codeRequired: "Msimbo wa uthibitishaji unahitajika",
        sendFailed: "Imeshindwa kutuma nambari ya kuthibitisha. Tafadhali jaribu tena.",
        verifyFailed: "Imeshindwa kuthibitisha msimbo. Tafadhali jaribu tena."
      }
    },
    email: {
      title: "Thibitisha Anwani ya Barua pepe",
      labels: {
        email: "Anwani ya Barua pepe",
        code: "Nambari ya Uthibitishaji"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Tuma Nambari ya Uthibitishaji",
        verify: "Thibitisha",
        changeEmail: "Badilisha Barua pepe",
        resendCode: "Tuma tena Msimbo",
        retry: "Jaribu Tena"
      },
      hints: {
        codeSent: "Tulituma nambari ya kuthibitisha kwa {email}",
        resendIn: "Tuma tena nambari ya kuthibitisha baada ya sekunde {seconds}"
      },
      success: {
        title: "Barua pepe Imethibitishwa!",
        message: "Anwani yako ya barua pepe imethibitishwa."
      },
      errors: {
        title: "Uthibitishaji Umeshindwa",
        invalidEmail: "Tafadhali weka barua pepe halali",
        codeRequired: "Msimbo wa uthibitishaji unahitajika",
        sendFailed: "Imeshindwa kutuma nambari ya kuthibitisha. Tafadhali jaribu tena.",
        verifyFailed: "Imeshindwa kuthibitisha msimbo. Tafadhali jaribu tena."
      }
    },
    document: {
      unassigned: "Haijapewa",
      title: "Uthibitishaji wa Hati",
      subtitle: "Kagua na uthibitishe hati zilizowasilishwa",
      empty: "Hakuna kazi za uthibitishaji zinazopatikana.",
      table: {
        worker: "Mfanyakazi",
        type: "Aina",
        category: "Kitengo",
        status: "Hali",
        priority: "Kipaumbele",
        submittedAt: "Imewasilishwa",
        actions: "Vitendo"
      },
      categories: {
        identity: "Uthibitishaji wa Kitambulisho",
        address: "Uthibitisho wa Anwani",
        workEligibility: "Kustahiki Kazini",
        certificate: "Vyeti",
        photo: "Picha",
        background: "Kagua Usuli"
      },
      types: {
        name_surname: "Jina na Jina",
        address: "Anwani",
        driving_licence: "Leseni ya Kuendesha gari",
        ssn: "SSN",
        work_permit: "Kibali cha Kazi",
        itin: "ITIN",
        employer_id: "Kitambulisho cha mwajiri",
        national_id: "National ID",
        birth_certificate: "Cheti cha Kuzaliwa",
        utility_bill: "Bili ya Huduma",
        bank_statement: "Taarifa ya Benki",
        lease_contract: "Mkataba wa Kukodisha",
        green_card: "Kadi ya Kijani",
        tax_document: "Hati ya Kodi",
        training_certificate: "Cheti cha Mafunzo",
        education_diploma: "Diploma ya Elimu",
        safety_certificate: "Cheti cha Usalama",
        criminal_record: "Rekodi ya Jinai",
        reference_letter: "Barua ya Marejeleo",
        photo: "Picha",
        other: "Nyingine"
      },
      statuses: {
        pending: "Pending",
        reviewing: "Kukagua",
        accepted: "Imekubaliwa",
        rejected: "Imekataliwa",
        needs_attention: "Inahitaji Umakini",
        needs_interview: "Inahitaji Mahojiano"
      },
      priorities: {
        low: "Chini",
        medium: "Wastani",
        high: "Juu"
      },
      modal: {
        title: "Kagua Hati",
        worker: "Mfanyakazi",
        type: "Aina",
        category: "Kitengo",
        submittedAt: "Imewasilishwa Katika",
        documents: "Nyaraka",
        notes: "Kagua Vidokezo",
        notesPlaceholder: "Ongeza vidokezo vyovyote kuhusu uthibitishaji huu..."
      },
      actions: {
        accept: "Kubali",
        reject: "Kataa",
        needsAttention: "Inahitaji Umakini",
        needsInterview: "Inahitaji Mahojiano"
      }
    }
  },
  ha: {
    mobile: {
      title: "Tabbatar da Lambar Waya",
      labels: {
        mobile: "wa Lambar Waya\nLambar Tabbatarwa",
        code: "Lambar tabbaci"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Aika Lambar Tabbatarwa\n11 Canjin Lamba\n⟦12",
        verify: "Tabbatarwa",
        changeMobile: "Canja Lamba",
        resendCode: "Sake aika lamba",
        retry: "Sake Gwada"
      },
      hints: {
        codeSent: "Mun aika da lambar tantancewa zuwa {mobile}",
        resendIn: "Sake aika lamba a cikin daƙiƙa guda"
      },
      success: {
        title: "Tabbatar Wayar hannu!",
        message: "An yi nasarar tantance lambar wayar ku."
      },
      errors: {
        invalidMobile: "Shigar da ingantacciyar lambar waya",
        title: "Tabbaci ya kasa\nAna buƙatar lambar wayar hannu ⟦19\nAna buƙatar lambar tabbatarwa ⟦20",
        required: "Ana buƙatar lambar wayar hannu",
        codeRequired: "Ana buƙatar lambar tabbatarwa",
        sendFailed: "An kasa aika lambar tantancewa. Da fatan za a sake gwadawa.",
        verifyFailed: "An kasa tabbatar da lamba. Da fatan za a sake gwadawa."
      }
    },
    email: {
      title: "Tabbatar da Adireshin Imel\nAdireshin Imel ⟦24",
      labels: {
        email: "Adireshin i-mel",
        code: "Lambar tabbaci"
      },
      placeholders: {
        email: "user@example.com\n⟦1 Canza Imel",
        code: "000000"
      },
      actions: {
        sendCode: "Aika Lambar Tabbatarwa\n11 Canjin Lamba\n⟦12",
        verify: "Tabbatarwa",
        changeEmail: "Canza Imel",
        resendCode: "Sake aika lamba",
        retry: "Sake Gwada"
      },
      hints: {
        codeSent: "Mun aika da lambar tantancewa zuwa {email}",
        resendIn: "Sake aika lamba a cikin daƙiƙa guda"
      },
      success: {
        title: "Tabbatar Imel!",
        message: "An yi nasarar tantance adireshin imel ɗin ku."
      },
      errors: {
        title: "Tabbaci ya kasa\nAna buƙatar lambar wayar hannu ⟦19\nAna buƙatar lambar tabbatarwa ⟦20",
        invalidEmail: "Da fatan za a shigar da ingantaccen adireshin imel",
        codeRequired: "Ana buƙatar lambar tabbatarwa",
        sendFailed: "An kasa aika lambar tantancewa. Da fatan za a sake gwadawa.",
        verifyFailed: "An kasa tabbatar da lamba. Da fatan za a sake gwadawa."
      }
    },
    document: {
      unassigned: "Ba a sanya ba",
      title: "Tabbatar da Takardu",
      subtitle: "Bita da tabbatar da takaddun da aka ƙaddamar",
      empty: "Babu ayyukan tabbatarwa.",
      table: {
        worker: "Ma'aikaci",
        type: "Nau'i",
        category: "Kashi",
        status: "Matsayi",
        priority: "Pari\n⟦11",
        submittedAt: "An ƙaddamar",
        actions: "Ayyuka"
      },
      categories: {
        identity: "Tabbatar da Mutum",
        address: "Tabbacin Adireshi",
        workEligibility: "Cancantar Aiki\n⟦13 Hotuna",
        certificate: "Takaddun shaida",
        photo: "Hoto",
        background: "Tambaya Baya"
      },
      types: {
        name_surname: "Suna & Sunan mahaifi",
        address: "Adireshi",
        driving_licence: "Lasin Tuki",
        ssn: "SSN",
        work_permit: "Izin Aiki",
        itin: "ITIN",
        employer_id: "ID na mai aiki",
        national_id: "National ID",
        birth_certificate: "Takardar Haihuwa",
        utility_bill: "wa Kudirin Amfani",
        bank_statement: "Bayanin Banki",
        lease_contract: "wa Kwangilar Hayar",
        green_card: "Green Card",
        tax_document: "Takardar Haraji",
        training_certificate: "Takardar horarwa",
        education_diploma: "Diploma na Ilimi",
        safety_certificate: "Takaddar Tsaro",
        criminal_record: "Takardun Laifuka",
        reference_letter: "wasikar Magana",
        photo: "Hoto",
        other: "Sauran"
      },
      statuses: {
        pending: "Ana jiran",
        reviewing: "Bita",
        accepted: "Karba",
        rejected: "An ƙi",
        needs_attention: "Tana Bukatar Hankali",
        needs_interview: "Bukatar Hira"
      },
      priorities: {
        low: "Ƙasa",
        medium: "Matsakaici",
        high: "Mai girma"
      },
      modal: {
        title: "Takardar Bita\nAn ƙaddamar da ⟦13",
        worker: "Ma'aikaci",
        type: "Nau'i",
        category: "Kashi",
        submittedAt: "An ƙaddamar da A",
        documents: "Takardu",
        notes: "Bita Bayanan kula",
        notesPlaceholder: "Ƙara kowane bayanin kula game da wannan tabbacin..."
      },
      actions: {
        accept: "Karba\n⟦17",
        reject: "Ƙi",
        needsAttention: "Tana Bukatar Hankali",
        needsInterview: "Bukatar Hira"
      }
    }
  },
  it: {
    mobile: {
      title: "Verifica numero di cellulare",
      labels: {
        mobile: "Numero di cellulare",
        code: "Codice di verifica"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Invia codice di verifica",
        verify: "Verifica",
        changeMobile: "Cambia numero",
        resendCode: "Invia nuovamente il codice",
        retry: "Riprova"
      },
      hints: {
        codeSent: "Abbiamo inviato un codice di verifica a {mobile}",
        resendIn: "Invia nuovamente il codice tra {secondi} secondi"
      },
      success: {
        title: "Mobile verificato!",
        message: "Il tuo numero di cellulare è stato verificato con successo."
      },
      errors: {
        invalidMobile: "Inserisci un numero di cellulare valido",
        title: "Verifica non riuscita",
        required: "È richiesto il numero di cellulare",
        codeRequired: "È richiesto il codice di verifica",
        sendFailed: "Impossibile inviare il codice di verifica. Per favore riprova.",
        verifyFailed: "Impossibile verificare il codice. Per favore riprova."
      }
    },
    email: {
      title: "Verifica indirizzo e-mail",
      labels: {
        email: "Indirizzo e-mail",
        code: "Codice di verifica"
      },
      placeholders: {
        email: "utente@esempio.com",
        code: "000000"
      },
      actions: {
        sendCode: "Invia codice di verifica",
        verify: "Verifica",
        changeEmail: "Cambia e-mail",
        resendCode: "Invia nuovamente il codice",
        retry: "Riprova"
      },
      hints: {
        codeSent: "Abbiamo inviato un codice di verifica a {email}",
        resendIn: "Invia nuovamente il codice tra {secondi} secondi"
      },
      success: {
        title: "Email verificata!",
        message: "Il tuo indirizzo email è stato verificato con successo."
      },
      errors: {
        title: "Verifica non riuscita",
        invalidEmail: "Inserisci un indirizzo email valido",
        codeRequired: "È richiesto il codice di verifica",
        sendFailed: "Impossibile inviare il codice di verifica. Per favore riprova.",
        verifyFailed: "Impossibile verificare il codice. Per favore riprova."
      }
    },
    document: {
      unassigned: "Non assegnato",
      title: "Verifica del documento",
      subtitle: "Esamina e verifica i documenti presentati",
      empty: "Nessuna attività di verifica disponibile.",
      table: {
        worker: "Lavoratore",
        type: "Digita",
        category: "Categoria",
        status: "Stato",
        priority: "Priorità",
        submittedAt: "Inviato",
        actions: "Azioni"
      },
      categories: {
        identity: "Verifica dell'identità",
        address: "Prova di indirizzo",
        workEligibility: "Idoneità al lavoro",
        certificate: "Certificati",
        photo: "Foto",
        background: "Verifica dei precedenti"
      },
      types: {
        name_surname: "Nome e Cognome",
        address: "Address",
        driving_licence: "Patente di guida",
        ssn: "SSN",
        work_permit: "Permesso di lavoro",
        itin: "ITIN",
        employer_id: "ID del datore di lavoro",
        national_id: "National ID",
        birth_certificate: "Certificato di nascita",
        utility_bill: "Bolletta delle utenze",
        bank_statement: "Estratto conto",
        lease_contract: "Contratto di locazione",
        green_card: "Carta Verde",
        tax_document: "Documento fiscale",
        training_certificate: "Certificato di formazione",
        education_diploma: "Diploma di studi",
        safety_certificate: "Certificato di sicurezza",
        criminal_record: "Presentazione giudiziale",
        reference_letter: "Lettera di referenza",
        photo: "Foto",
        other: "Other"
      },
      statuses: {
        pending: "In sospeso",
        reviewing: "Revisione",
        accepted: "Accettato",
        rejected: "Rifiutato",
        needs_attention: "Ha bisogno di attenzione",
        needs_interview: "Necessita di colloquio"
      },
      priorities: {
        low: "Basso",
        medium: "Medio",
        high: "Alto"
      },
      modal: {
        title: "Rivedi documento",
        worker: "Lavoratore",
        type: "Digita",
        category: "Categoria",
        submittedAt: "Inviato a",
        documents: "Documenti",
        notes: "Note di revisione",
        notesPlaceholder: "Aggiungi eventuali note su questa verifica..."
      },
      actions: {
        accept: "Accetta",
        reject: "Rifiuta",
        needsAttention: "Ha bisogno di attenzione",
        needsInterview: "Necessita di colloquio"
      }
    }
  },
  pl: {
    mobile: {
      title: "Zweryfikuj numer telefonu komórkowego",
      labels: {
        mobile: "Numer telefonu komórkowego",
        code: "Kod weryfikacyjny"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Wyślij kod weryfikacyjny",
        verify: "Zweryfikuj",
        changeMobile: "Zmień numer",
        resendCode: "Wyślij ponownie kod",
        retry: "Spróbuj ponownie"
      },
      hints: {
        codeSent: "Wysłaliśmy kod weryfikacyjny na adres {mobile}",
        resendIn: "Wyślij ponownie kod za {sekundy} sekund"
      },
      success: {
        title: "Zweryfikowano na urządzeniu mobilnym!",
        message: "Twój numer telefonu komórkowego został pomyślnie zweryfikowany."
      },
      errors: {
        invalidMobile: "Podaj prawidłowy numer telefonu",
        title: "Weryfikacja nie powiodła się",
        required: "Wymagany jest numer telefonu komórkowego",
        codeRequired: "Wymagany jest kod weryfikacyjny",
        sendFailed: "Nie udało się wysłać kodu weryfikacyjnego. Spróbuj ponownie.",
        verifyFailed: "Nie udało się zweryfikować kodu. Spróbuj ponownie."
      }
    },
    email: {
      title: "Zweryfikuj adres e-mail",
      labels: {
        email: "Adres e-mail",
        code: "Kod weryfikacyjny"
      },
      placeholders: {
        email: "użytkownik@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Wyślij kod weryfikacyjny",
        verify: "Zweryfikuj",
        changeEmail: "Zmień adres e-mail",
        resendCode: "Wyślij ponownie kod",
        retry: "Spróbuj ponownie"
      },
      hints: {
        codeSent: "Wysłaliśmy kod weryfikacyjny na adres {email}",
        resendIn: "Wyślij ponownie kod za {sekundy} sekund"
      },
      success: {
        title: "E-mail zweryfikowany!",
        message: "Twój adres e-mail został pomyślnie zweryfikowany."
      },
      errors: {
        title: "Weryfikacja nie powiodła się",
        invalidEmail: "Wprowadź poprawny adres e-mail",
        codeRequired: "Wymagany jest kod weryfikacyjny",
        sendFailed: "Nie udało się wysłać kodu weryfikacyjnego. Spróbuj ponownie.",
        verifyFailed: "Nie udało się zweryfikować kodu. Spróbuj ponownie."
      }
    },
    document: {
      unassigned: "Nieprzypisane",
      title: "Weryfikacja dokumentu",
      subtitle: "Przejrzyj i zweryfikuj przesłane dokumenty",
      empty: "Brak dostępnych zadań weryfikacyjnych.",
      table: {
        worker: "Pracownik",
        type: "Wpisz",
        category: "Kategoria",
        status: "Stan",
        priority: "Priorytet",
        submittedAt: "Przesłano",
        actions: "Działania"
      },
      categories: {
        identity: "Weryfikacja tożsamości",
        address: "Potwierdzenie adresu",
        workEligibility: "Kwalifikacja do pracy",
        certificate: "Certyfikaty",
        photo: "Fot",
        background: "Sprawdzanie przeszłości"
      },
      types: {
        name_surname: "Imię i nazwisko",
        address: "Address",
        driving_licence: "Prawo jazdy",
        ssn: "SSN",
        work_permit: "Pozwolenie na pracę",
        itin: "ITIN",
        employer_id: "Identyfikator pracodawcy",
        national_id: "National ID",
        birth_certificate: "Akt urodzenia",
        utility_bill: "Rachunek za media",
        bank_statement: "Wyciąg bankowy",
        lease_contract: "Umowa najmu",
        green_card: "Zielona Karta",
        tax_document: "Dokument podatkowy",
        training_certificate: "Certyfikat szkolenia",
        education_diploma: "Dyplom Edukacji",
        safety_certificate: "Certyfikat bezpieczeństwa",
        criminal_record: "Rejestr karny",
        reference_letter: "List referencyjny",
        photo: "Fot",
        other: "Other"
      },
      statuses: {
        pending: "Oczekujące",
        reviewing: "Recenzja",
        accepted: "Zaakceptowano",
        rejected: "Odrzucony",
        needs_attention: "Wymaga uwagi",
        needs_interview: "Potrzebuje rozmowy kwalifikacyjnej"
      },
      priorities: {
        low: "Niski",
        medium: "Średni",
        high: "Wysoki"
      },
      modal: {
        title: "Dokument przeglądu",
        worker: "Pracownik",
        type: "Wpisz",
        category: "Kategoria",
        submittedAt: "Przesłano o godz",
        documents: "Dokumenty",
        notes: "Przejrzyj notatki",
        notesPlaceholder: "Dodaj notatki na temat tej weryfikacji..."
      },
      actions: {
        accept: "Zaakceptuj",
        reject: "Odrzuć",
        needsAttention: "Wymaga uwagi",
        needsInterview: "Potrzebuje rozmowy kwalifikacyjnej"
      }
    }
  },
  uk: {
    mobile: {
      title: "Підтвердьте номер мобільного телефону",
      labels: {
        mobile: "Номер мобільного телефону",
        code: "Код підтвердження"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Надіслати код підтвердження",
        verify: "Підтвердити",
        changeMobile: "Змінити номер",
        resendCode: "Повторно надіслати код",
        retry: "Спробуйте ще раз"
      },
      hints: {
        codeSent: "Ми надіслали код підтвердження на {mobile}",
        resendIn: "Повторно надішліть код через {seconds} секунд"
      },
      success: {
        title: "Мобільний перевірений!",
        message: "Ваш номер мобільного телефону успішно перевірено."
      },
      errors: {
        invalidMobile: "Введіть дійсний номер телефону",
        title: "Помилка перевірки",
        required: "Потрібен номер мобільного телефону",
        codeRequired: "Потрібен код підтвердження",
        sendFailed: "Не вдалося надіслати код підтвердження. Спробуйте ще раз.",
        verifyFailed: "Не вдалося перевірити код. Спробуйте ще раз."
      }
    },
    email: {
      title: "Підтвердьте адресу електронної пошти",
      labels: {
        email: "Адреса електронної пошти",
        code: "Код підтвердження"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Надіслати код підтвердження",
        verify: "Підтвердити",
        changeEmail: "Змінити електронну адресу",
        resendCode: "Повторно надіслати код",
        retry: "Спробуйте ще раз"
      },
      hints: {
        codeSent: "Ми надіслали код підтвердження на адресу {email}",
        resendIn: "Повторно надішліть код через {seconds} секунд"
      },
      success: {
        title: "Електронна адреса перевірена!",
        message: "Вашу електронну адресу успішно перевірено."
      },
      errors: {
        title: "Помилка перевірки",
        invalidEmail: "Будь ласка, введіть дійсну адресу електронної пошти",
        codeRequired: "Потрібен код підтвердження",
        sendFailed: "Не вдалося надіслати код підтвердження. Спробуйте ще раз.",
        verifyFailed: "Не вдалося перевірити код. Спробуйте ще раз."
      }
    },
    document: {
      unassigned: "Не призначено",
      title: "Перевірка документів",
      subtitle: "Перегляньте та перевірте подані документи",
      empty: "Немає завдань перевірки.",
      table: {
        worker: "робітник",
        type: "Тип",
        category: "Категорія",
        status: "Статус",
        priority: "Пріоритет",
        submittedAt: "Подано",
        actions: "Дії"
      },
      categories: {
        identity: "Підтвердження особи",
        address: "Підтвердження адреси",
        workEligibility: "Придатність до роботи",
        certificate: "Сертифікати",
        photo: "Фото",
        background: "Перевірка даних"
      },
      types: {
        name_surname: "Ім'я та прізвище",
        address: "Address",
        driving_licence: "Водійські права",
        ssn: "SSN",
        work_permit: "Дозвіл на роботу",
        itin: "ITIN",
        employer_id: "Ідентифікатор роботодавця",
        national_id: "National ID",
        birth_certificate: "Свідоцтво про народження",
        utility_bill: "Рахунок за комунальні послуги",
        bank_statement: "Виписка з банківського рахунку",
        lease_contract: "Договір оренди",
        green_card: "Зелена карта",
        tax_document: "Податковий документ",
        training_certificate: "Сертифікат про навчання",
        education_diploma: "Диплом про освіту",
        safety_certificate: "Сертифікат безпеки",
        criminal_record: "Судимість",
        reference_letter: "Довідковий лист",
        photo: "Фото",
        other: "Other"
      },
      statuses: {
        pending: "В очікуванні",
        reviewing: "Рецензування",
        accepted: "Прийнято",
        rejected: "Відхилено",
        needs_attention: "Потребує уваги",
        needs_interview: "Потрібна співбесіда"
      },
      priorities: {
        low: "Низький",
        medium: "Середній",
        high: "Високий"
      },
      modal: {
        title: "Переглянути документ",
        worker: "робітник",
        type: "Тип",
        category: "Категорія",
        submittedAt: "Подано о",
        documents: "Документи",
        notes: "Примітки до перегляду",
        notesPlaceholder: "Додайте будь-які примітки щодо цієї перевірки..."
      },
      actions: {
        accept: "Прийняти",
        reject: "Відхилити",
        needsAttention: "Потребує уваги",
        needsInterview: "Потрібна співбесіда"
      }
    }
  },
  ro: {
    mobile: {
      title: "Verificați numărul de telefon mobil",
      labels: {
        mobile: "Număr de mobil",
        code: "Cod de verificare"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Trimite codul de verificare",
        verify: "Verificați",
        changeMobile: "Schimbați numărul",
        resendCode: "Retrimiteți codul",
        retry: "Încercați din nou"
      },
      hints: {
        codeSent: "Am trimis un cod de verificare către {mobile}",
        resendIn: "Retrimiteți codul în {secunde} secunde"
      },
      success: {
        title: "Mobil verificat!",
        message: "Numărul dvs. de mobil a fost verificat cu succes."
      },
      errors: {
        invalidMobile: "Introduceți un număr de telefon valid",
        title: "Verificarea eșuată",
        required: "Numărul de mobil este necesar",
        codeRequired: "Codul de verificare este necesar",
        sendFailed: "Trimiterea codului de verificare a eșuat. Vă rugăm să încercați din nou.",
        verifyFailed: "Nu s-a putut verifica codul. Vă rugăm să încercați din nou."
      }
    },
    email: {
      title: "Verificați adresa de e-mail",
      labels: {
        email: "Adresă de e-mail",
        code: "Cod de verificare"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Trimite codul de verificare",
        verify: "Verificați",
        changeEmail: "Schimbați e-mailul",
        resendCode: "Retrimiteți codul",
        retry: "Încercați din nou"
      },
      hints: {
        codeSent: "Am trimis un cod de verificare la {email}",
        resendIn: "Retrimiteți codul în {secunde} secunde"
      },
      success: {
        title: "E-mail verificat!",
        message: "Adresa ta de e-mail a fost verificată cu succes."
      },
      errors: {
        title: "Verificarea eșuată",
        invalidEmail: "Vă rugăm să introduceți o adresă de e-mail validă",
        codeRequired: "Codul de verificare este necesar",
        sendFailed: "Trimiterea codului de verificare a eșuat. Vă rugăm să încercați din nou.",
        verifyFailed: "Nu s-a putut verifica codul. Vă rugăm să încercați din nou."
      }
    },
    document: {
      unassigned: "Neatribuit",
      title: "Verificarea documentelor",
      subtitle: "Examinați și verificați documentele trimise",
      empty: "Nu sunt disponibile sarcini de verificare.",
      table: {
        worker: "Muncitor",
        type: "Type",
        category: "Categorie",
        status: "Stare",
        priority: "Prioritate",
        submittedAt: "Trimis",
        actions: "Acțiuni"
      },
      categories: {
        identity: "Verificarea identității",
        address: "Dovada adresei",
        workEligibility: "Eligibilitate pentru muncă",
        certificate: "Certificate",
        photo: "Fotografie",
        background: "Verificarea fundalului"
      },
      types: {
        name_surname: "Nume și prenume",
        address: "Address",
        driving_licence: "Permis de conducere",
        ssn: "SSN",
        work_permit: "Permis de muncă",
        itin: "ITIN",
        employer_id: "ID de angajator",
        national_id: "National ID",
        birth_certificate: "Certificat de naștere",
        utility_bill: "Factură de utilități",
        bank_statement: "Extras de cont bancar",
        lease_contract: "Contract de închiriere",
        green_card: "Cartea Verde",
        tax_document: "Document fiscal",
        training_certificate: "Certificat de pregătire",
        education_diploma: "Diplomă de studii",
        safety_certificate: "Certificat de siguranță",
        criminal_record: "Cazier judiciar",
        reference_letter: "Scrisoare de referință",
        photo: "Fotografie",
        other: "Other"
      },
      statuses: {
        pending: "În așteptare",
        reviewing: "Revizuire",
        accepted: "Acceptat",
        rejected: "Respins",
        needs_attention: "Necesită atenție",
        needs_interview: "Necesită interviu"
      },
      priorities: {
        low: "Scăzut",
        medium: "Mediu",
        high: "Ridicat"
      },
      modal: {
        title: "Revizuiți documentul",
        worker: "Muncitor",
        type: "Type",
        category: "Categorie",
        submittedAt: "Trisat la",
        documents: "Documente",
        notes: "Revizuiți notele",
        notesPlaceholder: "Adăugați orice notă despre această verificare..."
      },
      actions: {
        accept: "Accept",
        reject: "Respinge",
        needsAttention: "Necesită atenție",
        needsInterview: "Necesită interviu"
      }
    }
  },
  nl: {
    mobile: {
      title: "Verifieer mobiel nummer",
      labels: {
        mobile: "Mobiel nummer",
        code: "Verificatiecode"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Verificatiecode verzenden",
        verify: "Verifiëren",
        changeMobile: "Nummer wijzigen",
        resendCode: "Code opnieuw verzenden",
        retry: "Probeer het opnieuw"
      },
      hints: {
        codeSent: "We hebben een verificatiecode verzonden naar {mobile}",
        resendIn: "Verstuur code opnieuw over {seconden} seconden"
      },
      success: {
        title: "Mobiel geverifieerd!",
        message: "Je mobiele nummer is succesvol geverifieerd."
      },
      errors: {
        invalidMobile: "Voer een geldig mobielnummer in",
        title: "Verificatie mislukt",
        required: "Mobiel nummer is vereist",
        codeRequired: "Verificatiecode is vereist",
        sendFailed: "Kan de verificatiecode niet verzenden. Probeer het opnieuw.",
        verifyFailed: "Kan de code niet verifiëren. Probeer het opnieuw."
      }
    },
    email: {
      title: "E-mailadres verifiëren",
      labels: {
        email: "E-mailadres",
        code: "Verificatiecode"
      },
      placeholders: {
        email: "gebruiker@voorbeeld.com",
        code: "000000"
      },
      actions: {
        sendCode: "Verificatiecode verzenden",
        verify: "Verifiëren",
        changeEmail: "E-mailadres wijzigen",
        resendCode: "Code opnieuw verzenden",
        retry: "Probeer het opnieuw"
      },
      hints: {
        codeSent: "We hebben een verificatiecode verzonden naar {email}",
        resendIn: "Verstuur code opnieuw over {seconden} seconden"
      },
      success: {
        title: "E-mail geverifieerd!",
        message: "Je e-mailadres is succesvol geverifieerd."
      },
      errors: {
        title: "Verificatie mislukt",
        invalidEmail: "Voer een geldig e-mailadres in",
        codeRequired: "Verificatiecode is vereist",
        sendFailed: "Kan de verificatiecode niet verzenden. Probeer het opnieuw.",
        verifyFailed: "Kan de code niet verifiëren. Probeer het opnieuw."
      }
    },
    document: {
      unassigned: "Niet toegewezen",
      title: "Documentverificatie",
      subtitle: "Bekijk en verifieer ingediende documenten",
      empty: "Geen verificatietaken beschikbaar.",
      table: {
        worker: "Werknemer",
        type: "Typ",
        category: "Categorie",
        status: "Status",
        priority: "Prioriteit",
        submittedAt: "Ingediend",
        actions: "Acties"
      },
      categories: {
        identity: "Identiteitsverificatie",
        address: "Bewijs van adres",
        workEligibility: "geschiktheid voor werk",
        certificate: "Certificaten",
        photo: "Foto",
        background: "Achtergrondcontrole"
      },
      types: {
        name_surname: "Naam en achternaam",
        address: "Address",
        driving_licence: "Rijbewijs",
        ssn: "SSN",
        work_permit: "Werkvergunning",
        itin: "ITIN",
        employer_id: "Werkgever-ID",
        national_id: "National ID",
        birth_certificate: "Geboorteakte",
        utility_bill: "Nutsrekening",
        bank_statement: "Bankafschrift",
        lease_contract: "Leasecontract",
        green_card: "Groene kaart",
        tax_document: "Belastingdocument",
        training_certificate: "Trainingscertificaat",
        education_diploma: "Onderwijsdiploma",
        safety_certificate: "Veiligheidscertificaat",
        criminal_record: "Strafregister",
        reference_letter: "Referentiebrief",
        photo: "Foto",
        other: "Other"
      },
      statuses: {
        pending: "In behandeling",
        reviewing: "Beoordelen",
        accepted: "Geaccepteerd",
        rejected: "Afgewezen",
        needs_attention: "Vereist aandacht",
        needs_interview: "Interview nodig"
      },
      priorities: {
        low: "Laag",
        medium: "Gemiddeld",
        high: "Hoog"
      },
      modal: {
        title: "Document beoordelen",
        worker: "Werknemer",
        type: "Typ",
        category: "Categorie",
        submittedAt: "Ingediend op",
        documents: "Documenten",
        notes: "Bekijk notities",
        notesPlaceholder: "Voeg eventuele opmerkingen over deze verificatie toe..."
      },
      actions: {
        accept: "Accepteren",
        reject: "Afwijzen",
        needsAttention: "Vereist aandacht",
        needsInterview: "Interview nodig"
      }
    }
  },
  tr: {
    mobile: {
      title: "Cep Telefonu Doğrulama",
      labels: {
        mobile: "Cep Telefonu",
        code: "Doğrulama Kodu"
      },
      placeholders: {
        mobile: "+41 79 123 45 67",
        code: "000000"
      },
      actions: {
        sendCode: "Doğrulama Kodu Gönder",
        verify: "Doğrula",
        changeMobile: "Numarayı Değiştir",
        resendCode: "Kodu Tekrar Gönder",
        retry: "Tekrar Dene"
      },
      hints: {
        codeSent: "{mobile} numarasına bir doğrulama kodu gönderdik",
        resendIn: "{seconds} saniye içinde kodu tekrar gönder"
      },
      success: {
        title: "Cep Telefonu Doğrulandı!",
        message: "Cep telefonu numaranız başarıyla doğrulandı."
      },
      errors: {
        invalidMobile: "Geçerli bir cep telefonu numarası girin",
        title: "Doğrulama Başarısız",
        required: "Cep telefonu numarası gereklidir",
        codeRequired: "Doğrulama kodu gereklidir",
        sendFailed: "Doğrulama kodu gönderilemedi. Lütfen tekrar deneyin.",
        verifyFailed: "Kod doğrulanamadı. Lütfen tekrar deneyin."
      }
    },
    email: {
      title: "E-posta Adresi Doğrulama",
      labels: {
        email: "E-posta Adresi",
        code: "Doğrulama Kodu"
      },
      placeholders: {
        email: "user@example.com",
        code: "000000"
      },
      actions: {
        sendCode: "Doğrulama Kodu Gönder",
        verify: "Doğrula",
        changeEmail: "E-postayı Değiştir",
        resendCode: "Kodu Tekrar Gönder",
        retry: "Tekrar Dene"
      },
      hints: {
        codeSent: "{email} adresine bir doğrulama kodu gönderdik",
        resendIn: "{seconds} saniye içinde kodu tekrar gönder"
      },
      success: {
        title: "E-posta Doğrulandı!",
        message: "E-posta adresiniz başarıyla doğrulandı."
      },
      errors: {
        title: "Doğrulama Başarısız",
        invalidEmail: "Lütfen geçerli bir e-posta adresi girin",
        codeRequired: "Doğrulama kodu gereklidir",
        sendFailed: "Doğrulama kodu gönderilemedi. Lütfen tekrar deneyin.",
        verifyFailed: "Kod doğrulanamadı. Lütfen tekrar deneyin."
      }
    },
    document: {
      unassigned: "Atanmamış",
      title: "Belge Doğrulama",
      subtitle: "Gönderilen belgeleri incele ve doğrula",
      empty: "Doğrulama görevi bulunmuyor.",
      table: {
        worker: "Çalışan",
        type: "Tür",
        category: "Kategori",
        status: "Durum",
        priority: "Öncelik",
        submittedAt: "Gönderildi",
        actions: "İşlemler"
      },
      categories: {
        identity: "Kimlik Doğrulama",
        address: "Adres Kanıtı",
        workEligibility: "Çalışma Uygunluğu",
        certificate: "Sertifikalar",
        photo: "Fotoğraf",
        background: "Geçmiş Kontrolü"
      },
      types: {
        name_surname: "Ad & Soyad",
        address: "Adres",
        driving_licence: "Ehliyet",
        ssn: "Sosyal Güvenlik Numarası",
        work_permit: "Çalışma İzni",
        itin: "ITIN",
        employer_id: "İşveren ID",
        national_id: "Kimlik Kartı",
        birth_certificate: "Doğum Belgesi",
        utility_bill: "Fatura",
        bank_statement: "Hesap Ekstresi",
        lease_contract: "Kira Sözleşmesi",
        green_card: "Oturum Kartı",
        tax_document: "Vergi Belgesi",
        training_certificate: "Eğitim Sertifikası",
        education_diploma: "Diploma",
        safety_certificate: "Güvenlik Sertifikası",
        criminal_record: "Adli Sicil Kaydı",
        reference_letter: "Referans Mektubu",
        photo: "Fotoğraf",
        other: "Diğer"
      },
      statuses: {
        pending: "Beklemede",
        reviewing: "İnceleniyor",
        accepted: "Kabul Edildi",
        rejected: "Reddedildi",
        needs_attention: "Dikkat Gerekli",
        needs_interview: "Mülakat Gerekli"
      },
      priorities: {
        low: "Düşük",
        medium: "Orta",
        high: "Yüksek"
      },
      modal: {
        title: "Belge İncele",
        worker: "Çalışan",
        type: "Tür",
        category: "Kategori",
        submittedAt: "Gönderilme Tarihi",
        documents: "Belgeler",
        notes: "İnceleme Notları",
        notesPlaceholder: "Bu doğrulama hakkında notlar ekleyin..."
      },
      actions: {
        accept: "Kabul Et",
        reject: "Reddet",
        needsAttention: "Dikkat Gerekli",
        needsInterview: "Mülakat Gerekli"
      }
    }
  }
};

