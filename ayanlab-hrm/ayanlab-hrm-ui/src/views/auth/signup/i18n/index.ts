export const TEXTS = {
  en: {
    selection: {
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      worker: {
        title: "Worker",
        description: "I want to join as a worker and pick up shifts"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      worker: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        4: {
          title: "Certificates"
        },
        5: {
          title: "Documents"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      },
      step4: {
        industry: "Industry",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    employer: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        industry: "Industry",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step4: {
        certificates: "Certificates",
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet",
        modal: {
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          cancel: "Cancel",
          add: "Add"
        }
      },
      step5: {
        documents: "Documents",
        addDocument: "Add Document",
        noDocuments: "No documents added yet",
        modal: {
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          cancel: "Cancel",
          add: "Add"
        }
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      back: "Back",
      next: "Next",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  zh: {
    selection: {
      worker: {
        title: "工人",
        description: "我想以工人身份加入并轮班"
      },
      title: "以企业或工人身份注册",
      business: {
        title: "商务",
        description: "我想加入企业并雇用工人"
      },
      employer: {
        title: "雇主（非公司）",
        description: "我想作为雇主加入"
      },
      admin: {
        title: "系统管理员",
        description: "我想注册为系统管理员"
      },
      loginInstead: "改为登录"
    },
    steps: {
      worker: {
        4: {
          title: "证书"
        },
        5: {
          title: "文件"
        },
        1: {
          title: "个人信息"
        },
        2: {
          title: "行业和工作角色"
        },
        3: {
          title: "驾驶执照"
        },
        6: {
          title: "地址"
        },
        7: {
          title: "一般可用性"
        },
        8: {
          title: "定制班次"
        }
      },
      business: {
        1: {
          title: "个人信息"
        },
        2: {
          title: "组织类型"
        },
        3: {
          title: "公司资料"
        },
        4: {
          title: "行业和工作角色"
        }
      },
      employer: {
        1: {
          title: "个人信息"
        },
        2: {
          title: "行业和工作角色"
        }
      },
      admin: {
        1: {
          title: "个人信息"
        }
      }
    },
    business: {
      step1: {
        email: "电子邮件",
        phone: "电话",
        password: "密码",
        firstName: "名字",
        firstNamePlaceholder: "输入名字",
        lastName: "姓氏",
        lastNamePlaceholder: "输入姓氏",
        birthday: "生日",
        ssn: "社会保障号",
        ssnPlaceholder: "输入社会安全号码",
        itin: "个人信息识别号码",
        itinPlaceholder: "输入 ITIN（如果适用）",
        emailPlaceholder: "输入电子邮件地址",
        phonePlaceholder: "输入电话号码",
        passwordPlaceholder: "输入密码"
      },
      step4: {
        jobRoles: "工作角色",
        industry: "工业",
        selectIndustry: "选择行业",
        hearAboutUs: "您从哪里听说我们的？",
        hearAboutUsPlaceholder: "例如，Google、LinkedIn、Friend"
      },
      step2: {
        description: "您是要创建一个新组织还是加入一个现有组织？",
        newOrganization: {
          title: "新组织",
          description: "我想创建一个新的企业/组织"
        },
        existingOrganization: {
          title: "现有组织",
          description: "我想加入现有组织"
        }
      },
      step3: {
        searchOrganization: "搜索组织",
        searchPlaceholder: "按组织名称搜索...",
        noResults: "没有找到组织。尝试不同的搜索词。",
        noOrganizations: "开始输入内容来搜索组织...",
        selectedOrganization: "选定的组织：",
        companyName: "公司名称",
        companyNamePlaceholder: "输入公司名称",
        legalEntityType: "法人实体类型",
        legalEntityTypePlaceholder: "例如，AG、GmbH、LLC",
        companyTaxId: "公司税号",
        companyTaxIdPlaceholder: "输入税号",
        itin: "个人信息识别号码",
        itinPlaceholder: "输入 ITIN（如果适用）",
        officialAddress: "官方地址",
        officialAddressPlaceholder: "输入注册的公司地址",
        vatNumber: "增值税号",
        vatNumberPlaceholder: "输入增值税号",
        registrationNumber: "注册号",
        registrationNumberPlaceholder: "输入商业登记号码",
        differentBillingAddress: "使用不同的帐单地址",
        billingAddress: "帐单地址",
        billingAddressPlaceholder: "如果帐单地址不同，请输入帐单地址"
      }
    },
    employer: {
      step1: {
        email: "电子邮件",
        phone: "电话",
        password: "密码",
        firstName: "名字",
        firstNamePlaceholder: "输入名字",
        lastName: "姓氏",
        lastNamePlaceholder: "输入姓氏",
        birthday: "生日",
        ssn: "社会保障号",
        ssnPlaceholder: "输入社会安全号码",
        itin: "个人信息识别号码",
        itinPlaceholder: "输入 ITIN（如果适用）",
        emailPlaceholder: "输入电子邮件地址",
        phonePlaceholder: "输入电话号码",
        passwordPlaceholder: "输入密码",
        checkingEmail: "正在检查电子邮件...",
        checkingPhone: "正在检查电话...",
        errors: {
          firstNameRequired: "请输入您的名字。",
          firstNameInvalid: "名字必须至少有 2 个字母。",
          lastNameRequired: "请输入您的姓氏。",
          lastNameInvalid: "姓氏必须至少有 2 个字母。",
          emailRequired: "请输入您的电子邮件地址。",
          emailInvalid: "输入有效的电子邮件地址（例如 name@example.com）。",
          emailExists: "该电子邮件已被注册。",
          phoneRequired: "请输入您的手机号码。",
          phoneInvalid: "输入有效的手机号码和国家/地区代码（例如 +1 555 123 4567）。",
          phoneExists: "该手机号码已被注册。",
          ssnRequired: "请输入您的 SSN。",
          ssnInvalid: "SSN 必须正好是 9 位数字。",
          itinInvalid: "ITIN 必须为 9 位数字并以 9 开头。",
          passwordRequired: "请输入密码。",
          passwordInvalid: "至少使用 8 个字符，包括大写字母、小写字母、数字和特殊字符。",
          birthdayRequired: "请输入您的生日。",
          birthdayTooYoung: "您必须年满 {age} 岁。"
        }
      },
      step2: {
        jobRoles: "工作角色",
        industry: "工业",
        selectIndustry: "选择行业",
        hearAboutUs: "您从哪里听说我们的？",
        hearAboutUsPlaceholder: "例如，Google、LinkedIn、Friend"
      }
    },
    worker: {
      step1: {
        email: "电子邮件",
        phone: "电话",
        password: "密码",
        firstName: "名字",
        firstNamePlaceholder: "输入名字",
        lastName: "姓氏",
        lastNamePlaceholder: "输入姓氏",
        birthday: "生日",
        ssn: "社会保障号",
        ssnPlaceholder: "输入社会安全号码",
        itin: "个人信息识别号码",
        itinPlaceholder: "输入 ITIN（如果适用）",
        emailPlaceholder: "输入电子邮件地址",
        phonePlaceholder: "输入电话号码",
        passwordPlaceholder: "输入密码"
      },
      step2: {
        jobRoles: "工作角色",
        industry: "行业（工作角色类别）",
        selectIndustry: "选择行业",
        minJobRoles: "选择至少 1 个工作角色才能继续。",
        selectIndustryHint: "选择一个行业以查看其工作角色。",
        loadingRoles: "正在加载工作角色...",
        experiences: "工作经验",
        addExperience: "添加经验",
        selectJobRole: "选择工作角色",
        years: "年",
        months: "几个月",
        days: "天数"
      },
      step4: {
        certificates: "证书",
        modal: {
          cancel: "取消",
          title: "添加证书",
          selectCertificate: "选择证书",
          selectCertificatePlaceholder: "选择证书类型",
          other: "其他",
          customName: "证书名称",
          customNamePlaceholder: "输入证书名称",
          expiryDate: "到期日（可选）",
          uploadFile: "上传证书文件",
          uploadFilePlaceholder: "点击上传或拖放",
          add: "添加"
        },
        addCertificate: "添加证书",
        noCertificates: "尚未添加证书"
      },
      step5: {
        documents: "文件",
        modal: {
          cancel: "取消",
          title: "添加文档",
          selectDocument: "选择文档类型",
          selectDocumentPlaceholder: "选择文档类型",
          other: "其他",
          customType: "文件类型",
          customTypePlaceholder: "输入文档类型",
          frontImage: "正面图像",
          backImage: "背面图片",
          uploadFront: "上传正面图片",
          uploadBack: "上传背面图片",
          uploadFile: "上传文档文件",
          uploadFilePlaceholder: "点击上传或拖放",
          add: "添加"
        },
        addDocument: "添加文档",
        noDocuments: "尚未添加任何文档"
      },
      step3: {
        licenseNumber: "执照号码",
        licenseNumberPlaceholder: "输入驾驶执照号码",
        issueDate: "发行日期",
        expiryDate: "到期日",
        frontImage: "正面图像",
        backImage: "背面图片",
        uploadFront: "上传许可证正面",
        uploadBack: "上传许可证背面"
      },
      step6: {
        street: "街道地址",
        streetPlaceholder: "输入街道地址",
        city: "城市",
        cityPlaceholder: "输入城市",
        state: "州/省",
        statePlaceholder: "Enter state or province",
        zipCode: "邮政编码",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "国家",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "周一",
          tuesday: "星期二",
          wednesday: "周三",
          thursday: "星期四",
          friday: "周五",
          saturday: "星期六",
          sunday: "太阳"
        },
        timeWindows: "时间窗口",
        addTimeWindow: "Add Time Window",
        selectDay: "选择日期"
      },
      step8: {
        customShifts: "定制班次",
        addShift: "添加班次",
        date: "日期",
        startTime: "开始时间",
        endTime: "结束时间",
        notes: "注释（可选）"
      }
    },
    admin: {
      step1: {
        email: "电子邮件",
        phone: "电话",
        password: "密码",
        firstName: "名字",
        firstNamePlaceholder: "输入名字",
        lastName: "姓氏",
        lastNamePlaceholder: "输入姓氏",
        birthday: "生日",
        ssn: "社会保障号",
        ssnPlaceholder: "输入社会安全号码",
        itin: "个人信息识别号码",
        itinPlaceholder: "输入 ITIN（如果适用）",
        emailPlaceholder: "输入电子邮件地址",
        phonePlaceholder: "输入电话号码",
        passwordPlaceholder: "输入密码"
      }
    },
    common: {
      next: "下一个",
      back: "返回",
      skip: "跳过",
      finish: "完成",
      finishAndLogin: "完成并登录",
      stepSaved: "{step}保存成功",
      stepSkipped: "已跳过 {step}",
      registerFailed: "注册失败。请再试一次。",
      registerSuccess: "报名成功！正在重定向...",
      correctFields: "请更正：{字段}"
    }
  },
  hi: {
    selection: {
      worker: {
        title: "कार्यकर्ता",
        description: "मैं एक कार्यकर्ता के रूप में शामिल होना चाहता हूं और शिफ्ट चुनना चाहता हूं"
      },
      title: "एक व्यवसाय या कर्मचारी के रूप में साइन अप करें",
      business: {
        title: "व्यवसाय",
        description: "मैं एक व्यवसाय के रूप में शामिल होना चाहता हूं और श्रमिकों को नियुक्त करना चाहता हूं"
      },
      employer: {
        title: "नियोक्ता (कंपनी नहीं)",
        description: "मैं एक नियोक्ता के रूप में शामिल होना चाहता हूं"
      },
      admin: {
        title: "सिस्टम एडमिन",
        description: "मैं एक सिस्टम प्रशासक के रूप में पंजीकरण करना चाहता हूं"
      },
      loginInstead: "इसके बजाय लॉग इन करें"
    },
    steps: {
      worker: {
        4: {
          title: "प्रमाणपत्र"
        },
        5: {
          title: "दस्तावेज़"
        },
        1: {
          title: "व्यक्तिगत जानकारी"
        },
        2: {
          title: "उद्योग एवं नौकरी भूमिकाएँ"
        },
        3: {
          title: "ड्राइविंग लाइसेंस"
        },
        6: {
          title: "पता"
        },
        7: {
          title: "सामान्य उपलब्धता"
        },
        8: {
          title: "कस्टम बदलाव"
        }
      },
      business: {
        1: {
          title: "व्यक्तिगत जानकारी"
        },
        2: {
          title: "संगठन का प्रकार"
        },
        3: {
          title: "कंपनी की जानकारी"
        },
        4: {
          title: "उद्योग एवं नौकरी भूमिकाएँ"
        }
      },
      employer: {
        1: {
          title: "व्यक्तिगत जानकारी"
        },
        2: {
          title: "उद्योग एवं नौकरी भूमिकाएँ"
        }
      },
      admin: {
        1: {
          title: "व्यक्तिगत जानकारी"
        }
      }
    },
    business: {
      step1: {
        email: "ईमेल",
        phone: "फ़ोन",
        password: "पासवर्ड",
        firstName: "प्रथम नाम",
        firstNamePlaceholder: "प्रथम नाम दर्ज करें",
        lastName: "अंतिम नाम",
        lastNamePlaceholder: "अंतिम नाम दर्ज करें",
        birthday: "जन्मदिन",
        ssn: "एसएसएन",
        ssnPlaceholder: "सामाजिक सुरक्षा नंबर दर्ज करें",
        itin: "आईटीआईएन",
        itinPlaceholder: "यदि लागू हो तो आईटीआईएन दर्ज करें",
        emailPlaceholder: "ईमेल पता दर्ज करें",
        phonePlaceholder: "फ़ोन नंबर दर्ज करें",
        passwordPlaceholder: "पासवर्ड दर्ज करें"
      },
      step4: {
        jobRoles: "नौकरी की भूमिकाएँ",
        industry: "उद्योग",
        selectIndustry: "उद्योग का चयन करें",
        hearAboutUs: "आपने हमारे बारे में कहाँ सुना?",
        hearAboutUsPlaceholder: "जैसे, गूगल, लिंक्डइन, मित्र"
      },
      step2: {
        description: "क्या आप कोई नया संगठन बना रहे हैं या किसी मौजूदा संगठन में शामिल हो रहे हैं?",
        newOrganization: {
          title: "नया संगठन",
          description: "मैं एक नया व्यवसाय/संगठन बनाना चाहता हूं"
        },
        existingOrganization: {
          title: "मौजूदा संगठन",
          description: "मैं किसी मौजूदा संगठन से जुड़ना चाहता हूं"
        }
      },
      step3: {
        searchOrganization: "खोज संगठन",
        searchPlaceholder: "संगठन के नाम से खोजें...",
        noResults: "कोई संगठन नहीं मिला. कोई भिन्न खोज शब्द आज़माएँ.",
        noOrganizations: "संगठनों को खोजने के लिए टाइप करना प्रारंभ करें...",
        selectedOrganization: "चयनित संगठन:",
        companyName: "कंपनी का नाम",
        companyNamePlaceholder: "कंपनी का नाम दर्ज करें",
        legalEntityType: "कानूनी इकाई प्रकार",
        legalEntityTypePlaceholder: "जैसे, एजी, जीएमबीएच, एलएलसी",
        companyTaxId: "कंपनी टैक्स आईडी",
        companyTaxIdPlaceholder: "कर पहचान संख्या दर्ज करें",
        itin: "आईटीआईएन",
        itinPlaceholder: "यदि लागू हो तो आईटीआईएन दर्ज करें",
        officialAddress: "आधिकारिक पता",
        officialAddressPlaceholder: "पंजीकृत व्यावसायिक पता दर्ज करें",
        vatNumber: "वैट संख्या",
        vatNumberPlaceholder: "वैट नंबर दर्ज करें",
        registrationNumber: "पंजीकरण संख्या",
        registrationNumberPlaceholder: "व्यवसाय पंजीकरण संख्या दर्ज करें",
        differentBillingAddress: "भिन्न बिलिंग पते का उपयोग करें",
        billingAddress: "बिलिंग पता",
        billingAddressPlaceholder: "यदि भिन्न हो तो बिलिंग पता दर्ज करें"
      }
    },
    employer: {
      step1: {
        email: "ईमेल",
        phone: "फ़ोन",
        password: "पासवर्ड",
        firstName: "प्रथम नाम",
        firstNamePlaceholder: "प्रथम नाम दर्ज करें",
        lastName: "अंतिम नाम",
        lastNamePlaceholder: "अंतिम नाम दर्ज करें",
        birthday: "जन्मदिन",
        ssn: "एसएसएन",
        ssnPlaceholder: "सामाजिक सुरक्षा नंबर दर्ज करें",
        itin: "आईटीआईएन",
        itinPlaceholder: "यदि लागू हो तो आईटीआईएन दर्ज करें",
        emailPlaceholder: "ईमेल पता दर्ज करें",
        phonePlaceholder: "फ़ोन नंबर दर्ज करें",
        passwordPlaceholder: "पासवर्ड दर्ज करें",
        checkingEmail: "ईमेल जाँच रहा है...",
        checkingPhone: "फ़ोन जाँच रहा है...",
        errors: {
          firstNameRequired: "कृपया अपना पहला नाम दर्ज करें.",
          firstNameInvalid: "प्रथम नाम कम से कम 2 अक्षर का होना चाहिए.",
          lastNameRequired: "कृपया अपना अंतिम नाम दर्ज करें.",
          lastNameInvalid: "अंतिम नाम कम से कम 2 अक्षर का होना चाहिए.",
          emailRequired: "कृपया अपना ईमेल पता दर्ज करें.",
          emailInvalid: "एक वैध ईमेल दर्ज करें (जैसे name@example.com)।",
          emailExists: "यह ईमेल पहले से ही पंजीकृत है.",
          phoneRequired: "कृपया अपना मोबाइल नंबर दर्ज करें.",
          phoneInvalid: "देश कोड के साथ एक वैध मोबाइल नंबर दर्ज करें (जैसे +1 555 123 4567)।",
          phoneExists: "यह मोबाइल नंबर पहले से ही पंजीकृत है.",
          ssnRequired: "कृपया अपना एसएसएन दर्ज करें.",
          ssnInvalid: "एसएसएन बिल्कुल 9 अंकों का होना चाहिए।",
          itinInvalid: "आईटीआईएन 9 अंकों का होना चाहिए और 9 से शुरू होना चाहिए।",
          passwordRequired: "कृपया एक पासवर्ड दर्ज करें.",
          passwordInvalid: "ऊपरी, निचले, संख्या और एक विशेष वर्ण के साथ कम से कम 8 वर्णों का उपयोग करें।",
          birthdayRequired: "कृपया अपना जन्मदिन दर्ज करें.",
          birthdayTooYoung: "आपकी आयु कम से कम {उम्र} वर्ष होनी चाहिए।"
        }
      },
      step2: {
        jobRoles: "नौकरी की भूमिकाएँ",
        industry: "उद्योग",
        selectIndustry: "उद्योग का चयन करें",
        hearAboutUs: "आपने हमारे बारे में कहाँ सुना?",
        hearAboutUsPlaceholder: "जैसे, गूगल, लिंक्डइन, मित्र"
      }
    },
    worker: {
      step1: {
        email: "ईमेल",
        phone: "फ़ोन",
        password: "पासवर्ड",
        firstName: "प्रथम नाम",
        firstNamePlaceholder: "प्रथम नाम दर्ज करें",
        lastName: "अंतिम नाम",
        lastNamePlaceholder: "अंतिम नाम दर्ज करें",
        birthday: "जन्मदिन",
        ssn: "एसएसएन",
        ssnPlaceholder: "सामाजिक सुरक्षा नंबर दर्ज करें",
        itin: "आईटीआईएन",
        itinPlaceholder: "यदि लागू हो तो आईटीआईएन दर्ज करें",
        emailPlaceholder: "ईमेल पता दर्ज करें",
        phonePlaceholder: "फ़ोन नंबर दर्ज करें",
        passwordPlaceholder: "पासवर्ड दर्ज करें"
      },
      step2: {
        jobRoles: "नौकरी की भूमिकाएँ",
        industry: "उद्योग (नौकरी भूमिका श्रेणी)",
        selectIndustry: "उद्योग का चयन करें",
        minJobRoles: "जारी रखने के लिए कम से कम 1 कार्य भूमिका चुनें.",
        selectIndustryHint: "किसी उद्योग की कार्य भूमिकाएँ देखने के लिए उसका चयन करें।",
        loadingRoles: "कार्य भूमिकाएँ लोड हो रही हैं...",
        experiences: "कार्य अनुभव",
        addExperience: "अनुभव जोड़ें",
        selectJobRole: "कार्य भूमिका चुनें",
        years: "साल",
        months: "महीने",
        days: "दिन"
      },
      step4: {
        certificates: "प्रमाणपत्र",
        modal: {
          cancel: "रद्द करना",
          title: "प्रमाणपत्र जोड़ें",
          selectCertificate: "प्रमाणपत्र चुनें",
          selectCertificatePlaceholder: "प्रमाणपत्र प्रकार चुनें",
          other: "अन्य",
          customName: "प्रमाणपत्र का नाम",
          customNamePlaceholder: "प्रमाणपत्र का नाम दर्ज करें",
          expiryDate: "समाप्ति तिथि (वैकल्पिक)",
          uploadFile: "प्रमाणपत्र फ़ाइल अपलोड करें",
          uploadFilePlaceholder: "अपलोड करने या खींचने और छोड़ने के लिए क्लिक करें",
          add: "जोड़ें"
        },
        addCertificate: "प्रमाणपत्र जोड़ें",
        noCertificates: "अभी तक कोई प्रमाणपत्र नहीं जोड़ा गया"
      },
      step5: {
        documents: "दस्तावेज़",
        modal: {
          cancel: "रद्द करना",
          title: "दस्तावेज़ जोड़ें",
          selectDocument: "दस्तावेज़ प्रकार चुनें",
          selectDocumentPlaceholder: "दस्तावेज़ प्रकार चुनें",
          other: "अन्य",
          customType: "दस्तावेज़ प्रकार",
          customTypePlaceholder: "दस्तावेज़ प्रकार दर्ज करें",
          frontImage: "सामने की छवि",
          backImage: "पीछे की छवि",
          uploadFront: "सामने की छवि अपलोड करें",
          uploadBack: "वापस छवि अपलोड करें",
          uploadFile: "दस्तावेज़ फ़ाइल अपलोड करें",
          uploadFilePlaceholder: "अपलोड करने या खींचने और छोड़ने के लिए क्लिक करें",
          add: "जोड़ें"
        },
        addDocument: "दस्तावेज़ जोड़ें",
        noDocuments: "अभी तक कोई दस्तावेज़ नहीं जोड़ा गया"
      },
      step3: {
        licenseNumber: "लाइसेंस संख्या",
        licenseNumberPlaceholder: "ड्राइविंग लाइसेंस नंबर दर्ज करें",
        issueDate: "जारी करने की तारीख",
        expiryDate: "समाप्ति तिथि",
        frontImage: "सामने की छवि",
        backImage: "पीछे की छवि",
        uploadFront: "लाइसेंस के सामने अपलोड करें",
        uploadBack: "लाइसेंस का वापस अपलोड करें"
      },
      step6: {
        street: "सड़क का पता",
        streetPlaceholder: "सड़क का पता दर्ज करें",
        city: "शहर",
        cityPlaceholder: "शहर में प्रवेश करें",
        state: "राज्य/प्रांत",
        statePlaceholder: "राज्य या प्रांत दर्ज करें",
        zipCode: "ज़िप/डाक कोड",
        zipCodePlaceholder: "ज़िप या डाक कोड दर्ज करें",
        country: "देश",
        countryPlaceholder: "देश दर्ज करें"
      },
      step7: {
        selectDays: "उपलब्ध दिन चुनें",
        days: {
          monday: "सोम",
          tuesday: "मंगल",
          wednesday: "बुध",
          thursday: "गुरु",
          friday: "शुक्र",
          saturday: "शनि",
          sunday: "रवि"
        },
        timeWindows: "समय विंडोज़",
        addTimeWindow: "समय विंडो जोड़ें",
        selectDay: "दिन चुनें"
      },
      step8: {
        customShifts: "कस्टम बदलाव",
        addShift: "शिफ्ट जोड़ें",
        date: "दिनांक",
        startTime: "प्रारंभ समय",
        endTime: "समाप्ति समय",
        notes: "नोट्स (वैकल्पिक)"
      }
    },
    admin: {
      step1: {
        email: "ईमेल",
        phone: "फ़ोन",
        password: "पासवर्ड",
        firstName: "प्रथम नाम",
        firstNamePlaceholder: "प्रथम नाम दर्ज करें",
        lastName: "अंतिम नाम",
        lastNamePlaceholder: "अंतिम नाम दर्ज करें",
        birthday: "जन्मदिन",
        ssn: "एसएसएन",
        ssnPlaceholder: "सामाजिक सुरक्षा नंबर दर्ज करें",
        itin: "आईटीआईएन",
        itinPlaceholder: "यदि लागू हो तो आईटीआईएन दर्ज करें",
        emailPlaceholder: "ईमेल पता दर्ज करें",
        phonePlaceholder: "फ़ोन नंबर दर्ज करें",
        passwordPlaceholder: "पासवर्ड दर्ज करें"
      }
    },
    common: {
      next: "अगला",
      back: "वापस",
      skip: "छोड़ें",
      finish: "ख़त्म करो",
      finishAndLogin: "समाप्त करें और लॉगिन पर जाएं",
      stepSaved: "{चरण} सफलतापूर्वक सहेजा गया",
      stepSkipped: "{चरण} छोड़ दिया गया",
      registerFailed: "पंजीकरण विफल रहा. कृपया पुन: प्रयास करें।",
      registerSuccess: "साइनअप सफल! पुनर्निर्देशन...",
      correctFields: "कृपया सही करें: {फ़ील्ड}"
    }
  },
  es: {
    selection: {
      worker: {
        title: "trabajador",
        description: "Quiero incorporarme como trabajador y coger turnos"
      },
      title: "Regístrate como empresa o trabajador",
      business: {
        title: "Negocios",
        description: "Quiero unirme como empresa y contratar trabajadores."
      },
      employer: {
        title: "Empleador (no una empresa)",
        description: "Quiero unirme como empleador"
      },
      admin: {
        title: "Administrador del sistema",
        description: "Quiero registrarme como administrador del sistema"
      },
      loginInstead: "Inicia sesión en su lugar"
    },
    steps: {
      worker: {
        4: {
          title: "Certificados"
        },
        5: {
          title: "Documentos"
        },
        1: {
          title: "Información personal"
        },
        2: {
          title: "Industria y roles laborales"
        },
        3: {
          title: "Licencia de conducir"
        },
        6: {
          title: "Dirección"
        },
        7: {
          title: "Disponibilidad general"
        },
        8: {
          title: "Turnos personalizados"
        }
      },
      business: {
        1: {
          title: "Información personal"
        },
        2: {
          title: "Tipo de organización"
        },
        3: {
          title: "Información de la empresa"
        },
        4: {
          title: "Industria y roles laborales"
        }
      },
      employer: {
        1: {
          title: "Información personal"
        },
        2: {
          title: "Industria y roles laborales"
        }
      },
      admin: {
        1: {
          title: "Información personal"
        }
      }
    },
    business: {
      step1: {
        email: "Correo electrónico",
        phone: "Teléfono",
        password: "Contraseña",
        firstName: "Nombre",
        firstNamePlaceholder: "Introduce el nombre",
        lastName: "Apellido",
        lastNamePlaceholder: "Introduce el apellido",
        birthday: "cumpleaños",
        ssn: "número de seguro social",
        ssnPlaceholder: "Ingrese el número de seguro social",
        itin: "ITIN",
        itinPlaceholder: "Ingrese el ITIN si corresponde",
        emailPlaceholder: "Introduzca la dirección de correo electrónico",
        phonePlaceholder: "Introduce el número de teléfono",
        passwordPlaceholder: "Introduzca la contraseña"
      },
      step4: {
        jobRoles: "Roles laborales",
        industry: "Industria",
        selectIndustry: "Seleccionar industria",
        hearAboutUs: "¿Dónde escuchaste sobre nosotros?",
        hearAboutUsPlaceholder: "por ejemplo, Google, LinkedIn, Friend"
      },
      step2: {
        description: "¿Estás creando una nueva organización o uniéndote a una existente?",
        newOrganization: {
          title: "Nueva organización",
          description: "Quiero crear una nueva empresa/organización"
        },
        existingOrganization: {
          title: "Organización existente",
          description: "Quiero unirme a una organización existente"
        }
      },
      step3: {
        searchOrganization: "Organización de búsqueda",
        searchPlaceholder: "Buscar por nombre de organización...",
        noResults: "No se encontraron organizaciones. Pruebe con un término de búsqueda diferente.",
        noOrganizations: "Empiece a escribir para buscar organizaciones...",
        selectedOrganization: "Organización seleccionada:",
        companyName: "Nombre de la empresa",
        companyNamePlaceholder: "Introduzca el nombre de la empresa",
        legalEntityType: "Tipo de entidad jurídica",
        legalEntityTypePlaceholder: "por ejemplo, AG, GmbH, LLC",
        companyTaxId: "Número de identificación fiscal de la empresa",
        companyTaxIdPlaceholder: "Ingrese el número de identificación fiscal",
        itin: "ITIN",
        itinPlaceholder: "Ingrese el ITIN si corresponde",
        officialAddress: "Dirección Oficial",
        officialAddressPlaceholder: "Ingrese la dirección comercial registrada",
        vatNumber: "Número de IVA",
        vatNumberPlaceholder: "Introduzca el número de IVA",
        registrationNumber: "Número de registro",
        registrationNumberPlaceholder: "Ingrese el número de registro comercial",
        differentBillingAddress: "Utilice una dirección de facturación diferente",
        billingAddress: "Dirección de facturación",
        billingAddressPlaceholder: "Ingrese la dirección de facturación si es diferente"
      }
    },
    employer: {
      step1: {
        email: "Correo electrónico",
        phone: "Teléfono",
        password: "Contraseña",
        firstName: "Nombre",
        firstNamePlaceholder: "Introduce el nombre",
        lastName: "Apellido",
        lastNamePlaceholder: "Introduce el apellido",
        birthday: "cumpleaños",
        ssn: "número de seguro social",
        ssnPlaceholder: "Ingrese el número de seguro social",
        itin: "ITIN",
        itinPlaceholder: "Ingrese el ITIN si corresponde",
        emailPlaceholder: "Introduzca la dirección de correo electrónico",
        phonePlaceholder: "Introduce el número de teléfono",
        passwordPlaceholder: "Introduzca la contraseña",
        checkingEmail: "Revisando el correo electrónico...",
        checkingPhone: "Comprobando el teléfono...",
        errors: {
          firstNameRequired: "Por favor ingrese su nombre.",
          firstNameInvalid: "El nombre debe tener al menos 2 letras.",
          lastNameRequired: "Por favor ingrese su apellido.",
          lastNameInvalid: "El apellido debe tener al menos 2 letras.",
          emailRequired: "Por favor ingrese su dirección de correo electrónico.",
          emailInvalid: "Ingrese un correo electrónico válido (por ejemplo, nombre@ejemplo.com).",
          emailExists: "Este correo electrónico ya está registrado.",
          phoneRequired: "Por favor introduce tu número de móvil.",
          phoneInvalid: "Ingrese un número de teléfono móvil válido con código de país (por ejemplo, +1 555 123 4567).",
          phoneExists: "Este número de móvil ya está registrado.",
          ssnRequired: "Por favor ingrese su número de seguro social.",
          ssnInvalid: "El SSN debe tener exactamente 9 dígitos.",
          itinInvalid: "El ITIN debe tener 9 dígitos y comenzar con 9.",
          passwordRequired: "Por favor ingrese una contraseña.",
          passwordInvalid: "Utilice al menos 8 caracteres con superior, inferior, numérico y un carácter especial.",
          birthdayRequired: "Por favor ingresa tu cumpleaños.",
          birthdayTooYoung: "Debes tener al menos {age} años."
        }
      },
      step2: {
        jobRoles: "Roles laborales",
        industry: "Industria",
        selectIndustry: "Seleccionar industria",
        hearAboutUs: "¿Dónde escuchaste sobre nosotros?",
        hearAboutUsPlaceholder: "por ejemplo, Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "Correo electrónico",
        phone: "Teléfono",
        password: "Contraseña",
        firstName: "Nombre",
        firstNamePlaceholder: "Introduce el nombre",
        lastName: "Apellido",
        lastNamePlaceholder: "Introduce el apellido",
        birthday: "cumpleaños",
        ssn: "número de seguro social",
        ssnPlaceholder: "Ingrese el número de seguro social",
        itin: "ITIN",
        itinPlaceholder: "Ingrese el ITIN si corresponde",
        emailPlaceholder: "Introduzca la dirección de correo electrónico",
        phonePlaceholder: "Introduce el número de teléfono",
        passwordPlaceholder: "Introduzca la contraseña"
      },
      step2: {
        jobRoles: "Roles laborales",
        industry: "Industria (categoría de función laboral)",
        selectIndustry: "Seleccionar industria",
        minJobRoles: "Seleccione al menos 1 puesto de trabajo para continuar.",
        selectIndustryHint: "Seleccione una industria para ver sus funciones laborales.",
        loadingRoles: "Cargando puestos de trabajo…",
        experiences: "Experiencia laboral",
        addExperience: "Agregar experiencia",
        selectJobRole: "Seleccionar puesto de trabajo",
        years: "Años",
        months: "Meses",
        days: "dias"
      },
      step4: {
        certificates: "Certificados",
        modal: {
          cancel: "Cancelar",
          title: "Agregar certificado",
          selectCertificate: "Seleccionar certificado",
          selectCertificatePlaceholder: "Elija un tipo de certificado",
          other: "Otro",
          customName: "Nombre del certificado",
          customNamePlaceholder: "Introduzca el nombre del certificado",
          expiryDate: "Fecha de vencimiento (opcional)",
          uploadFile: "Cargar archivo de certificado",
          uploadFilePlaceholder: "Haga clic para cargar o arrastre y suelte",
          add: "Añadir"
        },
        addCertificate: "Agregar certificado",
        noCertificates: "Aún no se han agregado certificados"
      },
      step5: {
        documents: "Documentos",
        modal: {
          cancel: "Cancelar",
          title: "Agregar documento",
          selectDocument: "Seleccionar tipo de documento",
          selectDocumentPlaceholder: "Elija un tipo de documento",
          other: "Otro",
          customType: "Tipo de documento",
          customTypePlaceholder: "Introduzca el tipo de documento",
          frontImage: "Imagen frontal",
          backImage: "Imagen trasera",
          uploadFront: "Subir imagen frontal",
          uploadBack: "Subir imagen de nuevo",
          uploadFile: "Cargar archivo de documento",
          uploadFilePlaceholder: "Haga clic para cargar o arrastre y suelte",
          add: "Añadir"
        },
        addDocument: "Agregar documento",
        noDocuments: "Aún no se han añadido documentos"
      },
      step3: {
        licenseNumber: "Número de licencia",
        licenseNumberPlaceholder: "Introduzca el número de permiso de conducir",
        issueDate: "Fecha de emisión",
        expiryDate: "Fecha de vencimiento",
        frontImage: "Imagen frontal",
        backImage: "Imagen trasera",
        uploadFront: "Cargar frente de licencia",
        uploadBack: "Cargar parte posterior de la licencia"
      },
      step6: {
        street: "Dirección",
        streetPlaceholder: "Introduzca la dirección postal",
        city: "ciudad",
        cityPlaceholder: "Introduce la ciudad",
        state: "Estado/Provincia",
        statePlaceholder: "Ingrese estado o provincia",
        zipCode: "Código Postal/Código Postal",
        zipCodePlaceholder: "Ingrese el código postal",
        country: "País",
        countryPlaceholder: "Introduce el país"
      },
      step7: {
        selectDays: "Seleccionar días disponibles",
        days: {
          monday: "lun",
          tuesday: "mar",
          wednesday: "mié",
          thursday: "jueves",
          friday: "viernes",
          saturday: "sábado",
          sunday: "sol"
        },
        timeWindows: "Ventanas de tiempo",
        addTimeWindow: "Agregar ventana de tiempo",
        selectDay: "Seleccionar día"
      },
      step8: {
        customShifts: "Turnos personalizados",
        addShift: "Agregar turno",
        date: "Fecha",
        startTime: "Hora de inicio",
        endTime: "Hora de finalización",
        notes: "Notas (opcional)"
      }
    },
    admin: {
      step1: {
        email: "Correo electrónico",
        phone: "Teléfono",
        password: "Contraseña",
        firstName: "Nombre",
        firstNamePlaceholder: "Introduce el nombre",
        lastName: "Apellido",
        lastNamePlaceholder: "Introduce el apellido",
        birthday: "cumpleaños",
        ssn: "número de seguro social",
        ssnPlaceholder: "Ingrese el número de seguro social",
        itin: "ITIN",
        itinPlaceholder: "Ingrese el ITIN si corresponde",
        emailPlaceholder: "Introduzca la dirección de correo electrónico",
        phonePlaceholder: "Introduce el número de teléfono",
        passwordPlaceholder: "Introduzca la contraseña"
      }
    },
    common: {
      next: "Próximo",
      back: "Atrás",
      skip: "Saltar",
      finish: "terminar",
      finishAndLogin: "Finalizar e ir a iniciar sesión",
      stepSaved: "{paso} guardado exitosamente",
      stepSkipped: "{paso} omitido",
      registerFailed: "El registro falló. Por favor inténtalo de nuevo.",
      registerSuccess: "¡Regístrate con éxito! Redirigiendo…",
      correctFields: "Por favor corrija: {campos}"
    }
  },
  ar: {
    selection: {
      worker: {
        title: "عامل",
        description: "أريد الانضمام كعامل والتقاط التحولات"
      },
      title: "قم بالتسجيل كشركة أو عامل",
      business: {
        title: "الأعمال",
        description: "أريد الانضمام كشركة وتوظيف العمال"
      },
      employer: {
        title: "صاحب عمل (ليس شركة)",
        description: "أريد الانضمام كصاحب عمل"
      },
      admin: {
        title: "مسؤول النظام",
        description: "أريد التسجيل كمسؤول النظام"
      },
      loginInstead: "تسجيل الدخول بدلا من ذلك"
    },
    steps: {
      worker: {
        4: {
          title: "الشهادات"
        },
        5: {
          title: "المستندات"
        },
        1: {
          title: "المعلومات الشخصية"
        },
        2: {
          title: "الصناعة والأدوار الوظيفية"
        },
        3: {
          title: "رخصة القيادة"
        },
        6: {
          title: "العنوان"
        },
        7: {
          title: "التوفر العام"
        },
        8: {
          title: "التحولات المخصصة"
        }
      },
      business: {
        1: {
          title: "المعلومات الشخصية"
        },
        2: {
          title: "نوع المنظمة"
        },
        3: {
          title: "معلومات الشركة"
        },
        4: {
          title: "الصناعة والأدوار الوظيفية"
        }
      },
      employer: {
        1: {
          title: "المعلومات الشخصية"
        },
        2: {
          title: "الصناعة والأدوار الوظيفية"
        }
      },
      admin: {
        1: {
          title: "المعلومات الشخصية"
        }
      }
    },
    business: {
      step1: {
        email: "بريد إلكتروني",
        phone: "الهاتف",
        password: "كلمة المرور",
        firstName: "الاسم الأول",
        firstNamePlaceholder: "أدخل الاسم الأول",
        lastName: "الاسم الأخير",
        lastNamePlaceholder: "أدخل الاسم الأخير",
        birthday: "عيد ميلاد",
        ssn: "رقم الضمان الاجتماعي",
        ssnPlaceholder: "أدخل رقم الضمان الاجتماعي",
        itin: "رقم ITIN",
        itinPlaceholder: "أدخل رقم ITIN إن أمكن",
        emailPlaceholder: "أدخل عنوان البريد الإلكتروني",
        phonePlaceholder: "أدخل رقم الهاتف",
        passwordPlaceholder: "أدخل كلمة المرور"
      },
      step4: {
        jobRoles: "الأدوار الوظيفية",
        industry: "الصناعة",
        selectIndustry: "اختر الصناعة",
        hearAboutUs: "أين سمعت عنا؟",
        hearAboutUsPlaceholder: "على سبيل المثال، Google، LinkedIn، Friend"
      },
      step2: {
        description: "هل تقوم بإنشاء منظمة جديدة أو الانضمام إلى منظمة موجودة؟",
        newOrganization: {
          title: "منظمة جديدة",
          description: "أريد إنشاء عمل/منظمة جديدة"
        },
        existingOrganization: {
          title: "المنظمة القائمة",
          description: "أريد الانضمام إلى منظمة موجودة"
        }
      },
      step3: {
        searchOrganization: "منظمة البحث",
        searchPlaceholder: "البحث حسب اسم المنظمة...",
        noResults: "لم يتم العثور على المنظمات. حاول استخدام مصطلح بحث مختلف.",
        noOrganizations: "ابدأ الكتابة للبحث عن المنظمات...",
        selectedOrganization: "المنظمة المختارة:",
        companyName: "اسم الشركة",
        companyNamePlaceholder: "أدخل اسم الشركة",
        legalEntityType: "نوع الكيان القانوني",
        legalEntityTypePlaceholder: "على سبيل المثال، AG, GmbH, LLC",
        companyTaxId: "معرف ضريبة الشركة",
        companyTaxIdPlaceholder: "أدخل رقم التعريف الضريبي",
        itin: "رقم ITIN",
        itinPlaceholder: "أدخل رقم ITIN إن أمكن",
        officialAddress: "العنوان الرسمي",
        officialAddressPlaceholder: "أدخل عنوان العمل المسجل",
        vatNumber: "رقم ضريبة القيمة المضافة",
        vatNumberPlaceholder: "أدخل رقم ضريبة القيمة المضافة",
        registrationNumber: "رقم التسجيل",
        registrationNumberPlaceholder: "أدخل رقم السجل التجاري",
        differentBillingAddress: "استخدم عنوانًا مختلفًا لإرسال الفواتير",
        billingAddress: "عنوان الفواتير",
        billingAddressPlaceholder: "أدخل عنوان إرسال الفواتير إذا كان مختلفًا"
      }
    },
    employer: {
      step1: {
        email: "بريد إلكتروني",
        phone: "الهاتف",
        password: "كلمة المرور",
        firstName: "الاسم الأول",
        firstNamePlaceholder: "أدخل الاسم الأول",
        lastName: "الاسم الأخير",
        lastNamePlaceholder: "أدخل الاسم الأخير",
        birthday: "عيد ميلاد",
        ssn: "رقم الضمان الاجتماعي",
        ssnPlaceholder: "أدخل رقم الضمان الاجتماعي",
        itin: "رقم ITIN",
        itinPlaceholder: "أدخل رقم ITIN إن أمكن",
        emailPlaceholder: "أدخل عنوان البريد الإلكتروني",
        phonePlaceholder: "أدخل رقم الهاتف",
        passwordPlaceholder: "أدخل كلمة المرور",
        checkingEmail: "جارٍ التحقق من البريد الإلكتروني...",
        checkingPhone: "جارٍ فحص الهاتف…",
        errors: {
          firstNameRequired: "الرجاء إدخال اسمك الأول.",
          firstNameInvalid: "يجب أن يتكون الاسم الأول من حرفين على الأقل.",
          lastNameRequired: "الرجاء إدخال اسمك الأخير.",
          lastNameInvalid: "يجب أن يتكون الاسم الأخير من حرفين على الأقل.",
          emailRequired: "الرجاء إدخال عنوان البريد الإلكتروني الخاص بك.",
          emailInvalid: "أدخل بريدًا إلكترونيًا صالحًا (مثل name@example.com).",
          emailExists: "هذا البريد الإلكتروني مسجل بالفعل.",
          phoneRequired: "الرجاء إدخال رقم هاتفك المحمول.",
          phoneInvalid: "أدخل رقم هاتف محمول صالحًا مع رمز البلد (على سبيل المثال، +1 555 123 4567).",
          phoneExists: "رقم الهاتف المحمول هذا مسجل بالفعل.",
          ssnRequired: "الرجاء إدخال رقم التأمين الاجتماعي (SSN) الخاص بك.",
          ssnInvalid: "يجب أن يتكون رقم التأمين الاجتماعي (SSN) من 9 أرقام بالضبط.",
          itinInvalid: "يجب أن يتكون رقم ITIN من 9 أرقام ويبدأ بـ 9.",
          passwordRequired: "الرجاء إدخال كلمة المرور.",
          passwordInvalid: "استخدم ما لا يقل عن 8 أحرف مع العلوي والسفلي والرقم والحرف الخاص.",
          birthdayRequired: "الرجاء إدخال تاريخ ميلادك.",
          birthdayTooYoung: "يجب أن يكون عمرك {age} عامًا على الأقل."
        }
      },
      step2: {
        jobRoles: "الأدوار الوظيفية",
        industry: "الصناعة",
        selectIndustry: "اختر الصناعة",
        hearAboutUs: "أين سمعت عنا؟",
        hearAboutUsPlaceholder: "على سبيل المثال، Google، LinkedIn، Friend"
      }
    },
    worker: {
      step1: {
        email: "بريد إلكتروني",
        phone: "الهاتف",
        password: "كلمة المرور",
        firstName: "الاسم الأول",
        firstNamePlaceholder: "أدخل الاسم الأول",
        lastName: "الاسم الأخير",
        lastNamePlaceholder: "أدخل الاسم الأخير",
        birthday: "عيد ميلاد",
        ssn: "رقم الضمان الاجتماعي",
        ssnPlaceholder: "أدخل رقم الضمان الاجتماعي",
        itin: "رقم ITIN",
        itinPlaceholder: "أدخل رقم ITIN إن أمكن",
        emailPlaceholder: "أدخل عنوان البريد الإلكتروني",
        phonePlaceholder: "أدخل رقم الهاتف",
        passwordPlaceholder: "أدخل كلمة المرور"
      },
      step2: {
        jobRoles: "الأدوار الوظيفية",
        industry: "الصناعة (فئة الدور الوظيفي)",
        selectIndustry: "اختر الصناعة",
        minJobRoles: "حدد دورًا وظيفيًا واحدًا على الأقل للمتابعة.",
        selectIndustryHint: "حدد الصناعة لرؤية الأدوار الوظيفية الخاصة بها.",
        loadingRoles: "جارٍ تحميل الأدوار الوظيفية...",
        experiences: "خبرة العمل",
        addExperience: "أضف الخبرة",
        selectJobRole: "اختر الدور الوظيفي",
        years: "سنوات",
        months: "أشهر",
        days: "أيام"
      },
      step4: {
        certificates: "الشهادات",
        modal: {
          cancel: "يلغي",
          title: "إضافة شهادة",
          selectCertificate: "حدد الشهادة",
          selectCertificatePlaceholder: "اختر نوع الشهادة",
          other: "أخرى",
          customName: "اسم الشهادة",
          customNamePlaceholder: "أدخل اسم الشهادة",
          expiryDate: "تاريخ انتهاء الصلاحية (اختياري)",
          uploadFile: "تحميل ملف الشهادة",
          uploadFilePlaceholder: "انقر للتحميل أو السحب والإفلات",
          add: "أضف"
        },
        addCertificate: "إضافة شهادة",
        noCertificates: "لم تتم إضافة أي شهادات بعد"
      },
      step5: {
        documents: "المستندات",
        modal: {
          cancel: "يلغي",
          title: "إضافة مستند",
          selectDocument: "حدد نوع المستند",
          selectDocumentPlaceholder: "اختر نوع المستند",
          other: "أخرى",
          customType: "نوع الوثيقة",
          customTypePlaceholder: "أدخل نوع الوثيقة",
          frontImage: "الصورة الأمامية",
          backImage: "الصورة الخلفية",
          uploadFront: "تحميل الصورة الأمامية",
          uploadBack: "تحميل الصورة مرة أخرى",
          uploadFile: "تحميل ملف الوثيقة",
          uploadFilePlaceholder: "انقر للتحميل أو السحب والإفلات",
          add: "أضف"
        },
        addDocument: "إضافة مستند",
        noDocuments: "لم تتم إضافة أي وثائق حتى الآن"
      },
      step3: {
        licenseNumber: "رقم الترخيص",
        licenseNumberPlaceholder: "أدخل رقم رخصة القيادة",
        issueDate: "تاريخ الإصدار",
        expiryDate: "تاريخ انتهاء الصلاحية",
        frontImage: "الصورة الأمامية",
        backImage: "الصورة الخلفية",
        uploadFront: "تحميل أمام الترخيص",
        uploadBack: "تحميل الجزء الخلفي من الترخيص"
      },
      step6: {
        street: "عنوان الشارع",
        streetPlaceholder: "أدخل عنوان الشارع",
        city: "المدينة",
        cityPlaceholder: "أدخل المدينة",
        state: "الولاية/المقاطعة",
        statePlaceholder: "أدخل الولاية أو المقاطعة",
        zipCode: "الرمز البريدي/الرمز البريدي",
        zipCodePlaceholder: "أدخل الرمز البريدي أو الرمز البريدي",
        country: "البلد",
        countryPlaceholder: "أدخل البلد"
      },
      step7: {
        selectDays: "حدد الأيام المتاحة",
        days: {
          monday: "الاثنين",
          tuesday: "الثلاثاء",
          wednesday: "الأربعاء",
          thursday: "الخميس",
          friday: "الجمعة",
          saturday: "جلس",
          sunday: "الشمس"
        },
        timeWindows: "نوافذ الوقت",
        addTimeWindow: "إضافة نافذة زمنية",
        selectDay: "اختر اليوم"
      },
      step8: {
        customShifts: "التحولات المخصصة",
        addShift: "إضافة التحول",
        date: "التاريخ",
        startTime: "وقت البدء",
        endTime: "وقت النهاية",
        notes: "ملاحظات (اختياري)"
      }
    },
    admin: {
      step1: {
        email: "بريد إلكتروني",
        phone: "الهاتف",
        password: "كلمة المرور",
        firstName: "الاسم الأول",
        firstNamePlaceholder: "أدخل الاسم الأول",
        lastName: "الاسم الأخير",
        lastNamePlaceholder: "أدخل الاسم الأخير",
        birthday: "عيد ميلاد",
        ssn: "رقم الضمان الاجتماعي",
        ssnPlaceholder: "أدخل رقم الضمان الاجتماعي",
        itin: "رقم ITIN",
        itinPlaceholder: "أدخل رقم ITIN إن أمكن",
        emailPlaceholder: "أدخل عنوان البريد الإلكتروني",
        phonePlaceholder: "أدخل رقم الهاتف",
        passwordPlaceholder: "أدخل كلمة المرور"
      }
    },
    common: {
      next: "التالي",
      back: "العودة",
      skip: "تخطي",
      finish: "إنهاء",
      finishAndLogin: "إنهاء والذهاب إلى تسجيل الدخول",
      stepSaved: "تم حفظ {الخطوة} بنجاح",
      stepSkipped: "تم تخطي {الخطوة}.",
      registerFailed: "فشل التسجيل. يرجى المحاولة مرة أخرى.",
      registerSuccess: "تم الاشتراك بنجاح! إعادة التوجيه...",
      correctFields: "يرجى التصحيح: {الحقول}"
    }
  },
  fr: {
    selection: {
      worker: {
        title: "Ouvrier",
        description: "Je veux m'inscrire en tant que travailleur et prendre des quarts de travail"
      },
      title: "Inscrivez-vous en tant qu'entreprise ou travailleur",
      business: {
        title: "Affaires",
        description: "Je veux devenir une entreprise et embaucher des travailleurs"
      },
      employer: {
        title: "Employeur (pas une entreprise)",
        description: "Je souhaite adhérer en tant qu'employeur"
      },
      admin: {
        title: "Administrateur système",
        description: "Je souhaite m'inscrire en tant qu'administrateur système"
      },
      loginInstead: "Connectez-vous plutôt"
    },
    steps: {
      worker: {
        4: {
          title: "Certificats"
        },
        5: {
          title: "Documents"
        },
        1: {
          title: "Informations personnelles"
        },
        2: {
          title: "Industrie et rôles professionnels"
        },
        3: {
          title: "Permis de conduire"
        },
        6: {
          title: "Adresse"
        },
        7: {
          title: "Disponibilité générale"
        },
        8: {
          title: "Changements personnalisés"
        }
      },
      business: {
        1: {
          title: "Informations personnelles"
        },
        2: {
          title: "Type d'organisation"
        },
        3: {
          title: "Informations sur l'entreprise"
        },
        4: {
          title: "Industrie et rôles professionnels"
        }
      },
      employer: {
        1: {
          title: "Informations personnelles"
        },
        2: {
          title: "Industrie et rôles professionnels"
        }
      },
      admin: {
        1: {
          title: "Informations personnelles"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Téléphone",
        password: "Mot de passe",
        firstName: "Prénom",
        firstNamePlaceholder: "Entrez le prénom",
        lastName: "Nom de famille",
        lastNamePlaceholder: "Entrez le nom de famille",
        birthday: "Anniversaire",
        ssn: "Numéro de sécurité sociale",
        ssnPlaceholder: "Entrez le numéro de sécurité sociale",
        itin: "ITIN",
        itinPlaceholder: "Entrez l'ITIN le cas échéant",
        emailPlaceholder: "Entrez l'adresse e-mail",
        phonePlaceholder: "Entrez le numéro de téléphone",
        passwordPlaceholder: "Entrez le mot de passe"
      },
      step4: {
        jobRoles: "Rôles professionnels",
        industry: "Industrie",
        selectIndustry: "Sélectionnez l'industrie",
        hearAboutUs: "Où avez-vous entendu parler de nous ?",
        hearAboutUsPlaceholder: "par exemple, Google, LinkedIn, Ami"
      },
      step2: {
        description: "Vous créez une nouvelle organisation ou rejoignez une organisation existante ?",
        newOrganization: {
          title: "Nouvelle organisation",
          description: "Je souhaite créer une nouvelle entreprise/organisation"
        },
        existingOrganization: {
          title: "Organisation existante",
          description: "Je souhaite rejoindre une organisation existante"
        }
      },
      step3: {
        searchOrganization: "Rechercher une organisation",
        searchPlaceholder: "Rechercher par nom d'organisation...",
        noResults: "Aucune organisation trouvée. Essayez un autre terme de recherche.",
        noOrganizations: "Commencez à taper pour rechercher des organisations...",
        selectedOrganization: "Organisation sélectionnée :",
        companyName: "Nom de l'entreprise",
        companyNamePlaceholder: "Entrez le nom de l'entreprise",
        legalEntityType: "Type d'entité juridique",
        legalEntityTypePlaceholder: "par exemple, AG, GmbH, LLC",
        companyTaxId: "Numéro d'identification fiscale de l'entreprise",
        companyTaxIdPlaceholder: "Entrez le numéro d'identification fiscale",
        itin: "ITIN",
        itinPlaceholder: "Entrez l'ITIN le cas échéant",
        officialAddress: "Adresse officielle",
        officialAddressPlaceholder: "Entrez l'adresse professionnelle enregistrée",
        vatNumber: "Numéro de TVA",
        vatNumberPlaceholder: "Entrez le numéro de TVA",
        registrationNumber: "Numéro d'enregistrement",
        registrationNumberPlaceholder: "Entrez le numéro d'enregistrement de l'entreprise",
        differentBillingAddress: "Utiliser une adresse de facturation différente",
        billingAddress: "Adresse de facturation",
        billingAddressPlaceholder: "Entrez l'adresse de facturation si différente"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Téléphone",
        password: "Mot de passe",
        firstName: "Prénom",
        firstNamePlaceholder: "Entrez le prénom",
        lastName: "Nom de famille",
        lastNamePlaceholder: "Entrez le nom de famille",
        birthday: "Anniversaire",
        ssn: "Numéro de sécurité sociale",
        ssnPlaceholder: "Entrez le numéro de sécurité sociale",
        itin: "ITIN",
        itinPlaceholder: "Entrez l'ITIN le cas échéant",
        emailPlaceholder: "Entrez l'adresse e-mail",
        phonePlaceholder: "Entrez le numéro de téléphone",
        passwordPlaceholder: "Entrez le mot de passe",
        checkingEmail: "Vérification des e-mails…",
        checkingPhone: "Vérification du téléphone…",
        errors: {
          firstNameRequired: "Veuillez saisir votre prénom.",
          firstNameInvalid: "Le prénom doit être composé d'au moins 2 lettres.",
          lastNameRequired: "Veuillez entrer votre nom de famille.",
          lastNameInvalid: "Le nom de famille doit être composé d'au moins 2 lettres.",
          emailRequired: "Veuillez entrer votre adresse e-mail.",
          emailInvalid: "Saisissez une adresse e-mail valide (par exemple nom@exemple.com).",
          emailExists: "Cet email est déjà enregistré.",
          phoneRequired: "Veuillez entrer votre numéro de portable.",
          phoneInvalid: "Entrez un numéro de mobile valide avec l'indicatif du pays (par exemple +1 555 123 4567).",
          phoneExists: "Ce numéro de mobile est déjà enregistré.",
          ssnRequired: "Veuillez saisir votre SSN.",
          ssnInvalid: "Le SSN doit comporter exactement 9 chiffres.",
          itinInvalid: "L'ITIN doit comporter 9 chiffres et commencer par 9.",
          passwordRequired: "Veuillez saisir un mot de passe.",
          passwordInvalid: "Utilisez au moins 8 caractères avec des majuscules, des minuscules, un chiffre et un caractère spécial.",
          birthdayRequired: "Veuillez entrer votre anniversaire.",
          birthdayTooYoung: "Vous devez avoir au moins {age} ans."
        }
      },
      step2: {
        jobRoles: "Rôles professionnels",
        industry: "Industrie",
        selectIndustry: "Sélectionnez l'industrie",
        hearAboutUs: "Où avez-vous entendu parler de nous ?",
        hearAboutUsPlaceholder: "par exemple, Google, LinkedIn, Ami"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Téléphone",
        password: "Mot de passe",
        firstName: "Prénom",
        firstNamePlaceholder: "Entrez le prénom",
        lastName: "Nom de famille",
        lastNamePlaceholder: "Entrez le nom de famille",
        birthday: "Anniversaire",
        ssn: "Numéro de sécurité sociale",
        ssnPlaceholder: "Entrez le numéro de sécurité sociale",
        itin: "ITIN",
        itinPlaceholder: "Entrez l'ITIN le cas échéant",
        emailPlaceholder: "Entrez l'adresse e-mail",
        phonePlaceholder: "Entrez le numéro de téléphone",
        passwordPlaceholder: "Entrez le mot de passe"
      },
      step2: {
        jobRoles: "Rôles professionnels",
        industry: "Industrie (catégorie de poste)",
        selectIndustry: "Sélectionnez l'industrie",
        minJobRoles: "Sélectionnez au moins un poste pour continuer.",
        selectIndustryHint: "Sélectionnez un secteur pour voir ses rôles professionnels.",
        loadingRoles: "Chargement des fonctions…",
        experiences: "Expérience professionnelle",
        addExperience: "Ajouter de l'expérience",
        selectJobRole: "Sélectionnez un poste",
        years: "Années",
        months: "Mois",
        days: "Jours"
      },
      step4: {
        certificates: "Certificats",
        modal: {
          cancel: "Annuler",
          title: "Ajouter un certificat",
          selectCertificate: "Sélectionnez le certificat",
          selectCertificatePlaceholder: "Choisissez un type de certificat",
          other: "Autre",
          customName: "Nom du certificat",
          customNamePlaceholder: "Entrez le nom du certificat",
          expiryDate: "Date d'expiration (facultatif)",
          uploadFile: "Télécharger le fichier de certificat",
          uploadFilePlaceholder: "Cliquez pour télécharger ou glisser-déposer",
          add: "Ajouter"
        },
        addCertificate: "Ajouter un certificat",
        noCertificates: "Aucun certificat ajouté pour l'instant"
      },
      step5: {
        documents: "Documents",
        modal: {
          cancel: "Annuler",
          title: "Ajouter un document",
          selectDocument: "Sélectionnez le type de document",
          selectDocumentPlaceholder: "Choisissez un type de document",
          other: "Autre",
          customType: "Type de document",
          customTypePlaceholder: "Entrez le type de document",
          frontImage: "Image de face",
          backImage: "Image arrière",
          uploadFront: "Télécharger l'image de face",
          uploadBack: "Télécharger l'image arrière",
          uploadFile: "Télécharger un fichier de document",
          uploadFilePlaceholder: "Cliquez pour télécharger ou glisser-déposer",
          add: "Ajouter"
        },
        addDocument: "Ajouter un document",
        noDocuments: "Aucun document ajouté pour l'instant"
      },
      step3: {
        licenseNumber: "Numéro de licence",
        licenseNumberPlaceholder: "Entrez le numéro de permis de conduire",
        issueDate: "Date d'émission",
        expiryDate: "Date d'expiration",
        frontImage: "Image de face",
        backImage: "Image arrière",
        uploadFront: "Télécharger le recto de la licence",
        uploadBack: "Télécharger le dos de la licence"
      },
      step6: {
        street: "Adresse municipale",
        streetPlaceholder: "Entrez l'adresse postale",
        city: "Ville",
        cityPlaceholder: "Entrez la ville",
        state: "État/Province",
        statePlaceholder: "Entrez l'état ou la province",
        zipCode: "Code postal/code postal",
        zipCodePlaceholder: "Entrez le code postal ou postal",
        country: "Pays",
        countryPlaceholder: "Entrez le pays"
      },
      step7: {
        selectDays: "Sélectionnez les jours disponibles",
        days: {
          monday: "lundi",
          tuesday: "mar.",
          wednesday: "mer",
          thursday: "jeu.",
          friday: "vendredi",
          saturday: "Samedi",
          sunday: "Soleil"
        },
        timeWindows: "Fenêtres temporelles",
        addTimeWindow: "Ajouter une fenêtre horaire",
        selectDay: "Sélectionnez le jour"
      },
      step8: {
        customShifts: "Changements personnalisés",
        addShift: "Ajouter un décalage",
        date: "Date",
        startTime: "Heure de début",
        endTime: "Heure de fin",
        notes: "Remarques (facultatif)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Téléphone",
        password: "Mot de passe",
        firstName: "Prénom",
        firstNamePlaceholder: "Entrez le prénom",
        lastName: "Nom de famille",
        lastNamePlaceholder: "Entrez le nom de famille",
        birthday: "Anniversaire",
        ssn: "Numéro de sécurité sociale",
        ssnPlaceholder: "Entrez le numéro de sécurité sociale",
        itin: "ITIN",
        itinPlaceholder: "Entrez l'ITIN le cas échéant",
        emailPlaceholder: "Entrez l'adresse e-mail",
        phonePlaceholder: "Entrez le numéro de téléphone",
        passwordPlaceholder: "Entrez le mot de passe"
      }
    },
    common: {
      next: "Suivant",
      back: "Retour",
      skip: "Sauter",
      finish: "Terminer",
      finishAndLogin: "Terminer et accéder à la connexion",
      stepSaved: "{étape} enregistrée avec succès",
      stepSkipped: "{étape} ignorée",
      registerFailed: "L'enregistrement a échoué. Veuillez réessayer.",
      registerSuccess: "Inscription réussie ! Redirection…",
      correctFields: "Veuillez corriger : {champs}"
    }
  },
  bn: {
    selection: {
      worker: {
        title: "কর্মী",
        description: "আমি একজন কর্মী হিসেবে যোগ দিতে চাই এবং শিফট নিতে চাই"
      },
      title: "একটি ব্যবসা বা কর্মী হিসাবে সাইন আপ করুন",
      business: {
        title: "ব্যবসা",
        description: "আমি একটি ব্যবসায় যোগ দিতে চাই এবং শ্রমিক নিয়োগ করতে চাই"
      },
      employer: {
        title: "নিয়োগকর্তা (কোনও কোম্পানি নয়)",
        description: "আমি একজন নিয়োগকর্তা হিসেবে যোগ দিতে চাই"
      },
      admin: {
        title: "সিস্টেম অ্যাডমিন",
        description: "আমি একটি সিস্টেম প্রশাসক হিসাবে নিবন্ধন করতে চান"
      },
      loginInstead: "পরিবর্তে লগ ইন করুন"
    },
    steps: {
      worker: {
        4: {
          title: "সার্টিফিকেট"
        },
        5: {
          title: "নথিপত্র"
        },
        1: {
          title: "ব্যক্তিগত তথ্য"
        },
        2: {
          title: "শিল্প এবং কাজের ভূমিকা"
        },
        3: {
          title: "ড্রাইভিং লাইসেন্স"
        },
        6: {
          title: "ঠিকানা"
        },
        7: {
          title: "সাধারণ প্রাপ্যতা"
        },
        8: {
          title: "কাস্টম শিফট"
        }
      },
      business: {
        1: {
          title: "ব্যক্তিগত তথ্য"
        },
        2: {
          title: "সংগঠনের ধরন"
        },
        3: {
          title: "কোম্পানির তথ্য"
        },
        4: {
          title: "শিল্প এবং কাজের ভূমিকা"
        }
      },
      employer: {
        1: {
          title: "ব্যক্তিগত তথ্য"
        },
        2: {
          title: "শিল্প এবং কাজের ভূমিকা"
        }
      },
      admin: {
        1: {
          title: "ব্যক্তিগত তথ্য"
        }
      }
    },
    business: {
      step1: {
        email: "ইমেইল",
        phone: "ফোন",
        password: "পাসওয়ার্ড",
        firstName: "প্রথম নাম",
        firstNamePlaceholder: "প্রথম নাম লিখুন",
        lastName: "পদবি",
        lastNamePlaceholder: "পদবি লিখুন",
        birthday: "জন্মদিন",
        ssn: "এসএসএন",
        ssnPlaceholder: "সামাজিক নিরাপত্তা নম্বর লিখুন",
        itin: "আইটিআইএন",
        itinPlaceholder: "প্রযোজ্য হলে ITIN লিখুন",
        emailPlaceholder: "ইমেল ঠিকানা লিখুন",
        phonePlaceholder: "ফোন নম্বর লিখুন",
        passwordPlaceholder: "পাসওয়ার্ড লিখুন"
      },
      step4: {
        jobRoles: "কাজের ভূমিকা",
        industry: "শিল্প",
        selectIndustry: "শিল্প নির্বাচন করুন",
        hearAboutUs: "আপনি আমাদের সম্পর্কে কোথায় শুনেছেন?",
        hearAboutUsPlaceholder: "যেমন, Google, LinkedIn, Friend"
      },
      step2: {
        description: "আপনি কি একটি নতুন সংস্থা তৈরি করছেন বা বিদ্যমান একটিতে যোগ দিচ্ছেন?",
        newOrganization: {
          title: "নতুন সংগঠন",
          description: "আমি একটি নতুন ব্যবসা/সংস্থা তৈরি করতে চাই"
        },
        existingOrganization: {
          title: "বিদ্যমান সংস্থা",
          description: "আমি একটি বিদ্যমান প্রতিষ্ঠানে যোগ দিতে চাই"
        }
      },
      step3: {
        searchOrganization: "অনুসন্ধান সংস্থা",
        searchPlaceholder: "প্রতিষ্ঠানের নাম অনুসারে অনুসন্ধান করুন...",
        noResults: "কোন সংস্থা খুঁজে পাওয়া যায়নি. একটি ভিন্ন অনুসন্ধান শব্দ চেষ্টা করুন.",
        noOrganizations: "প্রতিষ্ঠানের জন্য অনুসন্ধান করতে টাইপ করা শুরু করুন...",
        selectedOrganization: "নির্বাচিত সংস্থা:",
        companyName: "কোম্পানির নাম",
        companyNamePlaceholder: "কোম্পানির নাম লিখুন",
        legalEntityType: "আইনি সত্তার ধরন",
        legalEntityTypePlaceholder: "যেমন, AG, GmbH, LLC",
        companyTaxId: "কোম্পানির ট্যাক্স আইডি",
        companyTaxIdPlaceholder: "ট্যাক্স সনাক্তকরণ নম্বর লিখুন",
        itin: "আইটিআইএন",
        itinPlaceholder: "প্রযোজ্য হলে ITIN লিখুন",
        officialAddress: "অফিসিয়াল ঠিকানা",
        officialAddressPlaceholder: "নিবন্ধিত ব্যবসার ঠিকানা লিখুন",
        vatNumber: "ভ্যাট নম্বর",
        vatNumberPlaceholder: "ভ্যাট নম্বর লিখুন",
        registrationNumber: "রেজিস্ট্রেশন নম্বর",
        registrationNumberPlaceholder: "ব্যবসা নিবন্ধন নম্বর লিখুন",
        differentBillingAddress: "ভিন্ন বিলিং ঠিকানা ব্যবহার করুন",
        billingAddress: "বিলিং ঠিকানা",
        billingAddressPlaceholder: "ভিন্ন হলে বিলিং ঠিকানা লিখুন"
      }
    },
    employer: {
      step1: {
        email: "ইমেইল",
        phone: "ফোন",
        password: "পাসওয়ার্ড",
        firstName: "প্রথম নাম",
        firstNamePlaceholder: "প্রথম নাম লিখুন",
        lastName: "পদবি",
        lastNamePlaceholder: "পদবি লিখুন",
        birthday: "জন্মদিন",
        ssn: "এসএসএন",
        ssnPlaceholder: "সামাজিক নিরাপত্তা নম্বর লিখুন",
        itin: "আইটিআইএন",
        itinPlaceholder: "প্রযোজ্য হলে ITIN লিখুন",
        emailPlaceholder: "ইমেল ঠিকানা লিখুন",
        phonePlaceholder: "ফোন নম্বর লিখুন",
        passwordPlaceholder: "পাসওয়ার্ড লিখুন",
        checkingEmail: "ইমেল চেক করা হচ্ছে...",
        checkingPhone: "ফোন পরীক্ষা করা হচ্ছে...",
        errors: {
          firstNameRequired: "আপনার প্রথম নাম লিখুন.",
          firstNameInvalid: "প্রথম নাম কমপক্ষে 2 অক্ষর হতে হবে।",
          lastNameRequired: "আপনার শেষ নাম লিখুন.",
          lastNameInvalid: "পদবি কমপক্ষে 2 অক্ষরের হতে হবে।",
          emailRequired: "আপনার ইমেল ঠিকানা লিখুন.",
          emailInvalid: "একটি বৈধ ইমেল লিখুন (যেমন name@example.com)।",
          emailExists: "এই ইমেল ইতিমধ্যে নিবন্ধিত.",
          phoneRequired: "আপনার মোবাইল নম্বর লিখুন.",
          phoneInvalid: "দেশের কোড সহ একটি বৈধ মোবাইল নম্বর লিখুন (যেমন +1 555 123 4567)।",
          phoneExists: "এই মোবাইল নম্বরটি ইতিমধ্যেই নিবন্ধিত।",
          ssnRequired: "আপনার SSN লিখুন.",
          ssnInvalid: "SSN অবশ্যই 9 সংখ্যার হতে হবে।",
          itinInvalid: "ITIN অবশ্যই 9 সংখ্যার হতে হবে এবং 9 দিয়ে শুরু হতে হবে।",
          passwordRequired: "একটি পাসওয়ার্ড লিখুন.",
          passwordInvalid: "উপরের, নিম্ন, সংখ্যা এবং একটি বিশেষ অক্ষর সহ কমপক্ষে 8 টি অক্ষর ব্যবহার করুন।",
          birthdayRequired: "আপনার জন্মদিন লিখুন.",
          birthdayTooYoung: "আপনার বয়স কমপক্ষে {age} বছর হতে হবে৷"
        }
      },
      step2: {
        jobRoles: "কাজের ভূমিকা",
        industry: "শিল্প",
        selectIndustry: "শিল্প নির্বাচন করুন",
        hearAboutUs: "আপনি আমাদের সম্পর্কে কোথায় শুনেছেন?",
        hearAboutUsPlaceholder: "যেমন, Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "ইমেইল",
        phone: "ফোন",
        password: "পাসওয়ার্ড",
        firstName: "প্রথম নাম",
        firstNamePlaceholder: "প্রথম নাম লিখুন",
        lastName: "পদবি",
        lastNamePlaceholder: "পদবি লিখুন",
        birthday: "জন্মদিন",
        ssn: "এসএসএন",
        ssnPlaceholder: "সামাজিক নিরাপত্তা নম্বর লিখুন",
        itin: "আইটিআইএন",
        itinPlaceholder: "প্রযোজ্য হলে ITIN লিখুন",
        emailPlaceholder: "ইমেল ঠিকানা লিখুন",
        phonePlaceholder: "ফোন নম্বর লিখুন",
        passwordPlaceholder: "পাসওয়ার্ড লিখুন"
      },
      step2: {
        jobRoles: "কাজের ভূমিকা",
        industry: "শিল্প (চাকরির ভূমিকা বিভাগ)",
        selectIndustry: "শিল্প নির্বাচন করুন",
        minJobRoles: "চালিয়ে যেতে কমপক্ষে 1টি কাজের ভূমিকা বেছে নিন।",
        selectIndustryHint: "কাজের ভূমিকা দেখতে একটি শিল্প নির্বাচন করুন।",
        loadingRoles: "কাজের ভূমিকা লোড হচ্ছে...",
        experiences: "কাজের অভিজ্ঞতা",
        addExperience: "অভিজ্ঞতা যোগ করুন",
        selectJobRole: "কাজের ভূমিকা নির্বাচন করুন",
        years: "বছর",
        months: "মাস",
        days: "দিন"
      },
      step4: {
        certificates: "সার্টিফিকেট",
        modal: {
          cancel: "বাতিল করুন",
          title: "সার্টিফিকেট যোগ করুন",
          selectCertificate: "শংসাপত্র নির্বাচন করুন",
          selectCertificatePlaceholder: "একটি শংসাপত্রের ধরন চয়ন করুন৷",
          other: "অন্যান্য",
          customName: "শংসাপত্রের নাম",
          customNamePlaceholder: "শংসাপত্রের নাম লিখুন",
          expiryDate: "মেয়াদ শেষ হওয়ার তারিখ (ঐচ্ছিক)",
          uploadFile: "সার্টিফিকেট ফাইল আপলোড করুন",
          uploadFilePlaceholder: "আপলোড করতে বা টেনে আনতে ক্লিক করুন",
          add: "যোগ করুন"
        },
        addCertificate: "সার্টিফিকেট যোগ করুন",
        noCertificates: "কোন শংসাপত্র এখনো যোগ করা হয়েছে"
      },
      step5: {
        documents: "নথিপত্র",
        modal: {
          cancel: "বাতিল করুন",
          title: "ডকুমেন্ট যোগ করুন",
          selectDocument: "ডকুমেন্ট টাইপ নির্বাচন করুন",
          selectDocumentPlaceholder: "একটি নথির ধরন চয়ন করুন",
          other: "অন্যান্য",
          customType: "নথির ধরন",
          customTypePlaceholder: "নথির ধরন লিখুন",
          frontImage: "সামনের ছবি",
          backImage: "ব্যাক ইমেজ",
          uploadFront: "সামনের ছবি আপলোড করুন",
          uploadBack: "ছবি ফিরে আপলোড করুন",
          uploadFile: "ডকুমেন্ট ফাইল আপলোড করুন",
          uploadFilePlaceholder: "আপলোড করতে বা টেনে আনতে ক্লিক করুন",
          add: "যোগ করুন"
        },
        addDocument: "ডকুমেন্ট যোগ করুন",
        noDocuments: "এখনও কোন নথি যোগ করা হয়েছে"
      },
      step3: {
        licenseNumber: "লাইসেন্স নম্বর",
        licenseNumberPlaceholder: "ড্রাইভিং লাইসেন্স নম্বর লিখুন",
        issueDate: "ইস্যু তারিখ",
        expiryDate: "মেয়াদ শেষ হওয়ার তারিখ",
        frontImage: "সামনের ছবি",
        backImage: "ব্যাক ইমেজ",
        uploadFront: "লাইসেন্সের সামনে আপলোড করুন",
        uploadBack: "লাইসেন্স ফিরে আপলোড করুন"
      },
      step6: {
        street: "রাস্তার ঠিকানা",
        streetPlaceholder: "রাস্তার ঠিকানা লিখুন",
        city: "শহর",
        cityPlaceholder: "শহরে প্রবেশ করুন",
        state: "রাজ্য/প্রদেশ",
        statePlaceholder: "রাজ্য বা প্রদেশ লিখুন",
        zipCode: "জিপ/পোস্টাল কোড",
        zipCodePlaceholder: "জিপ বা পোস্টাল কোড লিখুন",
        country: "দেশ",
        countryPlaceholder: "দেশে প্রবেশ করুন"
      },
      step7: {
        selectDays: "উপলভ্য দিন নির্বাচন করুন",
        days: {
          monday: "সোম",
          tuesday: "মঙ্গল",
          wednesday: "বুধ",
          thursday: "বৃহ",
          friday: "শুক্র",
          saturday: "শনি",
          sunday: "সূর্য"
        },
        timeWindows: "সময় উইন্ডোজ",
        addTimeWindow: "সময় উইন্ডো যোগ করুন",
        selectDay: "দিন নির্বাচন করুন"
      },
      step8: {
        customShifts: "কাস্টম শিফট",
        addShift: "Shift যোগ করুন",
        date: "তারিখ",
        startTime: "শুরুর সময়",
        endTime: "শেষ সময়",
        notes: "নোট (ঐচ্ছিক)"
      }
    },
    admin: {
      step1: {
        email: "ইমেইল",
        phone: "ফোন",
        password: "পাসওয়ার্ড",
        firstName: "প্রথম নাম",
        firstNamePlaceholder: "প্রথম নাম লিখুন",
        lastName: "পদবি",
        lastNamePlaceholder: "পদবি লিখুন",
        birthday: "জন্মদিন",
        ssn: "এসএসএন",
        ssnPlaceholder: "সামাজিক নিরাপত্তা নম্বর লিখুন",
        itin: "আইটিআইএন",
        itinPlaceholder: "প্রযোজ্য হলে ITIN লিখুন",
        emailPlaceholder: "ইমেল ঠিকানা লিখুন",
        phonePlaceholder: "ফোন নম্বর লিখুন",
        passwordPlaceholder: "পাসওয়ার্ড লিখুন"
      }
    },
    common: {
      next: "পরবর্তী",
      back: "ফিরে",
      skip: "এড়িয়ে যান",
      finish: "শেষ করুন",
      finishAndLogin: "শেষ করুন এবং লগইন এ যান",
      stepSaved: "{step} সফলভাবে সংরক্ষিত হয়েছে৷",
      stepSkipped: "{পদক্ষেপ} এড়িয়ে গেছে",
      registerFailed: "নিবন্ধন ব্যর্থ হয়েছে. আবার চেষ্টা করুন.",
      registerSuccess: "সাইন আপ সফল! পুনঃনির্দেশ করা হচ্ছে...",
      correctFields: "অনুগ্রহ করে সংশোধন করুন: {ক্ষেত্র}"
    }
  },
  pt: {
    selection: {
      worker: {
        title: "Trabalhador",
        description: "Quero ingressar como trabalhador e pegar turnos"
      },
      title: "Inscreva-se como empresa ou trabalhador",
      business: {
        title: "Negócios",
        description: "Quero ingressar como empresa e contratar trabalhadores"
      },
      employer: {
        title: "Empregador (não uma empresa)",
        description: "Quero ingressar como empregador"
      },
      admin: {
        title: "Administrador do sistema",
        description: "Quero me registrar como administrador do sistema"
      },
      loginInstead: "Em vez disso, faça login"
    },
    steps: {
      worker: {
        4: {
          title: "Certificados"
        },
        5: {
          title: "Documentos"
        },
        1: {
          title: "Informações pessoais"
        },
        2: {
          title: "Indústria e funções profissionais"
        },
        3: {
          title: "Carta de condução"
        },
        6: {
          title: "Endereço"
        },
        7: {
          title: "Disponibilidade Geral"
        },
        8: {
          title: "Turnos personalizados"
        }
      },
      business: {
        1: {
          title: "Informações pessoais"
        },
        2: {
          title: "Tipo de organização"
        },
        3: {
          title: "Informações da empresa"
        },
        4: {
          title: "Indústria e funções profissionais"
        }
      },
      employer: {
        1: {
          title: "Informações pessoais"
        },
        2: {
          title: "Indústria e funções profissionais"
        }
      },
      admin: {
        1: {
          title: "Informações pessoais"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telefone",
        password: "Senha",
        firstName: "Primeiro nome",
        firstNamePlaceholder: "Digite o primeiro nome",
        lastName: "Sobrenome",
        lastNamePlaceholder: "Digite o sobrenome",
        birthday: "Aniversário",
        ssn: "SSN",
        ssnPlaceholder: "Insira o número do seguro social",
        itin: "ITIN",
        itinPlaceholder: "Insira o ITIN, se aplicável",
        emailPlaceholder: "Digite o endereço de e-mail",
        phonePlaceholder: "Digite o número de telefone",
        passwordPlaceholder: "Digite a senha"
      },
      step4: {
        jobRoles: "Funções de trabalho",
        industry: "Indústria",
        selectIndustry: "Selecione o setor",
        hearAboutUs: "Onde você ouviu falar de nós?",
        hearAboutUsPlaceholder: "por exemplo, Google, LinkedIn, amigo"
      },
      step2: {
        description: "Você está criando uma nova organização ou ingressando em uma já existente?",
        newOrganization: {
          title: "Nova Organização",
          description: "Quero criar um novo negócio/organização"
        },
        existingOrganization: {
          title: "Organização Existente",
          description: "Quero ingressar em uma organização existente"
        }
      },
      step3: {
        searchOrganization: "Organização de pesquisa",
        searchPlaceholder: "Pesquisar por nome da organização...",
        noResults: "Nenhuma organização encontrada. Experimente um termo de pesquisa diferente.",
        noOrganizations: "Comece a digitar para pesquisar organizações...",
        selectedOrganization: "Organização selecionada:",
        companyName: "Nome da empresa",
        companyNamePlaceholder: "Insira o nome da empresa",
        legalEntityType: "Tipo de pessoa jurídica",
        legalEntityTypePlaceholder: "por exemplo, AG, GmbH, LLC",
        companyTaxId: "ID fiscal da empresa",
        companyTaxIdPlaceholder: "Insira o número de identificação fiscal",
        itin: "ITIN",
        itinPlaceholder: "Insira o ITIN, se aplicável",
        officialAddress: "Endereço Oficial",
        officialAddressPlaceholder: "Insira o endereço comercial registrado",
        vatNumber: "Número de IVA",
        vatNumberPlaceholder: "Insira o número de IVA",
        registrationNumber: "Número de registro",
        registrationNumberPlaceholder: "Insira o número de registro comercial",
        differentBillingAddress: "Use um endereço de cobrança diferente",
        billingAddress: "Endereço de cobrança",
        billingAddressPlaceholder: "Insira o endereço de cobrança, se for diferente"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telefone",
        password: "Senha",
        firstName: "Primeiro nome",
        firstNamePlaceholder: "Digite o primeiro nome",
        lastName: "Sobrenome",
        lastNamePlaceholder: "Digite o sobrenome",
        birthday: "Aniversário",
        ssn: "SSN",
        ssnPlaceholder: "Insira o número do seguro social",
        itin: "ITIN",
        itinPlaceholder: "Insira o ITIN, se aplicável",
        emailPlaceholder: "Digite o endereço de e-mail",
        phonePlaceholder: "Digite o número de telefone",
        passwordPlaceholder: "Digite a senha",
        checkingEmail: "Verificando e-mail…",
        checkingPhone: "Verificando telefone…",
        errors: {
          firstNameRequired: "Por favor, digite seu primeiro nome.",
          firstNameInvalid: "O primeiro nome deve ter pelo menos 2 letras.",
          lastNameRequired: "Por favor, digite seu sobrenome.",
          lastNameInvalid: "O sobrenome deve ter pelo menos 2 letras.",
          emailRequired: "Por favor, insira seu endereço de e-mail.",
          emailInvalid: "Insira um e-mail válido (por exemplo, nome@exemplo.com).",
          emailExists: "Este e-mail já está cadastrado.",
          phoneRequired: "Por favor, insira o seu número de celular.",
          phoneInvalid: "Insira um número de celular válido com código do país (por exemplo, +1 555 123 4567).",
          phoneExists: "Este número de celular já está cadastrado.",
          ssnRequired: "Por favor, insira seu SSN.",
          ssnInvalid: "O SSN deve ter exatamente 9 dígitos.",
          itinInvalid: "O ITIN deve ter 9 dígitos e começar com 9.",
          passwordRequired: "Por favor insira uma senha.",
          passwordInvalid: "Use pelo menos 8 caracteres com maiúscula, minúscula, número e um caractere especial.",
          birthdayRequired: "Por favor, insira seu aniversário.",
          birthdayTooYoung: "Você deve ter pelo menos {age} anos."
        }
      },
      step2: {
        jobRoles: "Funções de trabalho",
        industry: "Indústria",
        selectIndustry: "Selecione o setor",
        hearAboutUs: "Onde você ouviu falar de nós?",
        hearAboutUsPlaceholder: "por exemplo, Google, LinkedIn, amigo"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telefone",
        password: "Senha",
        firstName: "Primeiro nome",
        firstNamePlaceholder: "Digite o primeiro nome",
        lastName: "Sobrenome",
        lastNamePlaceholder: "Digite o sobrenome",
        birthday: "Aniversário",
        ssn: "SSN",
        ssnPlaceholder: "Insira o número do seguro social",
        itin: "ITIN",
        itinPlaceholder: "Insira o ITIN, se aplicável",
        emailPlaceholder: "Digite o endereço de e-mail",
        phonePlaceholder: "Digite o número de telefone",
        passwordPlaceholder: "Digite a senha"
      },
      step2: {
        jobRoles: "Funções de trabalho",
        industry: "Indústria (categoria de cargo)",
        selectIndustry: "Selecione o setor",
        minJobRoles: "Selecione pelo menos uma função para continuar.",
        selectIndustryHint: "Selecione um setor para ver suas funções.",
        loadingRoles: "Carregando funções…",
        experiences: "Experiência Profissional",
        addExperience: "Adicionar experiência",
        selectJobRole: "Selecione a função",
        years: "Anos",
        months: "Meses",
        days: "Dias"
      },
      step4: {
        certificates: "Certificados",
        modal: {
          cancel: "Cancelar",
          title: "Adicionar certificado",
          selectCertificate: "Selecione Certificado",
          selectCertificatePlaceholder: "Escolha um tipo de certificado",
          other: "Outro",
          customName: "Nome do certificado",
          customNamePlaceholder: "Insira o nome do certificado",
          expiryDate: "Data de validade (opcional)",
          uploadFile: "Carregar arquivo de certificado",
          uploadFilePlaceholder: "Clique para fazer upload ou arraste e solte",
          add: "Adicionar"
        },
        addCertificate: "Adicionar certificado",
        noCertificates: "Nenhum certificado adicionado ainda"
      },
      step5: {
        documents: "Documentos",
        modal: {
          cancel: "Cancelar",
          title: "Adicionar documento",
          selectDocument: "Selecione o tipo de documento",
          selectDocumentPlaceholder: "Escolha um tipo de documento",
          other: "Outro",
          customType: "Tipo de documento",
          customTypePlaceholder: "Insira o tipo de documento",
          frontImage: "Imagem frontal",
          backImage: "Imagem traseira",
          uploadFront: "Carregar imagem frontal",
          uploadBack: "Carregar imagem de volta",
          uploadFile: "Carregar arquivo de documento",
          uploadFilePlaceholder: "Clique para fazer upload ou arraste e solte",
          add: "Adicionar"
        },
        addDocument: "Adicionar documento",
        noDocuments: "Nenhum documento adicionado ainda"
      },
      step3: {
        licenseNumber: "Número de licença",
        licenseNumberPlaceholder: "Insira o número da carteira de motorista",
        issueDate: "Data de emissão",
        expiryDate: "Data de validade",
        frontImage: "Imagem frontal",
        backImage: "Imagem traseira",
        uploadFront: "Carregar frente da licença",
        uploadBack: "Carregar o verso da licença"
      },
      step6: {
        street: "Endereço",
        streetPlaceholder: "Digite o endereço",
        city: "Cidade",
        cityPlaceholder: "Digite a cidade",
        state: "Estado/Província",
        statePlaceholder: "Insira o estado ou província",
        zipCode: "CEP/Código Postal",
        zipCodePlaceholder: "Insira o CEP ou código postal",
        country: "País",
        countryPlaceholder: "Insira o país"
      },
      step7: {
        selectDays: "Selecione os dias disponíveis",
        days: {
          monday: "segunda-feira",
          tuesday: "Terça",
          wednesday: "Quarta",
          thursday: "Qui",
          friday: "Sexta-feira",
          saturday: "Sábado",
          sunday: "Sol"
        },
        timeWindows: "Janelas de tempo",
        addTimeWindow: "Adicionar janela de tempo",
        selectDay: "Selecione o dia"
      },
      step8: {
        customShifts: "Turnos personalizados",
        addShift: "Adicionar turno",
        date: "Data",
        startTime: "Hora de início",
        endTime: "Hora de término",
        notes: "Notas (opcional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telefone",
        password: "Senha",
        firstName: "Primeiro nome",
        firstNamePlaceholder: "Digite o primeiro nome",
        lastName: "Sobrenome",
        lastNamePlaceholder: "Digite o sobrenome",
        birthday: "Aniversário",
        ssn: "SSN",
        ssnPlaceholder: "Insira o número do seguro social",
        itin: "ITIN",
        itinPlaceholder: "Insira o ITIN, se aplicável",
        emailPlaceholder: "Digite o endereço de e-mail",
        phonePlaceholder: "Digite o número de telefone",
        passwordPlaceholder: "Digite a senha"
      }
    },
    common: {
      next: "Próximo",
      back: "Voltar",
      skip: "Pular",
      finish: "Concluir",
      finishAndLogin: "Conclua e vá para Login",
      stepSaved: "{step} salvo com sucesso",
      stepSkipped: "{etapa} ignorada",
      registerFailed: "Falha no registro. Por favor, tente novamente.",
      registerSuccess: "Inscrição bem-sucedida! Redirecionando…",
      correctFields: "Corrija: {fields}"
    }
  },
  id: {
    selection: {
      worker: {
        title: "Pekerja",
        description: "Saya ingin bergabung sebagai pekerja dan mengambil shift"
      },
      title: "Mendaftar sebagai bisnis atau pekerja",
      business: {
        title: "Bisnis",
        description: "Saya ingin bergabung sebagai bisnis dan mempekerjakan pekerja"
      },
      employer: {
        title: "Majikan (bukan perusahaan)",
        description: "Saya ingin bergabung sebagai pemberi kerja"
      },
      admin: {
        title: "Admin Sistem",
        description: "Saya ingin mendaftar sebagai administrator sistem"
      },
      loginInstead: "Masuk saja"
    },
    steps: {
      worker: {
        4: {
          title: "Sertifikat"
        },
        5: {
          title: "Dokumen"
        },
        1: {
          title: "Informasi Pribadi"
        },
        2: {
          title: "Peran Industri & Pekerjaan"
        },
        3: {
          title: "Surat Izin Mengemudi"
        },
        6: {
          title: "Alamat"
        },
        7: {
          title: "Ketersediaan Umum"
        },
        8: {
          title: "Pergeseran Khusus"
        }
      },
      business: {
        1: {
          title: "Informasi Pribadi"
        },
        2: {
          title: "Jenis Organisasi"
        },
        3: {
          title: "Informasi Perusahaan"
        },
        4: {
          title: "Peran Industri & Pekerjaan"
        }
      },
      employer: {
        1: {
          title: "Informasi Pribadi"
        },
        2: {
          title: "Peran Industri & Pekerjaan"
        }
      },
      admin: {
        1: {
          title: "Informasi Pribadi"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telepon",
        password: "Kata sandi",
        firstName: "Nama Depan",
        firstNamePlaceholder: "Masukkan nama depan",
        lastName: "Nama Belakang",
        lastNamePlaceholder: "Masukkan nama belakang",
        birthday: "Ulang tahun",
        ssn: "SSN",
        ssnPlaceholder: "Masukkan Nomor Jaminan Sosial",
        itin: "ITU",
        itinPlaceholder: "Masukkan ITIN jika ada",
        emailPlaceholder: "Masukkan alamat email",
        phonePlaceholder: "Masukkan nomor telepon",
        passwordPlaceholder: "Masukkan kata sandi"
      },
      step4: {
        jobRoles: "Peran Pekerjaan",
        industry: "Industri",
        selectIndustry: "Pilih industri",
        hearAboutUs: "Dari mana Anda mendengar tentang kami?",
        hearAboutUsPlaceholder: "misalnya, Google, LinkedIn, Teman"
      },
      step2: {
        description: "Apakah Anda membuat organisasi baru atau bergabung dengan organisasi yang sudah ada?",
        newOrganization: {
          title: "Organisasi Baru",
          description: "Saya ingin membuat bisnis/organisasi baru"
        },
        existingOrganization: {
          title: "Organisasi yang Ada",
          description: "Saya ingin bergabung dengan organisasi yang sudah ada"
        }
      },
      step3: {
        searchOrganization: "Organisasi Pencarian",
        searchPlaceholder: "Telusuri berdasarkan nama organisasi...",
        noResults: "Tidak ada organisasi yang ditemukan. Coba istilah pencarian lain.",
        noOrganizations: "Mulai mengetik untuk mencari organisasi...",
        selectedOrganization: "Organisasi yang Dipilih:",
        companyName: "Nama Perusahaan",
        companyNamePlaceholder: "Masukkan nama perusahaan",
        legalEntityType: "Jenis Badan Hukum",
        legalEntityTypePlaceholder: "misalnya, AG, GmbH, LLC",
        companyTaxId: "Nomor Pajak Perusahaan",
        companyTaxIdPlaceholder: "Masukkan nomor identifikasi pajak",
        itin: "ITU",
        itinPlaceholder: "Masukkan ITIN jika ada",
        officialAddress: "Alamat Resmi",
        officialAddressPlaceholder: "Masukkan alamat bisnis terdaftar",
        vatNumber: "Nomor PPN",
        vatNumberPlaceholder: "Masukkan nomor PPN",
        registrationNumber: "Nomor Registrasi",
        registrationNumberPlaceholder: "Masukkan nomor registrasi bisnis",
        differentBillingAddress: "Gunakan alamat penagihan yang berbeda",
        billingAddress: "Alamat Penagihan",
        billingAddressPlaceholder: "Masukkan alamat penagihan jika berbeda"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telepon",
        password: "Kata sandi",
        firstName: "Nama Depan",
        firstNamePlaceholder: "Masukkan nama depan",
        lastName: "Nama Belakang",
        lastNamePlaceholder: "Masukkan nama belakang",
        birthday: "Ulang tahun",
        ssn: "SSN",
        ssnPlaceholder: "Masukkan Nomor Jaminan Sosial",
        itin: "ITU",
        itinPlaceholder: "Masukkan ITIN jika ada",
        emailPlaceholder: "Masukkan alamat email",
        phonePlaceholder: "Masukkan nomor telepon",
        passwordPlaceholder: "Masukkan kata sandi",
        checkingEmail: "Memeriksa email…",
        checkingPhone: "Memeriksa telepon…",
        errors: {
          firstNameRequired: "Silakan masukkan nama depan Anda.",
          firstNameInvalid: "Nama depan minimal 2 huruf.",
          lastNameRequired: "Silakan masukkan nama belakang Anda.",
          lastNameInvalid: "Nama belakang minimal harus 2 huruf.",
          emailRequired: "Silakan masukkan alamat email Anda.",
          emailInvalid: "Masukkan email yang valid (misalnya nama@example.com).",
          emailExists: "Email ini sudah terdaftar.",
          phoneRequired: "Silakan masukkan nomor ponsel Anda.",
          phoneInvalid: "Masukkan nomor ponsel yang valid dengan kode negara (misalnya +1 555 123 4567).",
          phoneExists: "Nomor ponsel ini sudah terdaftar.",
          ssnRequired: "Silakan masukkan SSN Anda.",
          ssnInvalid: "SSN harus tepat 9 digit.",
          itinInvalid: "ITIN harus terdiri dari 9 digit dan dimulai dengan 9.",
          passwordRequired: "Silakan masukkan kata sandi.",
          passwordInvalid: "Gunakan minimal 8 karakter dengan karakter atas, bawah, angka, dan karakter khusus.",
          birthdayRequired: "Silakan masukkan tanggal lahir Anda.",
          birthdayTooYoung: "Anda harus berusia minimal {usia} tahun."
        }
      },
      step2: {
        jobRoles: "Peran Pekerjaan",
        industry: "Industri",
        selectIndustry: "Pilih industri",
        hearAboutUs: "Dari mana Anda mendengar tentang kami?",
        hearAboutUsPlaceholder: "misalnya, Google, LinkedIn, Teman"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telepon",
        password: "Kata sandi",
        firstName: "Nama Depan",
        firstNamePlaceholder: "Masukkan nama depan",
        lastName: "Nama Belakang",
        lastNamePlaceholder: "Masukkan nama belakang",
        birthday: "Ulang tahun",
        ssn: "SSN",
        ssnPlaceholder: "Masukkan Nomor Jaminan Sosial",
        itin: "ITU",
        itinPlaceholder: "Masukkan ITIN jika ada",
        emailPlaceholder: "Masukkan alamat email",
        phonePlaceholder: "Masukkan nomor telepon",
        passwordPlaceholder: "Masukkan kata sandi"
      },
      step2: {
        jobRoles: "Peran Pekerjaan",
        industry: "Industri (Kategori Peran Pekerjaan)",
        selectIndustry: "Pilih industri",
        minJobRoles: "Pilih setidaknya 1 peran pekerjaan untuk melanjutkan.",
        selectIndustryHint: "Pilih industri untuk melihat peran pekerjaannya.",
        loadingRoles: "Memuat peran pekerjaan…",
        experiences: "Pengalaman Kerja",
        addExperience: "Tambahkan Pengalaman",
        selectJobRole: "Pilih peran pekerjaan",
        years: "Bertahun-tahun",
        months: "Bulan",
        days: "hari"
      },
      step4: {
        certificates: "Sertifikat",
        modal: {
          cancel: "Membatalkan",
          title: "Tambahkan Sertifikat",
          selectCertificate: "Pilih Sertifikat",
          selectCertificatePlaceholder: "Pilih jenis sertifikat",
          other: "Lainnya",
          customName: "Nama Sertifikat",
          customNamePlaceholder: "Masukkan nama sertifikat",
          expiryDate: "Tanggal Kedaluwarsa (Opsional)",
          uploadFile: "Unggah File Sertifikat",
          uploadFilePlaceholder: "Klik untuk mengunggah atau seret dan lepas",
          add: "Tambahkan"
        },
        addCertificate: "Tambahkan Sertifikat",
        noCertificates: "Belum ada sertifikat yang ditambahkan"
      },
      step5: {
        documents: "Dokumen",
        modal: {
          cancel: "Membatalkan",
          title: "Tambahkan Dokumen",
          selectDocument: "Pilih Jenis Dokumen",
          selectDocumentPlaceholder: "Pilih jenis dokumen",
          other: "Lainnya",
          customType: "Jenis Dokumen",
          customTypePlaceholder: "Masukkan jenis dokumen",
          frontImage: "Gambar Depan",
          backImage: "Gambar Belakang",
          uploadFront: "Unggah gambar depan",
          uploadBack: "Unggah kembali gambar",
          uploadFile: "Unggah File Dokumen",
          uploadFilePlaceholder: "Klik untuk mengunggah atau seret dan lepas",
          add: "Tambahkan"
        },
        addDocument: "Tambahkan Dokumen",
        noDocuments: "Belum ada dokumen yang ditambahkan"
      },
      step3: {
        licenseNumber: "Nomor Lisensi",
        licenseNumberPlaceholder: "Masukkan nomor SIM",
        issueDate: "Tanggal Penerbitan",
        expiryDate: "Tanggal Kedaluwarsa",
        frontImage: "Gambar Depan",
        backImage: "Gambar Belakang",
        uploadFront: "Unggah bagian depan lisensi",
        uploadBack: "Unggah kembali lisensi"
      },
      step6: {
        street: "Alamat Jalan",
        streetPlaceholder: "Masukkan alamat jalan",
        city: "Kota",
        cityPlaceholder: "Masuk kota",
        state: "Negara Bagian/Provinsi",
        statePlaceholder: "Masukkan negara bagian atau provinsi",
        zipCode: "ZIP/Kode Pos",
        zipCodePlaceholder: "Masukkan ZIP atau kode pos",
        country: "Negara",
        countryPlaceholder: "Masukkan negara"
      },
      step7: {
        selectDays: "Pilih Hari Tersedia",
        days: {
          monday: "Senin",
          tuesday: "Selasa",
          wednesday: "Rabu",
          thursday: "Kam",
          friday: "Jumat",
          saturday: "Sabtu",
          sunday: "Matahari"
        },
        timeWindows: "Jendela Waktu",
        addTimeWindow: "Tambahkan Jendela Waktu",
        selectDay: "Pilih hari"
      },
      step8: {
        customShifts: "Pergeseran Khusus",
        addShift: "Tambahkan Pergeseran",
        date: "Tanggal",
        startTime: "Waktu Mulai",
        endTime: "Akhir Waktu",
        notes: "Catatan (opsional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telepon",
        password: "Kata sandi",
        firstName: "Nama Depan",
        firstNamePlaceholder: "Masukkan nama depan",
        lastName: "Nama Belakang",
        lastNamePlaceholder: "Masukkan nama belakang",
        birthday: "Ulang tahun",
        ssn: "SSN",
        ssnPlaceholder: "Masukkan Nomor Jaminan Sosial",
        itin: "ITU",
        itinPlaceholder: "Masukkan ITIN jika ada",
        emailPlaceholder: "Masukkan alamat email",
        phonePlaceholder: "Masukkan nomor telepon",
        passwordPlaceholder: "Masukkan kata sandi"
      }
    },
    common: {
      next: "Berikutnya",
      back: "Kembali",
      skip: "Lewati",
      finish: "Selesai",
      finishAndLogin: "Selesai & Masuk ke Login",
      stepSaved: "{step} berhasil disimpan",
      stepSkipped: "{langkah} dilewati",
      registerFailed: "Pendaftaran gagal. Silakan coba lagi.",
      registerSuccess: "Pendaftaran berhasil! Mengarahkan…",
      correctFields: "Harap perbaiki: {fields}"
    }
  },
  ur: {
    selection: {
      worker: {
        title: "ورکر",
        description: "میں ایک کارکن کے طور پر شامل ہونا چاہتا ہوں اور شفٹوں کو اٹھانا چاہتا ہوں۔"
      },
      title: "ایک کاروبار یا کارکن کے طور پر سائن اپ کریں۔",
      business: {
        title: "کاروبار",
        description: "میں ایک کاروبار کے طور پر شامل ہونا چاہتا ہوں اور کارکنوں کی خدمات حاصل کرنا چاہتا ہوں۔"
      },
      employer: {
        title: "آجر (کمپنی نہیں)",
        description: "میں ایک آجر کے طور پر شامل ہونا چاہتا ہوں۔"
      },
      admin: {
        title: "سسٹم ایڈمن",
        description: "میں سسٹم ایڈمنسٹریٹر کے طور پر رجسٹر ہونا چاہتا ہوں۔"
      },
      loginInstead: "اس کے بجائے لاگ ان کریں۔"
    },
    steps: {
      worker: {
        4: {
          title: "سرٹیفکیٹس"
        },
        5: {
          title: "دستاویزات"
        },
        1: {
          title: "ذاتی معلومات"
        },
        2: {
          title: "صنعت اور ملازمت کے کردار"
        },
        3: {
          title: "ڈرائیونگ لائسنس"
        },
        6: {
          title: "پتہ"
        },
        7: {
          title: "عام دستیابی"
        },
        8: {
          title: "اپنی مرضی کی شفٹیں"
        }
      },
      business: {
        1: {
          title: "ذاتی معلومات"
        },
        2: {
          title: "تنظیم کی قسم"
        },
        3: {
          title: "کمپنی کی معلومات"
        },
        4: {
          title: "صنعت اور ملازمت کے کردار"
        }
      },
      employer: {
        1: {
          title: "ذاتی معلومات"
        },
        2: {
          title: "صنعت اور ملازمت کے کردار"
        }
      },
      admin: {
        1: {
          title: "ذاتی معلومات"
        }
      }
    },
    business: {
      step1: {
        email: "ای میل",
        phone: "فون",
        password: "پاس ورڈ",
        firstName: "پہلا نام",
        firstNamePlaceholder: "پہلا نام درج کریں۔",
        lastName: "آخری نام",
        lastNamePlaceholder: "آخری نام درج کریں۔",
        birthday: "سالگرہ",
        ssn: "SSN",
        ssnPlaceholder: "سوشل سیکورٹی نمبر درج کریں۔",
        itin: "ITIN",
        itinPlaceholder: "اگر قابل اطلاق ہو تو ITIN درج کریں۔",
        emailPlaceholder: "ای میل ایڈریس درج کریں۔",
        phonePlaceholder: "فون نمبر درج کریں۔",
        passwordPlaceholder: "پاس ورڈ درج کریں۔"
      },
      step4: {
        jobRoles: "ملازمت کے کردار",
        industry: "صنعت",
        selectIndustry: "صنعت کو منتخب کریں۔",
        hearAboutUs: "آپ نے ہمارے بارے میں کہاں سنا؟",
        hearAboutUsPlaceholder: "مثال کے طور پر، Google، LinkedIn، Friend"
      },
      step2: {
        description: "کیا آپ ایک نئی تنظیم بنا رہے ہیں یا کسی موجودہ میں شامل ہو رہے ہیں؟",
        newOrganization: {
          title: "نئی تنظیم",
          description: "میں ایک نیا کاروبار/تنظیم بنانا چاہتا ہوں۔"
        },
        existingOrganization: {
          title: "موجودہ تنظیم",
          description: "میں ایک موجودہ تنظیم میں شامل ہونا چاہتا ہوں۔"
        }
      },
      step3: {
        searchOrganization: "تلاش کی تنظیم",
        searchPlaceholder: "تنظیم کے نام سے تلاش کریں...",
        noResults: "کوئی تنظیم نہیں ملی۔ تلاش کی ایک مختلف اصطلاح آزمائیں۔",
        noOrganizations: "تنظیموں کو تلاش کرنے کے لیے ٹائپ کرنا شروع کریں...",
        selectedOrganization: "منتخب تنظیم:",
        companyName: "کمپنی کا نام",
        companyNamePlaceholder: "کمپنی کا نام درج کریں۔",
        legalEntityType: "قانونی ہستی کی قسم",
        legalEntityTypePlaceholder: "جیسے، AG, GmbH, LLC",
        companyTaxId: "کمپنی ٹیکس ID",
        companyTaxIdPlaceholder: "ٹیکس شناختی نمبر درج کریں۔",
        itin: "ITIN",
        itinPlaceholder: "اگر قابل اطلاق ہو تو ITIN درج کریں۔",
        officialAddress: "سرکاری پتہ",
        officialAddressPlaceholder: "رجسٹرڈ کاروباری پتہ درج کریں۔",
        vatNumber: "VAT نمبر",
        vatNumberPlaceholder: "VAT نمبر درج کریں۔",
        registrationNumber: "رجسٹریشن نمبر",
        registrationNumberPlaceholder: "کاروبار کا رجسٹریشن نمبر درج کریں۔",
        differentBillingAddress: "مختلف بلنگ ایڈریس استعمال کریں۔",
        billingAddress: "بلنگ کا پتہ",
        billingAddressPlaceholder: "بلنگ کا پتہ درج کریں اگر مختلف ہو۔"
      }
    },
    employer: {
      step1: {
        email: "ای میل",
        phone: "فون",
        password: "پاس ورڈ",
        firstName: "پہلا نام",
        firstNamePlaceholder: "پہلا نام درج کریں۔",
        lastName: "آخری نام",
        lastNamePlaceholder: "آخری نام درج کریں۔",
        birthday: "سالگرہ",
        ssn: "SSN",
        ssnPlaceholder: "سوشل سیکورٹی نمبر درج کریں۔",
        itin: "ITIN",
        itinPlaceholder: "اگر قابل اطلاق ہو تو ITIN درج کریں۔",
        emailPlaceholder: "ای میل ایڈریس درج کریں۔",
        phonePlaceholder: "فون نمبر درج کریں۔",
        passwordPlaceholder: "پاس ورڈ درج کریں۔",
        checkingEmail: "ای میل چیک کر رہا ہے…",
        checkingPhone: "فون چیک کیا جا رہا ہے…",
        errors: {
          firstNameRequired: "براہ کرم اپنا پہلا نام درج کریں۔",
          firstNameInvalid: "پہلا نام کم از کم 2 حروف کا ہونا چاہیے۔",
          lastNameRequired: "براہ کرم اپنا آخری نام درج کریں۔",
          lastNameInvalid: "آخری نام کم از کم 2 حروف کا ہونا چاہیے۔",
          emailRequired: "براہ کرم اپنا ای میل ایڈریس درج کریں۔",
          emailInvalid: "ایک درست ای میل درج کریں (جیسے name@example.com)۔",
          emailExists: "یہ ای میل پہلے ہی رجسٹرڈ ہے۔",
          phoneRequired: "براہ کرم اپنا موبائل نمبر درج کریں۔",
          phoneInvalid: "ملک کے کوڈ کے ساتھ ایک درست موبائل نمبر درج کریں (جیسے +1 555 123 4567)۔",
          phoneExists: "یہ موبائل نمبر پہلے سے رجسٹرڈ ہے۔",
          ssnRequired: "براہ کرم اپنا SSN درج کریں۔",
          ssnInvalid: "SSN بالکل 9 ہندسوں کا ہونا چاہیے۔",
          itinInvalid: "ITIN 9 ہندسوں کا ہونا چاہیے اور 9 سے شروع ہونا چاہیے۔",
          passwordRequired: "براہ کرم پاس ورڈ درج کریں۔",
          passwordInvalid: "کم از کم 8 حروف کا استعمال کریں جس میں اوپری، نچلے، نمبر، اور ایک خاص کردار ہوں۔",
          birthdayRequired: "براہ کرم اپنی سالگرہ درج کریں۔",
          birthdayTooYoung: "آپ کی عمر کم از کم {عمر} سال ہونی چاہیے۔"
        }
      },
      step2: {
        jobRoles: "ملازمت کے کردار",
        industry: "صنعت",
        selectIndustry: "صنعت کو منتخب کریں۔",
        hearAboutUs: "آپ نے ہمارے بارے میں کہاں سنا؟",
        hearAboutUsPlaceholder: "مثال کے طور پر، Google، LinkedIn، Friend"
      }
    },
    worker: {
      step1: {
        email: "ای میل",
        phone: "فون",
        password: "پاس ورڈ",
        firstName: "پہلا نام",
        firstNamePlaceholder: "پہلا نام درج کریں۔",
        lastName: "آخری نام",
        lastNamePlaceholder: "آخری نام درج کریں۔",
        birthday: "سالگرہ",
        ssn: "SSN",
        ssnPlaceholder: "سوشل سیکورٹی نمبر درج کریں۔",
        itin: "ITIN",
        itinPlaceholder: "اگر قابل اطلاق ہو تو ITIN درج کریں۔",
        emailPlaceholder: "ای میل ایڈریس درج کریں۔",
        phonePlaceholder: "فون نمبر درج کریں۔",
        passwordPlaceholder: "پاس ورڈ درج کریں۔"
      },
      step2: {
        jobRoles: "ملازمت کے کردار",
        industry: "صنعت (ملازمت کے کردار کا زمرہ)",
        selectIndustry: "صنعت کو منتخب کریں۔",
        minJobRoles: "جاری رکھنے کے لیے کم از کم 1 ملازمت کا کردار منتخب کریں۔",
        selectIndustryHint: "کسی صنعت کو اس کے کام کے کردار دیکھنے کے لیے منتخب کریں۔",
        loadingRoles: "ملازمت کے کردار لوڈ ہو رہے ہیں…",
        experiences: "کام کا تجربہ",
        addExperience: "تجربہ شامل کریں۔",
        selectJobRole: "ملازمت کا کردار منتخب کریں۔",
        years: "سال",
        months: "مہینوں",
        days: "دن"
      },
      step4: {
        certificates: "سرٹیفکیٹس",
        modal: {
          cancel: "منسوخ کریں۔",
          title: "سرٹیفکیٹ شامل کریں۔",
          selectCertificate: "سرٹیفکیٹ منتخب کریں۔",
          selectCertificatePlaceholder: "سرٹیفکیٹ کی قسم کا انتخاب کریں۔",
          other: "دیگر",
          customName: "سرٹیفکیٹ کا نام",
          customNamePlaceholder: "سرٹیفکیٹ کا نام درج کریں۔",
          expiryDate: "میعاد ختم ہونے کی تاریخ (اختیاری)",
          uploadFile: "سرٹیفکیٹ فائل اپ لوڈ کریں۔",
          uploadFilePlaceholder: "اپ لوڈ کرنے یا ڈریگ اینڈ ڈراپ کرنے کے لیے کلک کریں۔",
          add: "شامل کریں۔"
        },
        addCertificate: "سرٹیفکیٹ شامل کریں۔",
        noCertificates: "ابھی تک کوئی سرٹیفکیٹ شامل نہیں کیا گیا ہے۔"
      },
      step5: {
        documents: "دستاویزات",
        modal: {
          cancel: "منسوخ کریں۔",
          title: "دستاویز شامل کریں۔",
          selectDocument: "دستاویز کی قسم منتخب کریں۔",
          selectDocumentPlaceholder: "دستاویز کی قسم منتخب کریں۔",
          other: "دیگر",
          customType: "دستاویز کی قسم",
          customTypePlaceholder: "دستاویز کی قسم درج کریں۔",
          frontImage: "سامنے کی تصویر",
          backImage: "پیچھے کی تصویر",
          uploadFront: "سامنے کی تصویر اپ لوڈ کریں۔",
          uploadBack: "واپس تصویر اپ لوڈ کریں۔",
          uploadFile: "دستاویز فائل اپ لوڈ کریں۔",
          uploadFilePlaceholder: "اپ لوڈ کرنے یا ڈریگ اینڈ ڈراپ کرنے کے لیے کلک کریں۔",
          add: "شامل کریں۔"
        },
        addDocument: "دستاویز شامل کریں۔",
        noDocuments: "ابھی تک کوئی دستاویزات شامل نہیں کی گئیں۔"
      },
      step3: {
        licenseNumber: "لائسنس نمبر",
        licenseNumberPlaceholder: "ڈرائیونگ لائسنس نمبر درج کریں۔",
        issueDate: "جاری ہونے کی تاریخ",
        expiryDate: "میعاد ختم ہونے کی تاریخ",
        frontImage: "سامنے کی تصویر",
        backImage: "پیچھے کی تصویر",
        uploadFront: "لائسنس کے سامنے اپ لوڈ کریں۔",
        uploadBack: "لائسنس کا بیک اپ لوڈ کریں۔"
      },
      step6: {
        street: "گلی کا پتہ",
        streetPlaceholder: "گلی کا پتہ درج کریں۔",
        city: "شہر",
        cityPlaceholder: "شہر میں داخل ہوں۔",
        state: "ریاست/صوبہ",
        statePlaceholder: "ریاست یا صوبہ درج کریں۔",
        zipCode: "زپ/پوسٹل کوڈ",
        zipCodePlaceholder: "زپ یا پوسٹل کوڈ درج کریں۔",
        country: "ملک",
        countryPlaceholder: "ملک میں داخل ہوں۔"
      },
      step7: {
        selectDays: "دستیاب دن منتخب کریں۔",
        days: {
          monday: "پیر",
          tuesday: "منگل",
          wednesday: "بدھ",
          thursday: "جمعرات",
          friday: "جمعہ",
          saturday: "سات",
          sunday: "سورج"
        },
        timeWindows: "ٹائم ونڈوز",
        addTimeWindow: "ٹائم ونڈو شامل کریں۔",
        selectDay: "دن منتخب کریں۔"
      },
      step8: {
        customShifts: "اپنی مرضی کی شفٹیں",
        addShift: "شفٹ شامل کریں۔",
        date: "تاریخ",
        startTime: "آغاز کا وقت",
        endTime: "اختتامی وقت",
        notes: "نوٹس (اختیاری)"
      }
    },
    admin: {
      step1: {
        email: "ای میل",
        phone: "فون",
        password: "پاس ورڈ",
        firstName: "پہلا نام",
        firstNamePlaceholder: "پہلا نام درج کریں۔",
        lastName: "آخری نام",
        lastNamePlaceholder: "آخری نام درج کریں۔",
        birthday: "سالگرہ",
        ssn: "SSN",
        ssnPlaceholder: "سوشل سیکورٹی نمبر درج کریں۔",
        itin: "ITIN",
        itinPlaceholder: "اگر قابل اطلاق ہو تو ITIN درج کریں۔",
        emailPlaceholder: "ای میل ایڈریس درج کریں۔",
        phonePlaceholder: "فون نمبر درج کریں۔",
        passwordPlaceholder: "پاس ورڈ درج کریں۔"
      }
    },
    common: {
      next: "اگلا",
      back: "پیچھے",
      skip: "چھوڑیں۔",
      finish: "ختم کرنا",
      finishAndLogin: "ختم کریں اور لاگ ان پر جائیں۔",
      stepSaved: "{step} کامیابی کے ساتھ محفوظ ہو گیا۔",
      stepSkipped: "{step} چھوڑ دیا گیا۔",
      registerFailed: "رجسٹریشن ناکام ہو گئی۔ براہ کرم دوبارہ کوشش کریں۔",
      registerSuccess: "سائن اپ کامیاب! ری ڈائریکٹ ہو رہا ہے…",
      correctFields: "براہ کرم درست کریں: {fields}"
    }
  },
  ru: {
    selection: {
      worker: {
        title: "Рабочий",
        description: "Я хочу присоединиться в качестве работника и работать посменно"
      },
      title: "Зарегистрируйтесь как бизнес или работник",
      business: {
        title: "Бизнес",
        description: "Я хочу присоединиться как предприниматель и нанять работников"
      },
      employer: {
        title: "Работодатель (не компания)",
        description: "Я хочу присоединиться в качестве работодателя"
      },
      admin: {
        title: "Системный администратор",
        description: "Я хочу зарегистрироваться в качестве системного администратора"
      },
      loginInstead: "Вместо этого войдите в систему"
    },
    steps: {
      worker: {
        4: {
          title: "Сертификаты"
        },
        5: {
          title: "Документы"
        },
        1: {
          title: "Личная информация"
        },
        2: {
          title: "Отрасль и должностные обязанности"
        },
        3: {
          title: "Водительские права"
        },
        6: {
          title: "Адрес"
        },
        7: {
          title: "Общая доступность"
        },
        8: {
          title: "Пользовательские смены"
        }
      },
      business: {
        1: {
          title: "Личная информация"
        },
        2: {
          title: "Тип организации"
        },
        3: {
          title: "Информация о компании"
        },
        4: {
          title: "Отрасль и должностные обязанности"
        }
      },
      employer: {
        1: {
          title: "Личная информация"
        },
        2: {
          title: "Отрасль и должностные обязанности"
        }
      },
      admin: {
        1: {
          title: "Личная информация"
        }
      }
    },
    business: {
      step1: {
        email: "Электронная почта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "Имя",
        firstNamePlaceholder: "Введите имя",
        lastName: "Фамилия",
        lastNamePlaceholder: "Введите фамилию",
        birthday: "День Рождения",
        ssn: "ССН",
        ssnPlaceholder: "Введите номер социального страхования",
        itin: "ИНН",
        itinPlaceholder: "Введите ITIN, если применимо",
        emailPlaceholder: "Введите адрес электронной почты",
        phonePlaceholder: "Введите номер телефона",
        passwordPlaceholder: "Введите пароль"
      },
      step4: {
        jobRoles: "Должностные обязанности",
        industry: "Промышленность",
        selectIndustry: "Выберите отрасль",
        hearAboutUs: "Откуда вы узнали о нас?",
        hearAboutUsPlaceholder: "например, Google, LinkedIn, Друг"
      },
      step2: {
        description: "Вы создаете новую организацию или присоединяетесь к уже существующей?",
        newOrganization: {
          title: "Новая организация",
          description: "Я хочу создать новый бизнес/организацию"
        },
        existingOrganization: {
          title: "Существующая организация",
          description: "Я хочу присоединиться к существующей организации"
        }
      },
      step3: {
        searchOrganization: "Поисковая организация",
        searchPlaceholder: "Поиск по названию организации...",
        noResults: "Организации не найдены. Попробуйте другой поисковый запрос.",
        noOrganizations: "Начните вводить текст для поиска организаций...",
        selectedOrganization: "Выбранная организация:",
        companyName: "Название компании",
        companyNamePlaceholder: "Введите название компании",
        legalEntityType: "Тип юридического лица",
        legalEntityTypePlaceholder: "например, AG, GmbH, LLC",
        companyTaxId: "Налоговый идентификатор компании",
        companyTaxIdPlaceholder: "Введите идентификационный номер налогоплательщика",
        itin: "ИНН",
        itinPlaceholder: "Введите ITIN, если применимо",
        officialAddress: "Официальный адрес",
        officialAddressPlaceholder: "Введите зарегистрированный юридический адрес",
        vatNumber: "Номер НДС",
        vatNumberPlaceholder: "Введите номер НДС",
        registrationNumber: "Регистрационный номер",
        registrationNumberPlaceholder: "Введите регистрационный номер компании",
        differentBillingAddress: "Использовать другой платежный адрес",
        billingAddress: "Платежный адрес",
        billingAddressPlaceholder: "Введите платежный адрес, если он отличается"
      }
    },
    employer: {
      step1: {
        email: "Электронная почта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "Имя",
        firstNamePlaceholder: "Введите имя",
        lastName: "Фамилия",
        lastNamePlaceholder: "Введите фамилию",
        birthday: "День Рождения",
        ssn: "ССН",
        ssnPlaceholder: "Введите номер социального страхования",
        itin: "ИНН",
        itinPlaceholder: "Введите ITIN, если применимо",
        emailPlaceholder: "Введите адрес электронной почты",
        phonePlaceholder: "Введите номер телефона",
        passwordPlaceholder: "Введите пароль",
        checkingEmail: "Проверка электронной почты…",
        checkingPhone: "Проверка телефона…",
        errors: {
          firstNameRequired: "Пожалуйста, введите свое имя.",
          firstNameInvalid: "Имя должно состоять минимум из 2 букв.",
          lastNameRequired: "Пожалуйста, введите свою фамилию.",
          lastNameInvalid: "Фамилия должна состоять минимум из 2 букв.",
          emailRequired: "Пожалуйста, введите свой адрес электронной почты.",
          emailInvalid: "Введите действительный адрес электронной почты (например, name@example.com).",
          emailExists: "Этот адрес электронной почты уже зарегистрирован.",
          phoneRequired: "Пожалуйста, введите номер вашего мобильного телефона.",
          phoneInvalid: "Введите действительный номер мобильного телефона с кодом страны (например, +1 555 123 4567).",
          phoneExists: "Этот номер мобильного телефона уже зарегистрирован.",
          ssnRequired: "Пожалуйста, введите свой SSN.",
          ssnInvalid: "SSN должен состоять ровно из 9 цифр.",
          itinInvalid: "ITIN должен состоять из 9 цифр и начинаться с 9.",
          passwordRequired: "Пожалуйста, введите пароль.",
          passwordInvalid: "Используйте не менее 8 символов, включая верхний, нижний, цифровой и специальный символ.",
          birthdayRequired: "Пожалуйста, введите свой день рождения.",
          birthdayTooYoung: "Вам должно быть не менее {age} лет."
        }
      },
      step2: {
        jobRoles: "Должностные обязанности",
        industry: "Промышленность",
        selectIndustry: "Выберите отрасль",
        hearAboutUs: "Откуда вы узнали о нас?",
        hearAboutUsPlaceholder: "например, Google, LinkedIn, Друг"
      }
    },
    worker: {
      step1: {
        email: "Электронная почта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "Имя",
        firstNamePlaceholder: "Введите имя",
        lastName: "Фамилия",
        lastNamePlaceholder: "Введите фамилию",
        birthday: "День Рождения",
        ssn: "ССН",
        ssnPlaceholder: "Введите номер социального страхования",
        itin: "ИНН",
        itinPlaceholder: "Введите ITIN, если применимо",
        emailPlaceholder: "Введите адрес электронной почты",
        phonePlaceholder: "Введите номер телефона",
        passwordPlaceholder: "Введите пароль"
      },
      step2: {
        jobRoles: "Должностные обязанности",
        industry: "Отрасль (категория должностей)",
        selectIndustry: "Выберите отрасль",
        minJobRoles: "Чтобы продолжить, выберите хотя бы одну должность.",
        selectIndustryHint: "Выберите отрасль, чтобы увидеть ее должностные обязанности.",
        loadingRoles: "Загрузка должностей…",
        experiences: "Опыт работы",
        addExperience: "Добавить опыт",
        selectJobRole: "Выберите должность",
        years: "Годы",
        months: "Месяцы",
        days: "Дни"
      },
      step4: {
        certificates: "Сертификаты",
        modal: {
          cancel: "Отмена",
          title: "Добавить сертификат",
          selectCertificate: "Выберите сертификат",
          selectCertificatePlaceholder: "Выберите тип сертификата",
          other: "Другое",
          customName: "Имя сертификата",
          customNamePlaceholder: "Введите имя сертификата",
          expiryDate: "Дата истечения срока действия (необязательно)",
          uploadFile: "Загрузить файл сертификата",
          uploadFilePlaceholder: "Нажмите, чтобы загрузить или перетащите",
          add: "Добавить"
        },
        addCertificate: "Добавить сертификат",
        noCertificates: "Сертификаты пока не добавлены"
      },
      step5: {
        documents: "Документы",
        modal: {
          cancel: "Отмена",
          title: "Добавить документ",
          selectDocument: "Выберите тип документа",
          selectDocumentPlaceholder: "Выберите тип документа",
          other: "Другое",
          customType: "Тип документа",
          customTypePlaceholder: "Введите тип документа",
          frontImage: "Переднее изображение",
          backImage: "Заднее изображение",
          uploadFront: "Загрузите изображение спереди",
          uploadBack: "Загрузить обратное изображение",
          uploadFile: "Загрузить файл документа",
          uploadFilePlaceholder: "Нажмите, чтобы загрузить или перетащите",
          add: "Добавить"
        },
        addDocument: "Добавить документ",
        noDocuments: "Документы пока не добавлены"
      },
      step3: {
        licenseNumber: "Номер лицензии",
        licenseNumberPlaceholder: "Введите номер водительского удостоверения",
        issueDate: "Дата выпуска",
        expiryDate: "Дата истечения срока действия",
        frontImage: "Переднее изображение",
        backImage: "Заднее изображение",
        uploadFront: "Загрузите лицевую сторону лицензии",
        uploadBack: "Загрузить обратную версию лицензии"
      },
      step6: {
        street: "Адрес улицы",
        streetPlaceholder: "Введите адрес",
        city: "Город",
        cityPlaceholder: "Введите город",
        state: "Штат/Провинция",
        statePlaceholder: "Введите штат или провинцию",
        zipCode: "Почтовый индекс",
        zipCodePlaceholder: "Введите почтовый индекс или почтовый индекс",
        country: "Страна",
        countryPlaceholder: "Введите страну"
      },
      step7: {
        selectDays: "Выберите доступные дни",
        days: {
          monday: "Пн.",
          tuesday: "Вт",
          wednesday: "ср.",
          thursday: "Чт",
          friday: "Пт",
          saturday: "Суббота",
          sunday: "Солнце"
        },
        timeWindows: "Временные окна",
        addTimeWindow: "Добавить временное окно",
        selectDay: "Выберите день"
      },
      step8: {
        customShifts: "Пользовательские смены",
        addShift: "Добавить смену",
        date: "Дата",
        startTime: "Время начала",
        endTime: "Конец Времени",
        notes: "Примечания (необязательно)"
      }
    },
    admin: {
      step1: {
        email: "Электронная почта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "Имя",
        firstNamePlaceholder: "Введите имя",
        lastName: "Фамилия",
        lastNamePlaceholder: "Введите фамилию",
        birthday: "День Рождения",
        ssn: "ССН",
        ssnPlaceholder: "Введите номер социального страхования",
        itin: "ИНН",
        itinPlaceholder: "Введите ITIN, если применимо",
        emailPlaceholder: "Введите адрес электронной почты",
        phonePlaceholder: "Введите номер телефона",
        passwordPlaceholder: "Введите пароль"
      }
    },
    common: {
      next: "Следующий",
      back: "Назад",
      skip: "Пропустить",
      finish: "Готово",
      finishAndLogin: "Завершить и перейти к входу",
      stepSaved: "{шаг} успешно сохранен.",
      stepSkipped: "{шаг} пропущен",
      registerFailed: "Регистрация не удалась. Пожалуйста, попробуйте еще раз.",
      registerSuccess: "Регистрация прошла успешно! Перенаправление…",
      correctFields: "Пожалуйста, исправьте: {поля}"
    }
  },
  de: {
    business: {
      step1: {
        email: "E-Mail",
        phone: "Telefon",
        password: "Passwort",
        firstName: "Vorname",
        firstNamePlaceholder: "Vorname eingeben",
        lastName: "Nachname",
        lastNamePlaceholder: "Nachname eingeben",
        birthday: "Geburtstag",
        ssn: "Sozialversicherungsnummer",
        ssnPlaceholder: "Sozialversicherungsnummer eingeben",
        itin: "ITIN",
        itinPlaceholder: "ITIN eingeben, falls zutreffend",
        emailPlaceholder: "E-Mail-Adresse eingeben",
        phonePlaceholder: "Telefonnummer eingeben",
        passwordPlaceholder: "Passwort eingeben"
      },
      step2: {
        description: "Erstellen Sie eine neue Organisation oder treten Sie einer bestehenden bei?",
        newOrganization: {
          title: "Neue Organisation",
          description: "Ich möchte ein neues Unternehmen/eine neue Organisation erstellen"
        },
        existingOrganization: {
          title: "Bestehende Organisation",
          description: "Ich möchte einer bestehenden Organisation beitreten"
        }
      },
      step3: {
        searchOrganization: "Organisation suchen",
        searchPlaceholder: "Nach Organisationsname suchen...",
        noResults: "Keine Organisationen gefunden. Versuchen Sie einen anderen Suchbegriff.",
        noOrganizations: "Beginnen Sie mit der Eingabe, um nach Organisationen zu suchen...",
        selectedOrganization: "Ausgewählte Organisation:",
        companyName: "Firmenname",
        companyNamePlaceholder: "Firmenname eingeben",
        legalEntityType: "Rechtsform",
        legalEntityTypePlaceholder: "z. B. AG, GmbH, LLC",
        companyTaxId: "Steuernummer",
        companyTaxIdPlaceholder: "Steueridentifikationsnummer eingeben",
        itin: "ITIN",
        itinPlaceholder: "ITIN eingeben, falls zutreffend",
        officialAddress: "Offizielle Adresse",
        officialAddressPlaceholder: "Registrierte Geschäftsadresse eingeben",
        vatNumber: "Umsatzsteuer-ID",
        vatNumberPlaceholder: "Umsatzsteuer-ID eingeben",
        registrationNumber: "Handelsregisternummer",
        registrationNumberPlaceholder: "Handelsregisternummer eingeben",
        differentBillingAddress: "Andere Rechnungsadresse verwenden",
        billingAddress: "Rechnungsadresse",
        billingAddressPlaceholder: "Rechnungsadresse eingeben, falls abweichend"
      },
      step4: {
        industry: "Branche",
        selectIndustry: "Branche auswählen",
        jobRoles: "Jobrollen",
        hearAboutUs: "Wo haben Sie von uns erfahren?",
        hearAboutUsPlaceholder: "z. B. Google, LinkedIn, Freund"
      }
    },
    employer: {
      step1: {
        email: "E-Mail",
        phone: "Telefon",
        password: "Passwort",
        firstName: "Vorname",
        firstNamePlaceholder: "Vorname eingeben",
        lastName: "Nachname",
        lastNamePlaceholder: "Nachname eingeben",
        birthday: "Geburtstag",
        ssn: "Sozialversicherungsnummer",
        ssnPlaceholder: "Sozialversicherungsnummer eingeben",
        itin: "ITIN",
        itinPlaceholder: "ITIN eingeben, falls zutreffend",
        emailPlaceholder: "E-Mail-Adresse eingeben",
        phonePlaceholder: "Telefonnummer eingeben",
        passwordPlaceholder: "Passwort eingeben",
        checkingEmail: "E-Mail wird geprüft…",
        checkingPhone: "Telefon wird geprüft…",
        errors: {
          firstNameRequired: "Bitte geben Sie Ihren Vornamen ein.",
          firstNameInvalid: "Der Vorname muss mindestens 2 Buchstaben haben.",
          lastNameRequired: "Bitte geben Sie Ihren Nachnamen ein.",
          lastNameInvalid: "Der Nachname muss mindestens 2 Buchstaben haben.",
          emailRequired: "Bitte geben Sie Ihre E-Mail-Adresse ein.",
          emailInvalid: "Gültige E-Mail eingeben (z. B. name@example.com).",
          emailExists: "Diese E-Mail ist bereits registriert.",
          phoneRequired: "Bitte geben Sie Ihre Handynummer ein.",
          phoneInvalid: "Gültige Nummer mit Ländervorwahl eingeben (z. B. +49 170 1234567).",
          phoneExists: "Diese Handynummer ist bereits registriert.",
          ssnRequired: "Bitte geben Sie Ihre SSN ein.",
          ssnInvalid: "Die SSN muss genau 9 Ziffern haben.",
          itinInvalid: "Die ITIN muss 9 Ziffern haben und mit 9 beginnen.",
          passwordRequired: "Bitte geben Sie ein Passwort ein.",
          passwordInvalid: "Mindestens 8 Zeichen mit Groß-, Kleinbuchstaben, Zahl und Sonderzeichen.",
          birthdayRequired: "Bitte geben Sie Ihr Geburtsdatum ein.",
          birthdayTooYoung: "Sie müssen mindestens {age} Jahre alt sein."
        }
      },
      step2: {
        industry: "Branche",
        selectIndustry: "Branche auswählen",
        jobRoles: "Jobrollen",
        hearAboutUs: "Wo haben Sie von uns erfahren?",
        hearAboutUsPlaceholder: "z. B. Google, LinkedIn, Freund"
      }
    },
    worker: {
      step1: {
        email: "E-Mail",
        phone: "Telefon",
        password: "Passwort",
        firstName: "Vorname",
        firstNamePlaceholder: "Vorname eingeben",
        lastName: "Nachname",
        lastNamePlaceholder: "Nachname eingeben",
        birthday: "Geburtstag",
        ssn: "Sozialversicherungsnummer",
        ssnPlaceholder: "Sozialversicherungsnummer eingeben",
        itin: "ITIN",
        itinPlaceholder: "ITIN eingeben, falls zutreffend",
        emailPlaceholder: "E-Mail-Adresse eingeben",
        phonePlaceholder: "Telefonnummer eingeben",
        passwordPlaceholder: "Passwort eingeben"
      },
      step4: {
        modal: {
          cancel: "Abbrechen",
          title: "Zertifikat hinzufügen",
          selectCertificate: "Zertifikat auswählen",
          selectCertificatePlaceholder: "Zertifikatstyp wählen",
          other: "Sonstiges",
          customName: "Zertifikatsname",
          customNamePlaceholder: "Zertifikatsname eingeben",
          expiryDate: "Ablaufdatum (Optional)",
          uploadFile: "Zertifikatsdatei hochladen",
          uploadFilePlaceholder: "Zum Hochladen klicken oder per Drag & Drop",
          add: "Hinzufügen"
        },
        certificates: "Zertifikate",
        addCertificate: "Zertifikat hinzufügen",
        noCertificates: "Noch keine Zertifikate hinzugefügt"
      },
      step5: {
        modal: {
          cancel: "Abbrechen",
          title: "Dokument hinzufügen",
          selectDocument: "Dokumenttyp auswählen",
          selectDocumentPlaceholder: "Dokumenttyp wählen",
          other: "Sonstiges",
          customType: "Dokumenttyp",
          customTypePlaceholder: "Dokumenttyp eingeben",
          frontImage: "Vorderseite",
          backImage: "Rückseite",
          uploadFront: "Vorderseite hochladen",
          uploadBack: "Rückseite hochladen",
          uploadFile: "Dokumentdatei hochladen",
          uploadFilePlaceholder: "Zum Hochladen klicken oder per Drag & Drop",
          add: "Hinzufügen"
        },
        documents: "Dokumente",
        addDocument: "Dokument hinzufügen",
        noDocuments: "Noch keine Dokumente hinzugefügt"
      },
      step2: {
        industry: "Branche (Jobrollenkategorie)",
        selectIndustry: "Branche auswählen",
        jobRoles: "Jobrollen",
        minJobRoles: "Wählen Sie mindestens 1 Jobrolle aus.",
        selectIndustryHint: "Wählen Sie eine Branche, um Jobrollen zu sehen.",
        loadingRoles: "Jobrollen werden geladen…",
        experiences: "Berufserfahrung",
        addExperience: "Erfahrung hinzufügen",
        selectJobRole: "Jobrolle auswählen",
        years: "Jahre",
        months: "Monate",
        days: "Tage"
      },
      step3: {
        licenseNumber: "Führerscheinnummer",
        licenseNumberPlaceholder: "Führerscheinnummer eingeben",
        issueDate: "Ausstellungsdatum",
        expiryDate: "Ablaufdatum",
        frontImage: "Vorderseite",
        backImage: "Rückseite",
        uploadFront: "Vorderseite des Führerscheins hochladen",
        uploadBack: "Rückseite des Führerscheins hochladen"
      },
      step6: {
        street: "Straßenadresse",
        streetPlaceholder: "Straßenadresse eingeben",
        city: "Stadt",
        cityPlaceholder: "Stadt eingeben",
        state: "Bundesland/Provinz",
        statePlaceholder: "Bundesland oder Provinz eingeben",
        zipCode: "PLZ",
        zipCodePlaceholder: "PLZ eingeben",
        country: "Land",
        countryPlaceholder: "Land eingeben"
      },
      step7: {
        selectDays: "Verfügbare Tage auswählen",
        days: {
          monday: "Mo",
          tuesday: "Di",
          wednesday: "Mi",
          thursday: "Do",
          friday: "Fr",
          saturday: "Sa",
          sunday: "So"
        },
        timeWindows: "Zeitfenster",
        addTimeWindow: "Zeitfenster hinzufügen",
        selectDay: "Tag auswählen"
      },
      step8: {
        customShifts: "Individuelle Schichten",
        addShift: "Schicht hinzufügen",
        date: "Datum",
        startTime: "Startzeit",
        endTime: "Endzeit",
        notes: "Notizen (optional)"
      }
    },
    admin: {
      step1: {
        email: "E-Mail",
        phone: "Telefon",
        password: "Passwort",
        firstName: "Vorname",
        firstNamePlaceholder: "Vorname eingeben",
        lastName: "Nachname",
        lastNamePlaceholder: "Nachname eingeben",
        birthday: "Geburtstag",
        ssn: "Sozialversicherungsnummer",
        ssnPlaceholder: "Sozialversicherungsnummer eingeben",
        itin: "ITIN",
        itinPlaceholder: "ITIN eingeben, falls zutreffend",
        emailPlaceholder: "E-Mail-Adresse eingeben",
        phonePlaceholder: "Telefonnummer eingeben",
        passwordPlaceholder: "Passwort eingeben"
      }
    },
    common: {
      next: "Weiter",
      back: "Zurück",
      skip: "Überspringen",
      finish: "Fertig",
      finishAndLogin: "Abschließen & Zum Login",
      stepSaved: "{step} erfolgreich gespeichert",
      stepSkipped: "{step} übersprungen",
      registerFailed: "Registrierung fehlgeschlagen. Bitte erneut versuchen.",
      registerSuccess: "Registrierung erfolgreich! Weiterleitung…",
      correctFields: "Bitte korrigieren: {fields}"
    },
    selection: {
      title: "Als Unternehmen oder Mitarbeiter registrieren",
      business: {
        title: "Unternehmen",
        description: "Ich möchte mich als Unternehmen anmelden und Mitarbeiter einstellen"
      },
      employer: {
        title: "Arbeitgeber (kein Unternehmen)",
        description: "Ich möchte mich als Arbeitgeber anmelden"
      },
      worker: {
        title: "Mitarbeiter",
        description: "Ich möchte mich als Mitarbeiter anmelden und Schichten übernehmen"
      },
      admin: {
        title: "Systemadministrator",
        description: "Ich möchte mich als Systemadministrator registrieren"
      },
      loginInstead: "Stattdessen anmelden"
    },
    steps: {
      business: {
        1: {
          title: "Persönliche Informationen"
        },
        2: {
          title: "Organisationstyp"
        },
        3: {
          title: "Unternehmensinformationen"
        },
        4: {
          title: "Branche & Jobrollen"
        }
      },
      employer: {
        1: {
          title: "Persönliche Informationen"
        },
        2: {
          title: "Branche & Jobrollen"
        }
      },
      worker: {
        1: {
          title: "Persönliche Informationen"
        },
        2: {
          title: "Branche & Jobrollen"
        },
        3: {
          title: "Führerschein"
        },
        4: {
          title: "Zertifikate"
        },
        5: {
          title: "Dokumente"
        },
        6: {
          title: "Adresse"
        },
        7: {
          title: "Allgemeine Verfügbarkeit"
        },
        8: {
          title: "Individuelle Schichten"
        }
      },
      admin: {
        1: {
          title: "Persönliche Informationen"
        }
      }
    }
  },
  ja: {
    selection: {
      worker: {
        title: "労働者",
        description: "社員として入社してシフトを取りたい"
      },
      title: "ビジネスまたは労働者として登録する",
      business: {
        title: "ビジネス",
        description: "企業として参加して労働者を雇用したい"
      },
      employer: {
        title: "雇用主（会社ではありません）",
        description: "雇用主として参加したい"
      },
      admin: {
        title: "システム管理者",
        description: "システム管理者として登録したい"
      },
      loginInstead: "代わりにログインしてください"
    },
    steps: {
      worker: {
        4: {
          title: "証明書"
        },
        5: {
          title: "書類"
        },
        1: {
          title: "個人情報"
        },
        2: {
          title: "業界と職種"
        },
        3: {
          title: "運転免許証"
        },
        6: {
          title: "住所"
        },
        7: {
          title: "一般提供"
        },
        8: {
          title: "カスタムシフト"
        }
      },
      business: {
        1: {
          title: "個人情報"
        },
        2: {
          title: "組織の種類"
        },
        3: {
          title: "会社情報"
        },
        4: {
          title: "業界と職種"
        }
      },
      employer: {
        1: {
          title: "個人情報"
        },
        2: {
          title: "業界と職種"
        }
      },
      admin: {
        1: {
          title: "個人情報"
        }
      }
    },
    business: {
      step1: {
        email: "電子メール",
        phone: "電話",
        password: "パスワード",
        firstName: "名",
        firstNamePlaceholder: "名を入力してください",
        lastName: "姓",
        lastNamePlaceholder: "姓を入力してください",
        birthday: "誕生日",
        ssn: "SSN",
        ssnPlaceholder: "社会保障番号を入力してください",
        itin: "ITIN",
        itinPlaceholder: "該当する場合は ITIN を入力してください",
        emailPlaceholder: "メールアドレスを入力してください",
        phonePlaceholder: "電話番号を入力してください",
        passwordPlaceholder: "パスワードを入力してください"
      },
      step4: {
        jobRoles: "職務内容",
        industry: "産業",
        selectIndustry: "業界を選択してください",
        hearAboutUs: "私たちのことをどこで知りましたか?",
        hearAboutUsPlaceholder: "例: Google、LinkedIn、友人"
      },
      step2: {
        description: "新しい組織を作成しますか、それとも既存の組織に参加しますか?",
        newOrganization: {
          title: "新組織",
          description: "新しい事業・組織を作りたい"
        },
        existingOrganization: {
          title: "既存の組織",
          description: "既存の組織に参加したい"
        }
      },
      step3: {
        searchOrganization: "検索組織",
        searchPlaceholder: "組織名で検索...",
        noResults: "組織が見つかりませんでした。別の検索語を試してください。",
        noOrganizations: "入力を開始して組織を検索します...",
        selectedOrganization: "選択した組織:",
        companyName: "会社名",
        companyNamePlaceholder: "会社名を入力してください",
        legalEntityType: "法人の種類",
        legalEntityTypePlaceholder: "例: AG、GmbH、LLC",
        companyTaxId: "法人納税者番号",
        companyTaxIdPlaceholder: "納税者番号を入力してください",
        itin: "ITIN",
        itinPlaceholder: "該当する場合は ITIN を入力してください",
        officialAddress: "正式な住所",
        officialAddressPlaceholder: "登録されているビジネス住所を入力してください",
        vatNumber: "VAT番号",
        vatNumberPlaceholder: "VAT番号を入力してください",
        registrationNumber: "登録番号",
        registrationNumberPlaceholder: "事業者登録番号を入力してください",
        differentBillingAddress: "別の請求先住所を使用する",
        billingAddress: "請求先住所",
        billingAddressPlaceholder: "請求先住所が異なる場合は入力してください"
      }
    },
    employer: {
      step1: {
        email: "電子メール",
        phone: "電話",
        password: "パスワード",
        firstName: "名",
        firstNamePlaceholder: "名を入力してください",
        lastName: "姓",
        lastNamePlaceholder: "姓を入力してください",
        birthday: "誕生日",
        ssn: "SSN",
        ssnPlaceholder: "社会保障番号を入力してください",
        itin: "ITIN",
        itinPlaceholder: "該当する場合は ITIN を入力してください",
        emailPlaceholder: "メールアドレスを入力してください",
        phonePlaceholder: "電話番号を入力してください",
        passwordPlaceholder: "パスワードを入力してください",
        checkingEmail: "メールをチェック中…",
        checkingPhone: "電話をチェック中…",
        errors: {
          firstNameRequired: "あなたの名を入力してください。",
          firstNameInvalid: "名は少なくとも 2 文字である必要があります。",
          lastNameRequired: "姓を入力してください。",
          lastNameInvalid: "姓は少なくとも 2 文字である必要があります。",
          emailRequired: "メールアドレスを入力してください。",
          emailInvalid: "有効な電子メールを入力してください (例: name@example.com)。",
          emailExists: "このメールアドレスはすでに登録されています。",
          phoneRequired: "携帯電話番号を入力してください。",
          phoneInvalid: "有効な携帯電話番号と国コードを入力します (例: +1 555 123 4567)。",
          phoneExists: "この携帯電話番号はすでに登録されています。",
          ssnRequired: "SSN を入力してください。",
          ssnInvalid: "SSN は正確に 9 桁である必要があります。",
          itinInvalid: "ITIN は 9 で始まる 9 桁である必要があります。",
          passwordRequired: "パスワードを入力してください。",
          passwordInvalid: "大文字、小文字、数字、特殊文字を含む少なくとも 8 文字を使用してください。",
          birthdayRequired: "生年月日を入力してください。",
          birthdayTooYoung: "あなたは少なくとも {age} 歳以上である必要があります。"
        }
      },
      step2: {
        jobRoles: "職務内容",
        industry: "産業",
        selectIndustry: "業界を選択してください",
        hearAboutUs: "私たちのことをどこで知りましたか?",
        hearAboutUsPlaceholder: "例: Google、LinkedIn、友人"
      }
    },
    worker: {
      step1: {
        email: "電子メール",
        phone: "電話",
        password: "パスワード",
        firstName: "名",
        firstNamePlaceholder: "名を入力してください",
        lastName: "姓",
        lastNamePlaceholder: "姓を入力してください",
        birthday: "誕生日",
        ssn: "SSN",
        ssnPlaceholder: "社会保障番号を入力してください",
        itin: "ITIN",
        itinPlaceholder: "該当する場合は ITIN を入力してください",
        emailPlaceholder: "メールアドレスを入力してください",
        phonePlaceholder: "電話番号を入力してください",
        passwordPlaceholder: "パスワードを入力してください"
      },
      step2: {
        jobRoles: "職務内容",
        industry: "業界 (職種)",
        selectIndustry: "業界を選択してください",
        minJobRoles: "続行するには、少なくとも 1 つの職務を選択してください。",
        selectIndustryHint: "業界を選択して、その職種の役割を確認してください。",
        loadingRoles: "ジョブロールを読み込み中…",
        experiences: "職歴",
        addExperience: "経験の追加",
        selectJobRole: "職務の選択",
        years: "年",
        months: "月",
        days: "日数"
      },
      step4: {
        certificates: "証明書",
        modal: {
          cancel: "キャンセル",
          title: "証明書の追加",
          selectCertificate: "証明書の選択",
          selectCertificatePlaceholder: "証明書の種類を選択してください",
          other: "その他",
          customName: "証明書名",
          customNamePlaceholder: "証明書名を入力してください",
          expiryDate: "有効期限 (オプション)",
          uploadFile: "証明書ファイルのアップロード",
          uploadFilePlaceholder: "クリックしてアップロードするか、ドラッグ アンド ドロップします",
          add: "追加"
        },
        addCertificate: "証明書の追加",
        noCertificates: "証明書はまだ追加されていません"
      },
      step5: {
        documents: "書類",
        modal: {
          cancel: "キャンセル",
          title: "ドキュメントの追加",
          selectDocument: "ドキュメントの種類を選択してください",
          selectDocumentPlaceholder: "ドキュメントの種類を選択してください",
          other: "その他",
          customType: "文書の種類",
          customTypePlaceholder: "文書タイプを入力してください",
          frontImage: "正面画像",
          backImage: "背面画像",
          uploadFront: "正面画像をアップロード",
          uploadBack: "背面画像をアップロードする",
          uploadFile: "ドキュメントファイルのアップロード",
          uploadFilePlaceholder: "クリックしてアップロードするか、ドラッグ アンド ドロップします",
          add: "追加"
        },
        addDocument: "ドキュメントの追加",
        noDocuments: "まだドキュメントは追加されていません"
      },
      step3: {
        licenseNumber: "ライセンス番号",
        licenseNumberPlaceholder: "運転免許証番号を入力してください",
        issueDate: "発行日",
        expiryDate: "有効期限",
        frontImage: "正面画像",
        backImage: "背面画像",
        uploadFront: "免許証の表面をアップロードする",
        uploadBack: "ライセンス裏面をアップロードする"
      },
      step6: {
        street: "住所",
        streetPlaceholder: "住所を入力してください",
        city: "都市",
        cityPlaceholder: "都市を入力してください",
        state: "州/県",
        statePlaceholder: "州または県を入力してください",
        zipCode: "郵便番号",
        zipCodePlaceholder: "郵便番号を入力してください",
        country: "国",
        countryPlaceholder: "国を入力してください"
      },
      step7: {
        selectDays: "利用可能な日を選択してください",
        days: {
          monday: "月",
          tuesday: "火",
          wednesday: "水",
          thursday: "木",
          friday: "金",
          saturday: "土",
          sunday: "太陽"
        },
        timeWindows: "タイムウィンドウ",
        addTimeWindow: "時間枠を追加",
        selectDay: "曜日を選択してください"
      },
      step8: {
        customShifts: "カスタムシフト",
        addShift: "シフトを追加",
        date: "日付",
        startTime: "開始時間",
        endTime: "終了時間",
        notes: "注記 (オプション)"
      }
    },
    admin: {
      step1: {
        email: "電子メール",
        phone: "電話",
        password: "パスワード",
        firstName: "名",
        firstNamePlaceholder: "名を入力してください",
        lastName: "姓",
        lastNamePlaceholder: "姓を入力してください",
        birthday: "誕生日",
        ssn: "SSN",
        ssnPlaceholder: "社会保障番号を入力してください",
        itin: "ITIN",
        itinPlaceholder: "該当する場合は ITIN を入力してください",
        emailPlaceholder: "メールアドレスを入力してください",
        phonePlaceholder: "電話番号を入力してください",
        passwordPlaceholder: "パスワードを入力してください"
      }
    },
    common: {
      next: "次",
      back: "戻る",
      skip: "スキップ",
      finish: "終了",
      finishAndLogin: "終了してログインに進む",
      stepSaved: "{step} が正常に保存されました",
      stepSkipped: "{ステップ} スキップされました",
      registerFailed: "登録に失敗しました。もう一度試してください。",
      registerSuccess: "サインアップが成功しました!リダイレクト中…",
      correctFields: "修正してください: {フィールド}"
    }
  },
  pcm: {
    selection: {
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      worker: {
        title: "Worker",
        description: "I want to join as a worker and pick up shifts"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      worker: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        4: {
          title: "Certificates"
        },
        5: {
          title: "Documents"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      },
      step4: {
        industry: "Industry",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    employer: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        industry: "Industry",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        jobRoles: "Job Roles",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step4: {
        certificates: "Certificates",
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet",
        modal: {
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          cancel: "Cancel",
          add: "Add"
        }
      },
      step5: {
        documents: "Documents",
        addDocument: "Add Document",
        noDocuments: "No documents added yet",
        modal: {
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          cancel: "Cancel",
          add: "Add"
        }
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        email: "Email",
        emailPlaceholder: "Enter email address",
        phone: "Phone",
        phonePlaceholder: "Enter phone number",
        password: "Password",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      back: "Back",
      next: "Next",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  mr: {
    selection: {
      worker: {
        title: "कामगार",
        description: "मला एक कार्यकर्ता म्हणून सामील व्हायचे आहे आणि शिफ्ट्स उचलायचे आहेत"
      },
      title: "व्यवसाय किंवा कामगार म्हणून साइन अप करा",
      business: {
        title: "व्यवसाय",
        description: "मला व्यवसाय म्हणून सामील व्हायचे आहे आणि कामगारांना कामावर ठेवायचे आहे"
      },
      employer: {
        title: "नियोक्ता (कंपनी नाही)",
        description: "मला नियोक्ता म्हणून सामील व्हायचे आहे"
      },
      admin: {
        title: "सिस्टम प्रशासक",
        description: "मला सिस्टम प्रशासक म्हणून नोंदणी करायची आहे"
      },
      loginInstead: "त्याऐवजी लॉग इन करा"
    },
    steps: {
      worker: {
        4: {
          title: "प्रमाणपत्रे"
        },
        5: {
          title: "कागदपत्रे"
        },
        1: {
          title: "वैयक्तिक माहिती"
        },
        2: {
          title: "उद्योग आणि नोकरी भूमिका"
        },
        3: {
          title: "ड्रायव्हिंग लायसन्स"
        },
        6: {
          title: "पत्ता"
        },
        7: {
          title: "सामान्य उपलब्धता"
        },
        8: {
          title: "सानुकूल शिफ्ट"
        }
      },
      business: {
        1: {
          title: "वैयक्तिक माहिती"
        },
        2: {
          title: "संस्थेचा प्रकार"
        },
        3: {
          title: "कंपनी माहिती"
        },
        4: {
          title: "उद्योग आणि नोकरी भूमिका"
        }
      },
      employer: {
        1: {
          title: "वैयक्तिक माहिती"
        },
        2: {
          title: "उद्योग आणि नोकरी भूमिका"
        }
      },
      admin: {
        1: {
          title: "वैयक्तिक माहिती"
        }
      }
    },
    business: {
      step1: {
        email: "ईमेल",
        phone: "फोन",
        password: "पासवर्ड",
        firstName: "नाव",
        firstNamePlaceholder: "प्रथम नाव प्रविष्ट करा",
        lastName: "आडनाव",
        lastNamePlaceholder: "आडनाव प्रविष्ट करा",
        birthday: "वाढदिवस",
        ssn: "SSN",
        ssnPlaceholder: "सामाजिक सुरक्षा क्रमांक प्रविष्ट करा",
        itin: "ITIN",
        itinPlaceholder: "लागू असल्यास ITIN प्रविष्ट करा",
        emailPlaceholder: "ईमेल पत्ता प्रविष्ट करा",
        phonePlaceholder: "फोन नंबर प्रविष्ट करा",
        passwordPlaceholder: "पासवर्ड टाका"
      },
      step4: {
        jobRoles: "नोकरी भूमिका",
        industry: "उद्योग",
        selectIndustry: "उद्योग निवडा",
        hearAboutUs: "आपण आमच्याबद्दल कुठे ऐकले?",
        hearAboutUsPlaceholder: "उदा., Google, LinkedIn, Friend"
      },
      step2: {
        description: "तुम्ही नवीन संस्था तयार करत आहात की अस्तित्वात असलेल्या संस्थेत सामील होत आहात?",
        newOrganization: {
          title: "नवीन संघटना",
          description: "मला एक नवीन व्यवसाय/संस्था तयार करायची आहे"
        },
        existingOrganization: {
          title: "विद्यमान संघटना",
          description: "मला विद्यमान संस्थेत सामील व्हायचे आहे"
        }
      },
      step3: {
        searchOrganization: "शोध संस्था",
        searchPlaceholder: "संस्थेच्या नावाने शोधा...",
        noResults: "कोणतीही संस्था आढळली नाही. भिन्न शोध संज्ञा वापरून पहा.",
        noOrganizations: "संस्था शोधण्यासाठी टायपिंग सुरू करा...",
        selectedOrganization: "निवडलेली संस्था:",
        companyName: "कंपनीचे नाव",
        companyNamePlaceholder: "कंपनीचे नाव एंटर करा",
        legalEntityType: "कायदेशीर घटकाचा प्रकार",
        legalEntityTypePlaceholder: "उदा., AG, GmbH, LLC",
        companyTaxId: "कंपनी कर आयडी",
        companyTaxIdPlaceholder: "कर ओळख क्रमांक प्रविष्ट करा",
        itin: "ITIN",
        itinPlaceholder: "लागू असल्यास ITIN प्रविष्ट करा",
        officialAddress: "अधिकृत पत्ता",
        officialAddressPlaceholder: "नोंदणीकृत व्यवसाय पत्ता प्रविष्ट करा",
        vatNumber: "व्हॅट क्रमांक",
        vatNumberPlaceholder: "व्हॅट क्रमांक प्रविष्ट करा",
        registrationNumber: "नोंदणी क्रमांक",
        registrationNumberPlaceholder: "व्यवसाय नोंदणी क्रमांक प्रविष्ट करा",
        differentBillingAddress: "भिन्न बिलिंग पत्ता वापरा",
        billingAddress: "बिलिंग पत्ता",
        billingAddressPlaceholder: "भिन्न असल्यास बिलिंग पत्ता प्रविष्ट करा"
      }
    },
    employer: {
      step1: {
        email: "ईमेल",
        phone: "फोन",
        password: "पासवर्ड",
        firstName: "नाव",
        firstNamePlaceholder: "प्रथम नाव प्रविष्ट करा",
        lastName: "आडनाव",
        lastNamePlaceholder: "आडनाव प्रविष्ट करा",
        birthday: "वाढदिवस",
        ssn: "SSN",
        ssnPlaceholder: "सामाजिक सुरक्षा क्रमांक प्रविष्ट करा",
        itin: "ITIN",
        itinPlaceholder: "लागू असल्यास ITIN प्रविष्ट करा",
        emailPlaceholder: "ईमेल पत्ता प्रविष्ट करा",
        phonePlaceholder: "फोन नंबर प्रविष्ट करा",
        passwordPlaceholder: "पासवर्ड टाका",
        checkingEmail: "ईमेल तपासत आहे...",
        checkingPhone: "फोन तपासत आहे...",
        errors: {
          firstNameRequired: "कृपया तुमचे नाव प्रविष्ट करा.",
          firstNameInvalid: "नावात किमान २ अक्षरे असणे आवश्यक आहे.",
          lastNameRequired: "कृपया तुमचे आडनाव प्रविष्ट करा.",
          lastNameInvalid: "आडनाव किमान 2 अक्षरांचे असावे.",
          emailRequired: "कृपया तुमचा ईमेल पत्ता प्रविष्ट करा.",
          emailInvalid: "एक वैध ईमेल प्रविष्ट करा (उदा. name@example.com).",
          emailExists: "हा ईमेल आधीच नोंदणीकृत आहे.",
          phoneRequired: "कृपया तुमचा मोबाईल नंबर टाका.",
          phoneInvalid: "देश कोडसह वैध मोबाइल नंबर प्रविष्ट करा (उदा. +1 555 123 4567).",
          phoneExists: "हा मोबाईल नंबर आधीच नोंदणीकृत आहे.",
          ssnRequired: "कृपया तुमचा SSN प्रविष्ट करा.",
          ssnInvalid: "SSN अचूक 9 अंकी असणे आवश्यक आहे.",
          itinInvalid: "ITIN 9 अंकी आणि 9 ने सुरू होणे आवश्यक आहे.",
          passwordRequired: "कृपया पासवर्ड टाका.",
          passwordInvalid: "वरच्या, खालच्या, संख्या आणि एक विशेष वर्ण असलेले किमान 8 वर्ण वापरा.",
          birthdayRequired: "कृपया तुमचा वाढदिवस प्रविष्ट करा.",
          birthdayTooYoung: "तुमचे वय किमान {वय} वर्षे असणे आवश्यक आहे."
        }
      },
      step2: {
        jobRoles: "नोकरी भूमिका",
        industry: "उद्योग",
        selectIndustry: "उद्योग निवडा",
        hearAboutUs: "आपण आमच्याबद्दल कुठे ऐकले?",
        hearAboutUsPlaceholder: "उदा., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "ईमेल",
        phone: "फोन",
        password: "पासवर्ड",
        firstName: "नाव",
        firstNamePlaceholder: "प्रथम नाव प्रविष्ट करा",
        lastName: "आडनाव",
        lastNamePlaceholder: "आडनाव प्रविष्ट करा",
        birthday: "वाढदिवस",
        ssn: "SSN",
        ssnPlaceholder: "सामाजिक सुरक्षा क्रमांक प्रविष्ट करा",
        itin: "ITIN",
        itinPlaceholder: "लागू असल्यास ITIN प्रविष्ट करा",
        emailPlaceholder: "ईमेल पत्ता प्रविष्ट करा",
        phonePlaceholder: "फोन नंबर प्रविष्ट करा",
        passwordPlaceholder: "पासवर्ड टाका"
      },
      step2: {
        jobRoles: "नोकरी भूमिका",
        industry: "उद्योग (नोकरी भूमिका श्रेणी)",
        selectIndustry: "उद्योग निवडा",
        minJobRoles: "सुरू ठेवण्यासाठी किमान 1 नोकरीची भूमिका निवडा.",
        selectIndustryHint: "नोकरीच्या भूमिका पाहण्यासाठी उद्योग निवडा.",
        loadingRoles: "नोकरीच्या भूमिका लोड करत आहे...",
        experiences: "कामाचा अनुभव",
        addExperience: "अनुभव जोडा",
        selectJobRole: "नोकरीची भूमिका निवडा",
        years: "वर्षे",
        months: "महिने",
        days: "दिवस"
      },
      step4: {
        certificates: "प्रमाणपत्रे",
        modal: {
          cancel: "रद्द करा",
          title: "प्रमाणपत्र जोडा",
          selectCertificate: "प्रमाणपत्र निवडा",
          selectCertificatePlaceholder: "प्रमाणपत्र प्रकार निवडा",
          other: "इतर",
          customName: "प्रमाणपत्राचे नाव",
          customNamePlaceholder: "प्रमाणपत्र नाव प्रविष्ट करा",
          expiryDate: "कालबाह्यता तारीख (पर्यायी)",
          uploadFile: "प्रमाणपत्र फाइल अपलोड करा",
          uploadFilePlaceholder: "अपलोड करण्यासाठी किंवा ड्रॅग आणि ड्रॉप करण्यासाठी क्लिक करा",
          add: "ॲड"
        },
        addCertificate: "प्रमाणपत्र जोडा",
        noCertificates: "अद्याप कोणतेही प्रमाणपत्र जोडलेले नाही"
      },
      step5: {
        documents: "कागदपत्रे",
        modal: {
          cancel: "रद्द करा",
          title: "दस्तऐवज जोडा",
          selectDocument: "दस्तऐवज प्रकार निवडा",
          selectDocumentPlaceholder: "दस्तऐवज प्रकार निवडा",
          other: "इतर",
          customType: "दस्तऐवज प्रकार",
          customTypePlaceholder: "दस्तऐवज प्रकार प्रविष्ट करा",
          frontImage: "समोरची प्रतिमा",
          backImage: "मागे प्रतिमा",
          uploadFront: "समोरची प्रतिमा अपलोड करा",
          uploadBack: "परत इमेज अपलोड करा",
          uploadFile: "दस्तऐवज फाइल अपलोड करा",
          uploadFilePlaceholder: "अपलोड करण्यासाठी किंवा ड्रॅग आणि ड्रॉप करण्यासाठी क्लिक करा",
          add: "ॲड"
        },
        addDocument: "दस्तऐवज जोडा",
        noDocuments: "अद्याप कोणतीही कागदपत्रे जोडलेली नाहीत"
      },
      step3: {
        licenseNumber: "परवाना क्रमांक",
        licenseNumberPlaceholder: "ड्रायव्हिंग लायसन्स नंबर टाका",
        issueDate: "जारी करण्याची तारीख",
        expiryDate: "कालबाह्यता तारीख",
        frontImage: "समोरची प्रतिमा",
        backImage: "मागे प्रतिमा",
        uploadFront: "परवान्यासमोर अपलोड करा",
        uploadBack: "परवाना परत अपलोड करा"
      },
      step6: {
        street: "रस्त्याचा पत्ता",
        streetPlaceholder: "मार्ग पत्ता प्रविष्ट करा",
        city: "शहर",
        cityPlaceholder: "शहरात प्रवेश करा",
        state: "राज्य/प्रांत",
        statePlaceholder: "राज्य किंवा प्रांत प्रविष्ट करा",
        zipCode: "पिन/पोस्टल कोड",
        zipCodePlaceholder: "पिन किंवा पोस्टल कोड प्रविष्ट करा",
        country: "देश",
        countryPlaceholder: "देश प्रविष्ट करा"
      },
      step7: {
        selectDays: "उपलब्ध दिवस निवडा",
        days: {
          monday: "सोम",
          tuesday: "मंगळ",
          wednesday: "बुध",
          thursday: "गुरु",
          friday: "शुक्र",
          saturday: "शनि",
          sunday: "रवि"
        },
        timeWindows: "वेळ विंडोज",
        addTimeWindow: "वेळ विंडो जोडा",
        selectDay: "दिवस निवडा"
      },
      step8: {
        customShifts: "सानुकूल शिफ्ट",
        addShift: "शिफ्ट जोडा",
        date: "तारीख",
        startTime: "प्रारंभ वेळ",
        endTime: "समाप्ती वेळ",
        notes: "नोट्स (पर्यायी)"
      }
    },
    admin: {
      step1: {
        email: "ईमेल",
        phone: "फोन",
        password: "पासवर्ड",
        firstName: "नाव",
        firstNamePlaceholder: "प्रथम नाव प्रविष्ट करा",
        lastName: "आडनाव",
        lastNamePlaceholder: "आडनाव प्रविष्ट करा",
        birthday: "वाढदिवस",
        ssn: "SSN",
        ssnPlaceholder: "सामाजिक सुरक्षा क्रमांक प्रविष्ट करा",
        itin: "ITIN",
        itinPlaceholder: "लागू असल्यास ITIN प्रविष्ट करा",
        emailPlaceholder: "ईमेल पत्ता प्रविष्ट करा",
        phonePlaceholder: "फोन नंबर प्रविष्ट करा",
        passwordPlaceholder: "पासवर्ड टाका"
      }
    },
    common: {
      next: "पुढे",
      back: "मागे",
      skip: "वगळा",
      finish: "समाप्त करा",
      finishAndLogin: "समाप्त करा आणि लॉगिन वर जा",
      stepSaved: "{step} यशस्वीरित्या सेव्ह केले",
      stepSkipped: "{step} वगळले",
      registerFailed: "नोंदणी अयशस्वी. कृपया पुन्हा प्रयत्न करा.",
      registerSuccess: "साइनअप यशस्वी! पुनर्निर्देशित करत आहे...",
      correctFields: "कृपया दुरुस्त करा: {fields}"
    }
  },
  vi: {
    selection: {
      worker: {
        title: "công nhân",
        description: "Tôi muốn tham gia với tư cách là công nhân và nhận ca"
      },
      title: "Đăng ký với tư cách là doanh nghiệp hoặc công nhân",
      business: {
        title: "Kinh doanh",
        description: "Tôi muốn tham gia với tư cách là một doanh nghiệp và thuê nhân công"
      },
      employer: {
        title: "Nhà tuyển dụng (không phải công ty)",
        description: "Tôi muốn tham gia với tư cách là nhà tuyển dụng"
      },
      admin: {
        title: "Quản trị hệ thống",
        description: "Tôi muốn đăng ký làm quản trị viên hệ thống"
      },
      loginInstead: "Thay vào đó hãy đăng nhập"
    },
    steps: {
      worker: {
        4: {
          title: "Chứng chỉ"
        },
        5: {
          title: "Tài liệu"
        },
        1: {
          title: "Thông tin cá nhân"
        },
        2: {
          title: "Ngành nghề & Vai trò công việc"
        },
        3: {
          title: "Giấy phép lái xe"
        },
        6: {
          title: "Địa chỉ"
        },
        7: {
          title: "Tính khả dụng chung"
        },
        8: {
          title: "ca tùy chỉnh"
        }
      },
      business: {
        1: {
          title: "Thông tin cá nhân"
        },
        2: {
          title: "Loại tổ chức"
        },
        3: {
          title: "Thông tin công ty"
        },
        4: {
          title: "Ngành nghề & Vai trò công việc"
        }
      },
      employer: {
        1: {
          title: "Thông tin cá nhân"
        },
        2: {
          title: "Ngành nghề & Vai trò công việc"
        }
      },
      admin: {
        1: {
          title: "Thông tin cá nhân"
        }
      }
    },
    business: {
      step1: {
        email: "Email",
        phone: "Điện thoại",
        password: "Mật khẩu",
        firstName: "Tên",
        firstNamePlaceholder: "Nhập tên",
        lastName: "Họ",
        lastNamePlaceholder: "Nhập họ",
        birthday: "Sinh nhật",
        ssn: "SSN",
        ssnPlaceholder: "Nhập số an sinh xã hội",
        itin: "ITIN",
        itinPlaceholder: "Nhập ITIN nếu có",
        emailPlaceholder: "Nhập địa chỉ email",
        phonePlaceholder: "Nhập số điện thoại",
        passwordPlaceholder: "Nhập mật khẩu"
      },
      step4: {
        jobRoles: "Vai trò công việc",
        industry: "Công nghiệp",
        selectIndustry: "Chọn ngành",
        hearAboutUs: "Bạn đã nghe về chúng tôi ở đâu?",
        hearAboutUsPlaceholder: "ví dụ: Google, LinkedIn, Bạn bè"
      },
      step2: {
        description: "Bạn đang thành lập một tổ chức mới hay tham gia một tổ chức hiện có?",
        newOrganization: {
          title: "Tổ chức mới",
          description: "Tôi muốn thành lập một doanh nghiệp/tổ chức mới"
        },
        existingOrganization: {
          title: "Tổ chức hiện tại",
          description: "Tôi muốn gia nhập một tổ chức hiện có"
        }
      },
      step3: {
        searchOrganization: "Tổ chức tìm kiếm",
        searchPlaceholder: "Tìm kiếm theo tên tổ chức...",
        noResults: "Không tìm thấy tổ chức nào. Hãy thử một cụm từ tìm kiếm khác.",
        noOrganizations: "Bắt đầu nhập để tìm kiếm tổ chức...",
        selectedOrganization: "Tổ chức được chọn:",
        companyName: "Tên công ty",
        companyNamePlaceholder: "Nhập tên công ty",
        legalEntityType: "Loại pháp nhân",
        legalEntityTypePlaceholder: "ví dụ: AG, GmbH, LLC",
        companyTaxId: "Mã số thuế công ty",
        companyTaxIdPlaceholder: "Nhập mã số thuế",
        itin: "ITIN",
        itinPlaceholder: "Nhập ITIN nếu có",
        officialAddress: "Địa chỉ chính thức",
        officialAddressPlaceholder: "Nhập địa chỉ doanh nghiệp đã đăng ký",
        vatNumber: "Mã số thuế GTGT",
        vatNumberPlaceholder: "Nhập số thuế GTGT",
        registrationNumber: "Số đăng ký",
        registrationNumberPlaceholder: "Nhập số đăng ký kinh doanh",
        differentBillingAddress: "Sử dụng địa chỉ thanh toán khác",
        billingAddress: "Địa chỉ thanh toán",
        billingAddressPlaceholder: "Nhập địa chỉ thanh toán nếu khác"
      }
    },
    employer: {
      step1: {
        email: "Email",
        phone: "Điện thoại",
        password: "Mật khẩu",
        firstName: "Tên",
        firstNamePlaceholder: "Nhập tên",
        lastName: "Họ",
        lastNamePlaceholder: "Nhập họ",
        birthday: "Sinh nhật",
        ssn: "SSN",
        ssnPlaceholder: "Nhập số an sinh xã hội",
        itin: "ITIN",
        itinPlaceholder: "Nhập ITIN nếu có",
        emailPlaceholder: "Nhập địa chỉ email",
        phonePlaceholder: "Nhập số điện thoại",
        passwordPlaceholder: "Nhập mật khẩu",
        checkingEmail: "Đang kiểm tra email…",
        checkingPhone: "Đang kiểm tra điện thoại…",
        errors: {
          firstNameRequired: "Vui lòng nhập tên của bạn.",
          firstNameInvalid: "Tên phải có ít nhất 2 chữ cái.",
          lastNameRequired: "Vui lòng nhập họ của bạn.",
          lastNameInvalid: "Họ phải có ít nhất 2 chữ cái.",
          emailRequired: "Vui lòng nhập địa chỉ email của bạn.",
          emailInvalid: "Nhập email hợp lệ (ví dụ: name@example.com).",
          emailExists: "Email này đã được đăng ký.",
          phoneRequired: "Vui lòng nhập số điện thoại di động của bạn.",
          phoneInvalid: "Nhập số điện thoại di động hợp lệ cùng với mã quốc gia (ví dụ: +1 555 123 4567).",
          phoneExists: "Số điện thoại di động này đã được đăng ký.",
          ssnRequired: "Vui lòng nhập SSN của bạn.",
          ssnInvalid: "SSN phải có chính xác 9 chữ số.",
          itinInvalid: "ITIN phải có 9 chữ số và bắt đầu bằng 9.",
          passwordRequired: "Vui lòng nhập mật khẩu.",
          passwordInvalid: "Sử dụng ít nhất 8 ký tự bao gồm chữ hoa, chữ thường, số và ký tự đặc biệt.",
          birthdayRequired: "Vui lòng nhập ngày sinh của bạn.",
          birthdayTooYoung: "Bạn phải ít nhất {age} tuổi."
        }
      },
      step2: {
        jobRoles: "Vai trò công việc",
        industry: "Công nghiệp",
        selectIndustry: "Chọn ngành",
        hearAboutUs: "Bạn đã nghe về chúng tôi ở đâu?",
        hearAboutUsPlaceholder: "ví dụ: Google, LinkedIn, Bạn bè"
      }
    },
    worker: {
      step1: {
        email: "Email",
        phone: "Điện thoại",
        password: "Mật khẩu",
        firstName: "Tên",
        firstNamePlaceholder: "Nhập tên",
        lastName: "Họ",
        lastNamePlaceholder: "Nhập họ",
        birthday: "Sinh nhật",
        ssn: "SSN",
        ssnPlaceholder: "Nhập số an sinh xã hội",
        itin: "ITIN",
        itinPlaceholder: "Nhập ITIN nếu có",
        emailPlaceholder: "Nhập địa chỉ email",
        phonePlaceholder: "Nhập số điện thoại",
        passwordPlaceholder: "Nhập mật khẩu"
      },
      step2: {
        jobRoles: "Vai trò công việc",
        industry: "Ngành (Danh mục vai trò công việc)",
        selectIndustry: "Chọn ngành",
        minJobRoles: "Chọn ít nhất 1 vai trò công việc để tiếp tục.",
        selectIndustryHint: "Chọn một ngành để xem vai trò công việc của nó.",
        loadingRoles: "Đang tải vai trò công việc...",
        experiences: "Kinh nghiệm làm việc",
        addExperience: "Thêm kinh nghiệm",
        selectJobRole: "Chọn vai trò công việc",
        years: "Năm",
        months: "Tháng",
        days: "Ngày"
      },
      step4: {
        certificates: "Chứng chỉ",
        modal: {
          cancel: "Hủy bỏ",
          title: "Thêm chứng chỉ",
          selectCertificate: "Chọn chứng chỉ",
          selectCertificatePlaceholder: "Chọn loại chứng chỉ",
          other: "Khác",
          customName: "Tên chứng chỉ",
          customNamePlaceholder: "Nhập tên chứng chỉ",
          expiryDate: "Ngày hết hạn (Tùy chọn)",
          uploadFile: "Tải lên tệp chứng chỉ",
          uploadFilePlaceholder: "Nhấp để tải lên hoặc kéo và thả",
          add: "Thêm"
        },
        addCertificate: "Thêm chứng chỉ",
        noCertificates: "Chưa có chứng chỉ nào được thêm vào"
      },
      step5: {
        documents: "Tài liệu",
        modal: {
          cancel: "Hủy bỏ",
          title: "Thêm tài liệu",
          selectDocument: "Chọn loại tài liệu",
          selectDocumentPlaceholder: "Chọn loại tài liệu",
          other: "Khác",
          customType: "Loại tài liệu",
          customTypePlaceholder: "Nhập loại tài liệu",
          frontImage: "Hình ảnh phía trước",
          backImage: "Hình ảnh quay lại",
          uploadFront: "Tải lên hình ảnh phía trước",
          uploadBack: "Tải lên hình ảnh trở lại",
          uploadFile: "Tải lên tệp tài liệu",
          uploadFilePlaceholder: "Nhấp để tải lên hoặc kéo và thả",
          add: "Thêm"
        },
        addDocument: "Thêm tài liệu",
        noDocuments: "Chưa có tài liệu nào được thêm vào"
      },
      step3: {
        licenseNumber: "Số giấy phép",
        licenseNumberPlaceholder: "Nhập số giấy phép lái xe",
        issueDate: "Ngày phát hành",
        expiryDate: "Ngày hết hạn",
        frontImage: "Hình ảnh phía trước",
        backImage: "Hình ảnh quay lại",
        uploadFront: "Tải lên mặt trước của giấy phép",
        uploadBack: "Tải lên mặt sau của giấy phép"
      },
      step6: {
        street: "Địa chỉ đường phố",
        streetPlaceholder: "Nhập địa chỉ đường phố",
        city: "Thành phố",
        cityPlaceholder: "Nhập thành phố",
        state: "Tiểu bang/Tỉnh",
        statePlaceholder: "Nhập tiểu bang hoặc tỉnh",
        zipCode: "Mã ZIP/Bưu điện",
        zipCodePlaceholder: "Nhập mã ZIP hoặc mã bưu chính",
        country: "Quốc gia",
        countryPlaceholder: "Nhập quốc gia"
      },
      step7: {
        selectDays: "Chọn ngày có sẵn",
        days: {
          monday: "Thứ hai",
          tuesday: "thứ ba",
          wednesday: "Thứ tư",
          thursday: "Thứ năm",
          friday: "Thứ sáu",
          saturday: "Thứ bảy",
          sunday: "mặt trời"
        },
        timeWindows: "Cửa sổ thời gian",
        addTimeWindow: "Thêm cửa sổ thời gian",
        selectDay: "Chọn ngày"
      },
      step8: {
        customShifts: "ca tùy chỉnh",
        addShift: "Thêm Ca",
        date: "Ngày",
        startTime: "Thời gian bắt đầu",
        endTime: "Thời gian kết thúc",
        notes: "Ghi chú (tùy chọn)"
      }
    },
    admin: {
      step1: {
        email: "Email",
        phone: "Điện thoại",
        password: "Mật khẩu",
        firstName: "Tên",
        firstNamePlaceholder: "Nhập tên",
        lastName: "Họ",
        lastNamePlaceholder: "Nhập họ",
        birthday: "Sinh nhật",
        ssn: "SSN",
        ssnPlaceholder: "Nhập số an sinh xã hội",
        itin: "ITIN",
        itinPlaceholder: "Nhập ITIN nếu có",
        emailPlaceholder: "Nhập địa chỉ email",
        phonePlaceholder: "Nhập số điện thoại",
        passwordPlaceholder: "Nhập mật khẩu"
      }
    },
    common: {
      next: "Tiếp theo",
      back: "Quay lại",
      skip: "Bỏ qua",
      finish: "Kết thúc",
      finishAndLogin: "Hoàn tất & Đi đến Đăng nhập",
      stepSaved: "đã lưu thành công {bước}",
      stepSkipped: "{bước} đã bỏ qua",
      registerFailed: "Đăng ký không thành công. Vui lòng thử lại.",
      registerSuccess: "Đăng ký thành công! Đang chuyển hướng…",
      correctFields: "Vui lòng sửa: {fields}"
    }
  },
  te: {
    selection: {
      worker: {
        title: "కార్మికుడు",
        description: "నేను వర్కర్‌గా చేరి షిఫ్టులు తీసుకోవాలనుకుంటున్నాను"
      },
      title: "వ్యాపారం లేదా కార్మికుడిగా సైన్ అప్ చేయండి",
      business: {
        title: "వ్యాపారం",
        description: "నేను వ్యాపారంలో చేరాలనుకుంటున్నాను మరియు కార్మికులను నియమించాలనుకుంటున్నాను"
      },
      employer: {
        title: "యజమాని (సంస్థ కాదు)",
        description: "నేను ఎంప్లాయర్‌గా చేరాలనుకుంటున్నాను"
      },
      admin: {
        title: "సిస్టమ్ అడ్మిన్",
        description: "నేను సిస్టమ్ అడ్మినిస్ట్రేటర్‌గా నమోదు చేయాలనుకుంటున్నాను"
      },
      loginInstead: "బదులుగా లాగిన్ చేయండి"
    },
    steps: {
      worker: {
        4: {
          title: "సర్టిఫికెట్లు"
        },
        5: {
          title: "పత్రాలు"
        },
        1: {
          title: "వ్యక్తిగత సమాచారం"
        },
        2: {
          title: "పరిశ్రమ & ఉద్యోగ పాత్రలు"
        },
        3: {
          title: "డ్రైవింగ్ లైసెన్స్"
        },
        6: {
          title: "చిరునామా"
        },
        7: {
          title: "సాధారణ లభ్యత"
        },
        8: {
          title: "కస్టమ్ షిఫ్ట్‌లు"
        }
      },
      business: {
        1: {
          title: "వ్యక్తిగత సమాచారం"
        },
        2: {
          title: "సంస్థ రకం"
        },
        3: {
          title: "కంపెనీ సమాచారం"
        },
        4: {
          title: "పరిశ్రమ & ఉద్యోగ పాత్రలు"
        }
      },
      employer: {
        1: {
          title: "వ్యక్తిగత సమాచారం"
        },
        2: {
          title: "పరిశ్రమ & ఉద్యోగ పాత్రలు"
        }
      },
      admin: {
        1: {
          title: "వ్యక్తిగత సమాచారం"
        }
      }
    },
    business: {
      step1: {
        email: "ఇమెయిల్",
        phone: "ఫోన్",
        password: "పాస్వర్డ్",
        firstName: "మొదటి పేరు",
        firstNamePlaceholder: "మొదటి పేరును నమోదు చేయండి",
        lastName: "చివరి పేరు",
        lastNamePlaceholder: "చివరి పేరును నమోదు చేయండి",
        birthday: "పుట్టినరోజు",
        ssn: "SSN",
        ssnPlaceholder: "సామాజిక భద్రత సంఖ్యను నమోదు చేయండి",
        itin: "ITIN",
        itinPlaceholder: "వర్తిస్తే ITINని నమోదు చేయండి",
        emailPlaceholder: "ఇమెయిల్ చిరునామాను నమోదు చేయండి",
        phonePlaceholder: "ఫోన్ నంబర్‌ను నమోదు చేయండి",
        passwordPlaceholder: "పాస్వర్డ్ను నమోదు చేయండి"
      },
      step4: {
        jobRoles: "ఉద్యోగ పాత్రలు",
        industry: "పరిశ్రమ",
        selectIndustry: "పరిశ్రమను ఎంచుకోండి",
        hearAboutUs: "మీరు మా గురించి ఎక్కడ విన్నారు?",
        hearAboutUsPlaceholder: "ఉదా., Google, LinkedIn, Friend"
      },
      step2: {
        description: "మీరు కొత్త సంస్థను సృష్టిస్తున్నారా లేదా ఇప్పటికే ఉన్న సంస్థలో చేరుతున్నారా?",
        newOrganization: {
          title: "కొత్త సంస్థ",
          description: "నేను కొత్త వ్యాపారం/సంస్థను సృష్టించాలనుకుంటున్నాను"
        },
        existingOrganization: {
          title: "ఇప్పటికే ఉన్న సంస్థ",
          description: "నేను ఇప్పటికే ఉన్న సంస్థలో చేరాలనుకుంటున్నాను"
        }
      },
      step3: {
        searchOrganization: "శోధన సంస్థ",
        searchPlaceholder: "సంస్థ పేరు ద్వారా శోధించండి...",
        noResults: "సంస్థలు ఏవీ కనుగొనబడలేదు. వేరొక శోధన పదాన్ని ప్రయత్నించండి.",
        noOrganizations: "సంస్థల కోసం శోధించడానికి టైప్ చేయడం ప్రారంభించండి...",
        selectedOrganization: "ఎంచుకున్న సంస్థ:",
        companyName: "కంపెనీ పేరు",
        companyNamePlaceholder: "కంపెనీ పేరును నమోదు చేయండి",
        legalEntityType: "చట్టపరమైన పరిధి రకం",
        legalEntityTypePlaceholder: "ఉదా., AG, GmbH, LLC",
        companyTaxId: "కంపెనీ పన్ను ID",
        companyTaxIdPlaceholder: "పన్ను గుర్తింపు సంఖ్యను నమోదు చేయండి",
        itin: "ITIN",
        itinPlaceholder: "వర్తిస్తే ITINని నమోదు చేయండి",
        officialAddress: "అధికారిక చిరునామా",
        officialAddressPlaceholder: "నమోదిత వ్యాపార చిరునామాను నమోదు చేయండి",
        vatNumber: "VAT సంఖ్య",
        vatNumberPlaceholder: "VAT సంఖ్యను నమోదు చేయండి",
        registrationNumber: "నమోదు సంఖ్య",
        registrationNumberPlaceholder: "వ్యాపార నమోదు సంఖ్యను నమోదు చేయండి",
        differentBillingAddress: "విభిన్న బిల్లింగ్ చిరునామాను ఉపయోగించండి",
        billingAddress: "బిల్లింగ్ చిరునామా",
        billingAddressPlaceholder: "బిల్లింగ్ చిరునామా భిన్నంగా ఉంటే నమోదు చేయండి"
      }
    },
    employer: {
      step1: {
        email: "ఇమెయిల్",
        phone: "ఫోన్",
        password: "పాస్వర్డ్",
        firstName: "మొదటి పేరు",
        firstNamePlaceholder: "మొదటి పేరును నమోదు చేయండి",
        lastName: "చివరి పేరు",
        lastNamePlaceholder: "చివరి పేరును నమోదు చేయండి",
        birthday: "పుట్టినరోజు",
        ssn: "SSN",
        ssnPlaceholder: "సామాజిక భద్రత సంఖ్యను నమోదు చేయండి",
        itin: "ITIN",
        itinPlaceholder: "వర్తిస్తే ITINని నమోదు చేయండి",
        emailPlaceholder: "ఇమెయిల్ చిరునామాను నమోదు చేయండి",
        phonePlaceholder: "ఫోన్ నంబర్‌ను నమోదు చేయండి",
        passwordPlaceholder: "పాస్వర్డ్ను నమోదు చేయండి",
        checkingEmail: "ఇమెయిల్‌ని తనిఖీ చేస్తోంది…",
        checkingPhone: "ఫోన్‌ని తనిఖీ చేస్తోంది…",
        errors: {
          firstNameRequired: "దయచేసి మీ మొదటి పేరును నమోదు చేయండి.",
          firstNameInvalid: "మొదటి పేరు తప్పనిసరిగా కనీసం 2 అక్షరాలు ఉండాలి.",
          lastNameRequired: "దయచేసి మీ చివరి పేరును నమోదు చేయండి.",
          lastNameInvalid: "చివరి పేరు తప్పనిసరిగా కనీసం 2 అక్షరాలు ఉండాలి.",
          emailRequired: "దయచేసి మీ ఇమెయిల్ చిరునామాను నమోదు చేయండి.",
          emailInvalid: "చెల్లుబాటు అయ్యే ఇమెయిల్‌ను నమోదు చేయండి (ఉదా. name@example.com).",
          emailExists: "ఈ ఇమెయిల్ ఇప్పటికే నమోదు చేయబడింది.",
          phoneRequired: "దయచేసి మీ మొబైల్ నంబర్‌ను నమోదు చేయండి.",
          phoneInvalid: "దేశం కోడ్‌తో చెల్లుబాటు అయ్యే మొబైల్ నంబర్‌ను నమోదు చేయండి (ఉదా. +1 555 123 4567).",
          phoneExists: "ఈ మొబైల్ నంబర్ ఇప్పటికే నమోదు చేయబడింది.",
          ssnRequired: "దయచేసి మీ SSNని నమోదు చేయండి.",
          ssnInvalid: "SSN ఖచ్చితంగా 9 అంకెలు ఉండాలి.",
          itinInvalid: "ITIN తప్పనిసరిగా 9 అంకెలు ఉండాలి మరియు 9తో ప్రారంభం కావాలి.",
          passwordRequired: "దయచేసి పాస్‌వర్డ్‌ను నమోదు చేయండి.",
          passwordInvalid: "ఎగువ, దిగువ, సంఖ్య మరియు ప్రత్యేక అక్షరంతో కనీసం 8 అక్షరాలను ఉపయోగించండి.",
          birthdayRequired: "దయచేసి మీ పుట్టినరోజును నమోదు చేయండి.",
          birthdayTooYoung: "మీకు కనీసం {వయస్సు} సంవత్సరాలు ఉండాలి."
        }
      },
      step2: {
        jobRoles: "ఉద్యోగ పాత్రలు",
        industry: "పరిశ్రమ",
        selectIndustry: "పరిశ్రమను ఎంచుకోండి",
        hearAboutUs: "మీరు మా గురించి ఎక్కడ విన్నారు?",
        hearAboutUsPlaceholder: "ఉదా., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "ఇమెయిల్",
        phone: "ఫోన్",
        password: "పాస్వర్డ్",
        firstName: "మొదటి పేరు",
        firstNamePlaceholder: "మొదటి పేరును నమోదు చేయండి",
        lastName: "చివరి పేరు",
        lastNamePlaceholder: "చివరి పేరును నమోదు చేయండి",
        birthday: "పుట్టినరోజు",
        ssn: "SSN",
        ssnPlaceholder: "సామాజిక భద్రత సంఖ్యను నమోదు చేయండి",
        itin: "ITIN",
        itinPlaceholder: "వర్తిస్తే ITINని నమోదు చేయండి",
        emailPlaceholder: "ఇమెయిల్ చిరునామాను నమోదు చేయండి",
        phonePlaceholder: "ఫోన్ నంబర్‌ను నమోదు చేయండి",
        passwordPlaceholder: "పాస్వర్డ్ను నమోదు చేయండి"
      },
      step2: {
        jobRoles: "ఉద్యోగ పాత్రలు",
        industry: "పరిశ్రమ (ఉద్యోగ పాత్ర వర్గం)",
        selectIndustry: "పరిశ్రమను ఎంచుకోండి",
        minJobRoles: "కొనసాగించడానికి కనీసం 1 ఉద్యోగ పాత్రను ఎంచుకోండి.",
        selectIndustryHint: "దాని ఉద్యోగ పాత్రలను చూడటానికి పరిశ్రమను ఎంచుకోండి.",
        loadingRoles: "ఉద్యోగ పాత్రలను లోడ్ చేస్తోంది...",
        experiences: "పని అనుభవం",
        addExperience: "అనుభవాన్ని జోడించండి",
        selectJobRole: "ఉద్యోగ పాత్రను ఎంచుకోండి",
        years: "సంవత్సరాలు",
        months: "నెలలు",
        days: "రోజులు"
      },
      step4: {
        certificates: "సర్టిఫికెట్లు",
        modal: {
          cancel: "రద్దు చేయి",
          title: "సర్టిఫికేట్ జోడించండి",
          selectCertificate: "సర్టిఫికేట్ ఎంచుకోండి",
          selectCertificatePlaceholder: "సర్టిఫికేట్ రకాన్ని ఎంచుకోండి",
          other: "ఇతర",
          customName: "సర్టిఫికేట్ పేరు",
          customNamePlaceholder: "సర్టిఫికేట్ పేరును నమోదు చేయండి",
          expiryDate: "గడువు తేదీ (ఐచ్ఛికం)",
          uploadFile: "సర్టిఫికేట్ ఫైల్‌ను అప్‌లోడ్ చేయండి",
          uploadFilePlaceholder: "అప్‌లోడ్ చేయడానికి లేదా లాగి వదలడానికి క్లిక్ చేయండి",
          add: "జోడించు"
        },
        addCertificate: "సర్టిఫికేట్ జోడించండి",
        noCertificates: "ఇంకా ఏ సర్టిఫికెట్‌లు జోడించబడలేదు"
      },
      step5: {
        documents: "పత్రాలు",
        modal: {
          cancel: "రద్దు చేయి",
          title: "పత్రాన్ని జోడించండి",
          selectDocument: "డాక్యుమెంట్ రకాన్ని ఎంచుకోండి",
          selectDocumentPlaceholder: "డాక్యుమెంట్ రకాన్ని ఎంచుకోండి",
          other: "ఇతర",
          customType: "పత్రం రకం",
          customTypePlaceholder: "డాక్యుమెంట్ రకాన్ని నమోదు చేయండి",
          frontImage: "ముందు చిత్రం",
          backImage: "వెనుక చిత్రం",
          uploadFront: "ముందు చిత్రాన్ని అప్‌లోడ్ చేయండి",
          uploadBack: "తిరిగి చిత్రాన్ని అప్‌లోడ్ చేయండి",
          uploadFile: "డాక్యుమెంట్ ఫైల్‌ను అప్‌లోడ్ చేయండి",
          uploadFilePlaceholder: "అప్‌లోడ్ చేయడానికి లేదా లాగి వదలడానికి క్లిక్ చేయండి",
          add: "జోడించు"
        },
        addDocument: "పత్రాన్ని జోడించండి",
        noDocuments: "ఇంకా ఏ పత్రాలు జోడించబడలేదు"
      },
      step3: {
        licenseNumber: "లైసెన్స్ నంబర్",
        licenseNumberPlaceholder: "డ్రైవింగ్ లైసెన్స్ నంబర్‌ను నమోదు చేయండి",
        issueDate: "జారీ తేదీ",
        expiryDate: "గడువు తేదీ",
        frontImage: "ముందు చిత్రం",
        backImage: "వెనుక చిత్రం",
        uploadFront: "లైసెన్స్ ముందు అప్‌లోడ్ చేయండి",
        uploadBack: "లైసెన్స్‌ని తిరిగి అప్‌లోడ్ చేయండి"
      },
      step6: {
        street: "వీధి చిరునామా",
        streetPlaceholder: "వీధి చిరునామాను నమోదు చేయండి",
        city: "నగరం",
        cityPlaceholder: "నగరంలో ప్రవేశించండి",
        state: "రాష్ట్రం/ప్రావిన్స్",
        statePlaceholder: "రాష్ట్రం లేదా ప్రావిన్స్‌ని నమోదు చేయండి",
        zipCode: "జిప్/పోస్టల్ కోడ్",
        zipCodePlaceholder: "జిప్ లేదా పోస్టల్ కోడ్‌ని నమోదు చేయండి",
        country: "దేశం",
        countryPlaceholder: "దేశాన్ని నమోదు చేయండి"
      },
      step7: {
        selectDays: "అందుబాటులో ఉన్న రోజులను ఎంచుకోండి",
        days: {
          monday: "సోమ",
          tuesday: "మంగళ",
          wednesday: "బుధ",
          thursday: "గురు",
          friday: "శుక్ర",
          saturday: "శని",
          sunday: "సూర్యుడు"
        },
        timeWindows: "సమయం విండోస్",
        addTimeWindow: "సమయ విండోను జోడించండి",
        selectDay: "రోజు ఎంచుకోండి"
      },
      step8: {
        customShifts: "కస్టమ్ షిఫ్ట్‌లు",
        addShift: "Shiftని జోడించండి",
        date: "తేదీ",
        startTime: "ప్రారంభ సమయం",
        endTime: "ముగింపు సమయం",
        notes: "గమనికలు (ఐచ్ఛికం)"
      }
    },
    admin: {
      step1: {
        email: "ఇమెయిల్",
        phone: "ఫోన్",
        password: "పాస్వర్డ్",
        firstName: "మొదటి పేరు",
        firstNamePlaceholder: "మొదటి పేరును నమోదు చేయండి",
        lastName: "చివరి పేరు",
        lastNamePlaceholder: "చివరి పేరును నమోదు చేయండి",
        birthday: "పుట్టినరోజు",
        ssn: "SSN",
        ssnPlaceholder: "సామాజిక భద్రత సంఖ్యను నమోదు చేయండి",
        itin: "ITIN",
        itinPlaceholder: "వర్తిస్తే ITINని నమోదు చేయండి",
        emailPlaceholder: "ఇమెయిల్ చిరునామాను నమోదు చేయండి",
        phonePlaceholder: "ఫోన్ నంబర్‌ను నమోదు చేయండి",
        passwordPlaceholder: "పాస్వర్డ్ను నమోదు చేయండి"
      }
    },
    common: {
      next: "తదుపరి",
      back: "వెనుకకు",
      skip: "దాటవేయి",
      finish: "ముగించు",
      finishAndLogin: "ముగించి & లాగిన్‌కి వెళ్లండి",
      stepSaved: "{step} విజయవంతంగా సేవ్ చేయబడింది",
      stepSkipped: "{step} దాటవేయబడింది",
      registerFailed: "నమోదు విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.",
      registerSuccess: "సైన్అప్ విజయవంతమైంది! దారి మళ్లిస్తోంది...",
      correctFields: "దయచేసి సరి చేయండి: {fields}"
    }
  },
  sw: {
    selection: {
      worker: {
        title: "Mfanyakazi",
        description: "Ninataka kujiunga kama mfanyakazi na kuchukua zamu"
      },
      title: "Jisajili kama mfanyabiashara au mfanyakazi",
      business: {
        title: "Biashara",
        description: "Ninataka kujiunga kama mfanyabiashara na kuajiri wafanyikazi"
      },
      employer: {
        title: "Mwajiri (sio kampuni)",
        description: "Nataka kujiunga kama mwajiri"
      },
      admin: {
        title: "Msimamizi wa Mfumo",
        description: "Ninataka kujiandikisha kama msimamizi wa mfumo"
      },
      loginInstead: "Ingia badala yake"
    },
    steps: {
      worker: {
        4: {
          title: "Vyeti"
        },
        5: {
          title: "Nyaraka"
        },
        1: {
          title: "Taarifa za Kibinafsi"
        },
        2: {
          title: "Majukumu ya Kiwanda na Kazi"
        },
        3: {
          title: "Leseni ya Kuendesha gari"
        },
        6: {
          title: "Anwani"
        },
        7: {
          title: "Upatikanaji wa Jumla"
        },
        8: {
          title: "Mabadiliko Maalum"
        }
      },
      business: {
        1: {
          title: "Taarifa za Kibinafsi"
        },
        2: {
          title: "Aina ya Shirika"
        },
        3: {
          title: "Taarifa za Kampuni"
        },
        4: {
          title: "Majukumu ya Kiwanda na Kazi"
        }
      },
      employer: {
        1: {
          title: "Taarifa za Kibinafsi"
        },
        2: {
          title: "Majukumu ya Kiwanda na Kazi"
        }
      },
      admin: {
        1: {
          title: "Taarifa za Kibinafsi"
        }
      }
    },
    business: {
      step1: {
        email: "Barua pepe",
        phone: "Simu",
        password: "Nenosiri",
        firstName: "Jina la kwanza",
        firstNamePlaceholder: "Ingiza jina la kwanza",
        lastName: "Jina la mwisho",
        lastNamePlaceholder: "Weka jina la mwisho",
        birthday: "Siku ya kuzaliwa",
        ssn: "SSN",
        ssnPlaceholder: "Weka Nambari ya Usalama wa Jamii",
        itin: "ITIN",
        itinPlaceholder: "Ingiza ITIN ikiwa inafaa",
        emailPlaceholder: "Weka barua pepe",
        phonePlaceholder: "Weka nambari ya simu",
        passwordPlaceholder: "Weka nenosiri"
      },
      step4: {
        jobRoles: "Majukumu ya Kazi",
        industry: "Viwanda",
        selectIndustry: "Chagua sekta",
        hearAboutUs: "Ulisikia wapi kutuhusu?",
        hearAboutUsPlaceholder: "k.m., Google, LinkedIn, Rafiki"
      },
      step2: {
        description: "Je, unaunda shirika jipya au unajiunga na lililopo?",
        newOrganization: {
          title: "Shirika Jipya",
          description: "Ninataka kuunda biashara/shirika jipya"
        },
        existingOrganization: {
          title: "Shirika lililopo",
          description: "Ninataka kujiunga na shirika lililopo"
        }
      },
      step3: {
        searchOrganization: "Tafuta Shirika",
        searchPlaceholder: "Tafuta kwa jina la shirika...",
        noResults: "Hakuna mashirika yaliyopatikana. Jaribu neno tofauti la utafutaji.",
        noOrganizations: "Anza kuandika ili kutafuta mashirika...",
        selectedOrganization: "Shirika Lililochaguliwa:",
        companyName: "Jina la Kampuni",
        companyNamePlaceholder: "Ingiza jina la kampuni",
        legalEntityType: "Aina ya Chombo cha Kisheria",
        legalEntityTypePlaceholder: "k.m., AG, GmbH, LLC",
        companyTaxId: "Kitambulisho cha Ushuru cha Kampuni",
        companyTaxIdPlaceholder: "Weka nambari ya kitambulisho cha kodi",
        itin: "ITIN",
        itinPlaceholder: "Ingiza ITIN ikiwa inafaa",
        officialAddress: "Anwani Rasmi",
        officialAddressPlaceholder: "Weka anwani ya biashara iliyosajiliwa",
        vatNumber: "Nambari ya VAT",
        vatNumberPlaceholder: "Weka nambari ya VAT",
        registrationNumber: "Nambari ya Usajili",
        registrationNumberPlaceholder: "Weka nambari ya usajili wa biashara",
        differentBillingAddress: "Tumia anwani tofauti ya kutuma bili",
        billingAddress: "Anwani ya Malipo",
        billingAddressPlaceholder: "Weka anwani ya kutuma bili ikiwa tofauti"
      }
    },
    employer: {
      step1: {
        email: "Barua pepe",
        phone: "Simu",
        password: "Nenosiri",
        firstName: "Jina la kwanza",
        firstNamePlaceholder: "Ingiza jina la kwanza",
        lastName: "Jina la mwisho",
        lastNamePlaceholder: "Weka jina la mwisho",
        birthday: "Siku ya kuzaliwa",
        ssn: "SSN",
        ssnPlaceholder: "Weka Nambari ya Usalama wa Jamii",
        itin: "ITIN",
        itinPlaceholder: "Ingiza ITIN ikiwa inafaa",
        emailPlaceholder: "Weka barua pepe",
        phonePlaceholder: "Weka nambari ya simu",
        passwordPlaceholder: "Weka nenosiri",
        checkingEmail: "Inakagua barua pepe...",
        checkingPhone: "Inaangalia simu...",
        errors: {
          firstNameRequired: "Tafadhali weka jina lako la kwanza.",
          firstNameInvalid: "Jina la kwanza lazima liwe angalau herufi 2.",
          lastNameRequired: "Tafadhali weka jina lako la mwisho.",
          lastNameInvalid: "Jina la mwisho lazima liwe na angalau herufi 2.",
          emailRequired: "Tafadhali ingiza barua pepe yako.",
          emailInvalid: "Weka barua pepe halali (k.m. name@example.com).",
          emailExists: "Barua pepe hii tayari imesajiliwa.",
          phoneRequired: "Tafadhali weka nambari yako ya simu.",
          phoneInvalid: "Weka nambari sahihi ya simu ya mkononi iliyo na msimbo wa nchi (k.m. +1 555 123 4567).",
          phoneExists: "Nambari hii ya simu tayari imesajiliwa.",
          ssnRequired: "Tafadhali weka SSN yako.",
          ssnInvalid: "SSN lazima iwe na tarakimu 9 haswa.",
          itinInvalid: "ITIN lazima iwe na tarakimu 9 na ianze na 9.",
          passwordRequired: "Tafadhali weka nenosiri.",
          passwordInvalid: "Tumia angalau herufi 8 zilizo na juu, chini, nambari na herufi maalum.",
          birthdayRequired: "Tafadhali weka siku yako ya kuzaliwa.",
          birthdayTooYoung: "Lazima uwe na angalau umri wa miaka {age}."
        }
      },
      step2: {
        jobRoles: "Majukumu ya Kazi",
        industry: "Viwanda",
        selectIndustry: "Chagua sekta",
        hearAboutUs: "Ulisikia wapi kutuhusu?",
        hearAboutUsPlaceholder: "k.m., Google, LinkedIn, Rafiki"
      }
    },
    worker: {
      step1: {
        email: "Barua pepe",
        phone: "Simu",
        password: "Nenosiri",
        firstName: "Jina la kwanza",
        firstNamePlaceholder: "Ingiza jina la kwanza",
        lastName: "Jina la mwisho",
        lastNamePlaceholder: "Weka jina la mwisho",
        birthday: "Siku ya kuzaliwa",
        ssn: "SSN",
        ssnPlaceholder: "Weka Nambari ya Usalama wa Jamii",
        itin: "ITIN",
        itinPlaceholder: "Ingiza ITIN ikiwa inafaa",
        emailPlaceholder: "Weka barua pepe",
        phonePlaceholder: "Weka nambari ya simu",
        passwordPlaceholder: "Weka nenosiri"
      },
      step2: {
        jobRoles: "Majukumu ya Kazi",
        industry: "Sekta (Kitengo cha Wajibu wa Kazi)",
        selectIndustry: "Chagua sekta",
        minJobRoles: "Chagua angalau jukumu 1 la kazi ili kuendelea.",
        selectIndustryHint: "Chagua tasnia ili uone majukumu yake ya kazi.",
        loadingRoles: "Inapakia majukumu ya kazi...",
        experiences: "Uzoefu wa Kazi",
        addExperience: "Ongeza Uzoefu",
        selectJobRole: "Chagua jukumu la kazi",
        years: "Miaka",
        months: "Miezi",
        days: "Siku"
      },
      step4: {
        certificates: "Vyeti",
        modal: {
          cancel: "Ghairi",
          title: "Ongeza Cheti",
          selectCertificate: "Chagua Cheti",
          selectCertificatePlaceholder: "Chagua aina ya cheti",
          other: "Nyingine",
          customName: "Jina la Cheti",
          customNamePlaceholder: "Weka jina la cheti",
          expiryDate: "Tarehe ya kuisha (Si lazima)",
          uploadFile: "Pakia Faili ya Cheti",
          uploadFilePlaceholder: "Bofya ili kupakia au buruta na uangushe",
          add: "Ongeza"
        },
        addCertificate: "Ongeza Cheti",
        noCertificates: "Bado hakuna vyeti vilivyoongezwa"
      },
      step5: {
        documents: "Nyaraka",
        modal: {
          cancel: "Ghairi",
          title: "Ongeza Hati",
          selectDocument: "Chagua Aina ya Hati",
          selectDocumentPlaceholder: "Chagua aina ya hati",
          other: "Nyingine",
          customType: "Aina ya Hati",
          customTypePlaceholder: "Ingiza aina ya hati",
          frontImage: "Picha ya Mbele",
          backImage: "Picha ya Nyuma",
          uploadFront: "Pakia picha ya mbele",
          uploadBack: "Pakia picha ya nyuma",
          uploadFile: "Pakia Faili ya Hati",
          uploadFilePlaceholder: "Bofya ili kupakia au buruta na uangushe",
          add: "Ongeza"
        },
        addDocument: "Ongeza Hati",
        noDocuments: "Bado hakuna hati zilizoongezwa"
      },
      step3: {
        licenseNumber: "Nambari ya Leseni",
        licenseNumberPlaceholder: "Weka nambari ya leseni ya kuendesha gari",
        issueDate: "Tarehe ya Kutolewa",
        expiryDate: "Tarehe ya kumalizika muda wake",
        frontImage: "Picha ya Mbele",
        backImage: "Picha ya Nyuma",
        uploadFront: "Pakia mbele ya leseni",
        uploadBack: "Pakia nyuma ya leseni"
      },
      step6: {
        street: "Anwani ya Mtaa",
        streetPlaceholder: "Weka anwani ya mtaa",
        city: "Jiji",
        cityPlaceholder: "Ingiza jiji",
        state: "Jimbo/Mkoa",
        statePlaceholder: "Ingiza jimbo au mkoa",
        zipCode: "Msimbo wa ZIP/Posta",
        zipCodePlaceholder: "Weka ZIP au msimbo wa posta",
        country: "Nchi",
        countryPlaceholder: "Ingiza nchi"
      },
      step7: {
        selectDays: "Chagua Siku Zinazopatikana",
        days: {
          monday: "Mon",
          tuesday: "Jumanne",
          wednesday: "Jumatano",
          thursday: "Alhamisi",
          friday: "Ijumaa",
          saturday: "Sat",
          sunday: "Jua"
        },
        timeWindows: "Muda wa Windows",
        addTimeWindow: "Ongeza Dirisha la Wakati",
        selectDay: "Chagua siku"
      },
      step8: {
        customShifts: "Mabadiliko Maalum",
        addShift: "Ongeza Shift",
        date: "Tarehe",
        startTime: "Wakati wa Kuanza",
        endTime: "Wakati wa Mwisho",
        notes: "Vidokezo (si lazima)"
      }
    },
    admin: {
      step1: {
        email: "Barua pepe",
        phone: "Simu",
        password: "Nenosiri",
        firstName: "Jina la kwanza",
        firstNamePlaceholder: "Ingiza jina la kwanza",
        lastName: "Jina la mwisho",
        lastNamePlaceholder: "Weka jina la mwisho",
        birthday: "Siku ya kuzaliwa",
        ssn: "SSN",
        ssnPlaceholder: "Weka Nambari ya Usalama wa Jamii",
        itin: "ITIN",
        itinPlaceholder: "Ingiza ITIN ikiwa inafaa",
        emailPlaceholder: "Weka barua pepe",
        phonePlaceholder: "Weka nambari ya simu",
        passwordPlaceholder: "Weka nenosiri"
      }
    },
    common: {
      next: "Inayofuata",
      back: "Nyuma",
      skip: "Ruka",
      finish: "Maliza",
      finishAndLogin: "Maliza na Nenda kwa Ingia",
      stepSaved: "{step} imehifadhiwa",
      stepSkipped: "{step} imerukwa",
      registerFailed: "Usajili umeshindwa. Tafadhali jaribu tena.",
      registerSuccess: "Umejisajili! Inaelekeza kwingine...",
      correctFields: "Tafadhali sahihisha: {fields}"
    }
  },
  ha: {
    selection: {
      worker: {
        title: "Ma'aikaci",
        description: "Ina so in shiga a matsayin ma'aikaci kuma in ɗauki canje-canje"
      },
      title: "Yi rajista azaman kasuwanci ko ma'aikaci",
      business: {
        title: "Kasuwanci",
        description: "Ina so in shiga a matsayin kasuwanci kuma in dauki ma'aikata"
      },
      employer: {
        title: "Ma'aikaci (ba kamfani ba)",
        description: "Ina so in shiga a matsayin mai aiki"
      },
      admin: {
        title: "Mai Gudanar da Tsarin",
        description: "Ina so in yi rajista azaman mai gudanar da tsarin"
      },
      loginInstead: "Shiga maimakon"
    },
    steps: {
      worker: {
        4: {
          title: "Takaddun shaida"
        },
        5: {
          title: "Takardu"
        },
        1: {
          title: "Bayanan sirri"
        },
        2: {
          title: "Masana'antu & Matsayin Ayyuka"
        },
        3: {
          title: "Lasin Tuki"
        },
        6: {
          title: "Adireshi"
        },
        7: {
          title: "Gabaɗaya Kasancewa"
        },
        8: {
          title: "Canje-canje na Musamman"
        }
      },
      business: {
        1: {
          title: "Bayanan sirri"
        },
        2: {
          title: "Nau'in Ƙungiya"
        },
        3: {
          title: "Bayanin Kamfanin"
        },
        4: {
          title: "Masana'antu & Matsayin Ayyuka"
        }
      },
      employer: {
        1: {
          title: "Bayanan sirri"
        },
        2: {
          title: "Masana'antu & Matsayin Ayyuka"
        }
      },
      admin: {
        1: {
          title: "Bayanan sirri"
        }
      }
    },
    business: {
      step1: {
        email: "Imel",
        phone: "Waya",
        password: "Kalmar wucewa",
        firstName: "Sunan Farko",
        firstNamePlaceholder: "Shigar da suna na farko",
        lastName: "Sunan Ƙarshe",
        lastNamePlaceholder: "Shigar da suna na ƙarshe",
        birthday: "Ranar haihuwa",
        ssn: "SSN",
        ssnPlaceholder: "Shigar da Lambar Tsaro",
        itin: "ITIN",
        itinPlaceholder: "Shigar da ITIN idan an buƙata",
        emailPlaceholder: "Shigar da adireshin imel",
        phonePlaceholder: "Shigar da lambar waya",
        passwordPlaceholder: "Shigar da kalmar wucewa"
      },
      step4: {
        jobRoles: "Matsayin Aiki",
        industry: "Masana'antu",
        selectIndustry: "Zaɓi masana'antu",
        hearAboutUs: "A ina ka ji labarin mu?",
        hearAboutUsPlaceholder: "misali, Google, LinkedIn, Aboki"
      },
      step2: {
        description: "Shin kuna ƙirƙira sabuwar ƙungiya ko shiga wacce take?",
        newOrganization: {
          title: "Sabuwar Kungiya",
          description: "Ina so in ƙirƙiri sabuwar kasuwanci/ƙungiya"
        },
        existingOrganization: {
          title: "Ƙungiya Mai Ciki",
          description: "Ina so in shiga ƙungiyar da ke akwai"
        }
      },
      step3: {
        searchOrganization: "Ƙungiyar Bincike",
        searchPlaceholder: "Bincika da sunan kungiya...",
        noResults: "Ba a sami ƙungiyoyi ba. Gwada wani kalmar nema daban.",
        noOrganizations: "Fara bugawa don nemo ƙungiyoyi...",
        selectedOrganization: "Ƙungiya da aka zaɓa:",
        companyName: "Sunan Kamfanin",
        companyNamePlaceholder: "Shigar da sunan kamfani",
        legalEntityType: "Nau'in Haƙƙin Shari'a",
        legalEntityTypePlaceholder: "misali, AG, GmbH, LLC",
        companyTaxId: "ID Harajin Kamfanin",
        companyTaxIdPlaceholder: "Shigar da lambar shaidar haraji",
        itin: "ITIN",
        itinPlaceholder: "Shigar da ITIN idan an buƙata",
        officialAddress: "Adireshin hukuma",
        officialAddressPlaceholder: "Shigar da adireshin kasuwanci mai rijista",
        vatNumber: "Lambar VAT",
        vatNumberPlaceholder: "Shigar da lambar VAT",
        registrationNumber: "Lambar Rijista",
        registrationNumberPlaceholder: "Shigar da lambar rajistar kasuwanci",
        differentBillingAddress: "Yi amfani da adireshin lissafin kuɗi daban-daban",
        billingAddress: "Adireshin Biyan Kuɗi",
        billingAddressPlaceholder: "Shigar da adireshin lissafin kuɗi idan ya bambanta"
      }
    },
    employer: {
      step1: {
        email: "Imel",
        phone: "Waya",
        password: "Kalmar wucewa",
        firstName: "Sunan Farko",
        firstNamePlaceholder: "Shigar da suna na farko",
        lastName: "Sunan Ƙarshe",
        lastNamePlaceholder: "Shigar da suna na ƙarshe",
        birthday: "Ranar haihuwa",
        ssn: "SSN",
        ssnPlaceholder: "Shigar da Lambar Tsaro",
        itin: "ITIN",
        itinPlaceholder: "Shigar da ITIN idan an buƙata",
        emailPlaceholder: "Shigar da adireshin imel",
        phonePlaceholder: "Shigar da lambar waya",
        passwordPlaceholder: "Shigar da kalmar wucewa",
        checkingEmail: "Ana duba imel…",
        checkingPhone: "Ana duba waya…",
        errors: {
          firstNameRequired: "Da fatan za a shigar da sunan ku na farko.",
          firstNameInvalid: "Dole ne sunan farko ya zama aƙalla haruffa 2.",
          lastNameRequired: "Da fatan za a shigar da sunan ku na ƙarshe.",
          lastNameInvalid: "Dole ne sunan ƙarshe ya zama aƙalla haruffa 2.",
          emailRequired: "Da fatan za a shigar da adireshin imel ɗin ku.",
          emailInvalid: "Shigar da ingantaccen imel (misali name@example.com).",
          emailExists: "An riga an yiwa wannan imel ɗin rijista.",
          phoneRequired: "Da fatan za a shigar da lambar wayar ku.",
          phoneInvalid: "Shigar da ingantacciyar lambar wayar hannu tare da lambar ƙasa (misali +1 555 123 4567).",
          phoneExists: "An riga an yi rijista wannan lambar wayar hannu.",
          ssnRequired: "Da fatan za a shigar da SSN naku.",
          ssnInvalid: "SSN dole ne ya zama daidai lambobi 9.",
          itinInvalid: "ITIN dole ne ya zama lambobi 9 kuma ya fara da 9.",
          passwordRequired: "Da fatan za a shigar da kalmar wucewa.",
          passwordInvalid: "Yi amfani da aƙalla haruffa 8 tare da babba, ƙasa, lamba, da hali na musamman.",
          birthdayRequired: "Da fatan za a shigar da ranar haihuwar ku.",
          birthdayTooYoung: "Dole ne ku kasance aƙalla shekaru {age}."
        }
      },
      step2: {
        jobRoles: "Matsayin Aiki",
        industry: "Masana'antu",
        selectIndustry: "Zaɓi masana'antu",
        hearAboutUs: "A ina ka ji labarin mu?",
        hearAboutUsPlaceholder: "misali, Google, LinkedIn, Aboki"
      }
    },
    worker: {
      step1: {
        email: "Imel",
        phone: "Waya",
        password: "Kalmar wucewa",
        firstName: "Sunan Farko",
        firstNamePlaceholder: "Shigar da suna na farko",
        lastName: "Sunan Ƙarshe",
        lastNamePlaceholder: "Shigar da suna na ƙarshe",
        birthday: "Ranar haihuwa",
        ssn: "SSN",
        ssnPlaceholder: "Shigar da Lambar Tsaro",
        itin: "ITIN",
        itinPlaceholder: "Shigar da ITIN idan an buƙata",
        emailPlaceholder: "Shigar da adireshin imel",
        phonePlaceholder: "Shigar da lambar waya",
        passwordPlaceholder: "Shigar da kalmar wucewa"
      },
      step2: {
        jobRoles: "Matsayin Aiki",
        industry: "Masana'antu (Kasuwancin Ayyukan Ayyuka)",
        selectIndustry: "Zaɓi masana'antu",
        minJobRoles: "Zaɓi aƙalla rawar aiki 1 don ci gaba.",
        selectIndustryHint: "Zaɓi masana'antu don ganin ayyukanta.",
        loadingRoles: "Ana loda ayyukan aiki…",
        experiences: "Kwarewar Aiki",
        addExperience: "Ƙara Kwarewa",
        selectJobRole: "Zaɓi rawar aiki",
        years: "Shekaru",
        months: "Watanni",
        days: "Kwanaki"
      },
      step4: {
        certificates: "Takaddun shaida",
        modal: {
          cancel: "Soke",
          title: "Ƙara Takaddun shaida",
          selectCertificate: "Zaɓi Takaddun shaida",
          selectCertificatePlaceholder: "Zaɓi nau'in takaddun shaida",
          other: "Sauran",
          customName: "Sunan Takaddun shaida",
          customNamePlaceholder: "Shigar da sunan takardar shaida",
          expiryDate: "Ranar Karewa (Na zaɓi)",
          uploadFile: "Loda Fayil Takaddun shaida",
          uploadFilePlaceholder: "Danna don loda ko ja da sauke",
          add: "Ƙara"
        },
        addCertificate: "Ƙara Takaddun shaida",
        noCertificates: "Ba a ƙara takaddun shaida ba tukuna"
      },
      step5: {
        documents: "Takardu",
        modal: {
          cancel: "Soke",
          title: "Ƙara Takardu",
          selectDocument: "Zaɓi Nau'in Takardu",
          selectDocumentPlaceholder: "Zaɓi nau'in takarda",
          other: "Sauran",
          customType: "Nau'in Takardu",
          customTypePlaceholder: "Shigar da nau'in takarda",
          frontImage: "Hoton gaba",
          backImage: "Hoton Baya",
          uploadFront: "Loda hoton gaba",
          uploadBack: "Loda hoto baya",
          uploadFile: "Loda Fayil Takardu",
          uploadFilePlaceholder: "Danna don loda ko ja da sauke",
          add: "Ƙara"
        },
        addDocument: "Ƙara Takardu",
        noDocuments: "Ba a ƙara ƙarin takaddun ba tukuna"
      },
      step3: {
        licenseNumber: "Lambar lasisi",
        licenseNumberPlaceholder: "Shigar da lambar lasisin tuƙi",
        issueDate: "Ranar fitowa",
        expiryDate: "Ranar Karewa",
        frontImage: "Hoton gaba",
        backImage: "Hoton Baya",
        uploadFront: "Loda gaban lasisi",
        uploadBack: "Loda baya lasisi"
      },
      step6: {
        street: "Adireshin titi",
        streetPlaceholder: "Shigar da adireshin titi",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "Imel",
        phone: "Waya",
        password: "Kalmar wucewa",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "Na gaba",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  it: {
    selection: {
      worker: {
        title: "Lavoratore",
        description: "I want to join as a worker and pick up shifts"
      },
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      worker: {
        4: {
          title: "Certificati"
        },
        5: {
          title: "Documenti"
        },
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telefono",
        password: "Parola d'ordine",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step4: {
        jobRoles: "Ruoli lavorativi",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telefono",
        password: "Parola d'ordine",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        jobRoles: "Ruoli lavorativi",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telefono",
        password: "Parola d'ordine",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        jobRoles: "Ruoli lavorativi",
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step4: {
        certificates: "Certificati",
        modal: {
          cancel: "Annulla",
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet"
      },
      step5: {
        documents: "Documenti",
        modal: {
          cancel: "Annulla",
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addDocument: "Add Document",
        noDocuments: "No documents added yet"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telefono",
        password: "Parola d'ordine",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "Avanti",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  pl: {
    selection: {
      worker: {
        title: "Pracownik",
        description: "I want to join as a worker and pick up shifts"
      },
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      worker: {
        4: {
          title: "Certyfikaty"
        },
        5: {
          title: "Dokumenty"
        },
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Hasło",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step4: {
        jobRoles: "Role służbowe",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Hasło",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        jobRoles: "Role służbowe",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Hasło",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        jobRoles: "Role służbowe",
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step4: {
        certificates: "Certyfikaty",
        modal: {
          cancel: "Anuluj",
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet"
      },
      step5: {
        documents: "Dokumenty",
        modal: {
          cancel: "Anuluj",
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addDocument: "Add Document",
        noDocuments: "No documents added yet"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Hasło",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "Następny",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  uk: {
    selection: {
      worker: {
        title: "робітник",
        description: "I want to join as a worker and pick up shifts"
      },
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      worker: {
        4: {
          title: "Сертифікати"
        },
        5: {
          title: "Документи"
        },
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        email: "Електронна пошта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step4: {
        jobRoles: "Посадові ролі",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      }
    },
    employer: {
      step1: {
        email: "Електронна пошта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        jobRoles: "Посадові ролі",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "Електронна пошта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        jobRoles: "Посадові ролі",
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step4: {
        certificates: "Сертифікати",
        modal: {
          cancel: "Скасувати",
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet"
      },
      step5: {
        documents: "Документи",
        modal: {
          cancel: "Скасувати",
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addDocument: "Add Document",
        noDocuments: "No documents added yet"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "Електронна пошта",
        phone: "Телефон",
        password: "Пароль",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "Далі",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  ro: {
    selection: {
      worker: {
        title: "Muncitor",
        description: "I want to join as a worker and pick up shifts"
      },
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      worker: {
        4: {
          title: "Certificate"
        },
        5: {
          title: "Documente"
        },
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Parolă",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step4: {
        jobRoles: "Rolurile postului",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Parolă",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        jobRoles: "Rolurile postului",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Parolă",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        jobRoles: "Rolurile postului",
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step4: {
        certificates: "Certificate",
        modal: {
          cancel: "Anulează",
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet"
      },
      step5: {
        documents: "Documente",
        modal: {
          cancel: "Anulează",
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addDocument: "Add Document",
        noDocuments: "No documents added yet"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telefon",
        password: "Parolă",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "În continuare",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  nl: {
    selection: {
      worker: {
        title: "Werknemer",
        description: "I want to join as a worker and pick up shifts"
      },
      title: "Sign up as a business or a worker",
      business: {
        title: "Business",
        description: "I want to join as a business and hire workers"
      },
      employer: {
        title: "Employer (not a company)",
        description: "I want to join as an employer"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Log in instead"
    },
    steps: {
      worker: {
        4: {
          title: "Certificaten"
        },
        5: {
          title: "Documenten"
        },
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        },
        3: {
          title: "Driving License"
        },
        6: {
          title: "Address"
        },
        7: {
          title: "General Availability"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      business: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Organization Type"
        },
        3: {
          title: "Company Information"
        },
        4: {
          title: "Industry & Job Roles"
        }
      },
      employer: {
        1: {
          title: "Personal Information"
        },
        2: {
          title: "Industry & Job Roles"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    },
    business: {
      step1: {
        email: "E-mail",
        phone: "Telefoon",
        password: "Wachtwoord",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step4: {
        jobRoles: "Functierollen",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      },
      step2: {
        description: "Are you creating a new organization or joining an existing one?",
        newOrganization: {
          title: "New Organization",
          description: "I want to create a new business/organization"
        },
        existingOrganization: {
          title: "Existing Organization",
          description: "I want to join an existing organization"
        }
      },
      step3: {
        searchOrganization: "Search Organization",
        searchPlaceholder: "Search by organization name...",
        noResults: "No organizations found. Try a different search term.",
        noOrganizations: "Start typing to search for organizations...",
        selectedOrganization: "Selected Organization:",
        companyName: "Company Name",
        companyNamePlaceholder: "Enter company name",
        legalEntityType: "Legal Entity Type",
        legalEntityTypePlaceholder: "e.g., AG, GmbH, LLC",
        companyTaxId: "Company Tax ID",
        companyTaxIdPlaceholder: "Enter tax identification number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        officialAddress: "Official Address",
        officialAddressPlaceholder: "Enter registered business address",
        vatNumber: "VAT Number",
        vatNumberPlaceholder: "Enter VAT number",
        registrationNumber: "Registration Number",
        registrationNumberPlaceholder: "Enter business registration number",
        differentBillingAddress: "Use different billing address",
        billingAddress: "Billing Address",
        billingAddressPlaceholder: "Enter billing address if different"
      }
    },
    employer: {
      step1: {
        email: "E-mail",
        phone: "Telefoon",
        password: "Wachtwoord",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password",
        checkingEmail: "Checking email…",
        checkingPhone: "Checking phone…",
        errors: {
          firstNameRequired: "Please enter your first name.",
          firstNameInvalid: "First name must be at least 2 letters.",
          lastNameRequired: "Please enter your last name.",
          lastNameInvalid: "Last name must be at least 2 letters.",
          emailRequired: "Please enter your email address.",
          emailInvalid: "Enter a valid email (e.g. name@example.com).",
          emailExists: "This email is already registered.",
          phoneRequired: "Please enter your mobile number.",
          phoneInvalid: "Enter a valid mobile number with country code (e.g. +1 555 123 4567).",
          phoneExists: "This mobile number is already registered.",
          ssnRequired: "Please enter your SSN.",
          ssnInvalid: "SSN must be exactly 9 digits.",
          itinInvalid: "ITIN must be 9 digits and start with 9.",
          passwordRequired: "Please enter a password.",
          passwordInvalid: "Use at least 8 characters with upper, lower, number, and a special character.",
          birthdayRequired: "Please enter your birthday.",
          birthdayTooYoung: "You must be at least {age} years old."
        }
      },
      step2: {
        jobRoles: "Functierollen",
        industry: "Industry",
        selectIndustry: "Select industry",
        hearAboutUs: "Where did you hear about us?",
        hearAboutUsPlaceholder: "e.g., Google, LinkedIn, Friend"
      }
    },
    worker: {
      step1: {
        email: "E-mail",
        phone: "Telefoon",
        password: "Wachtwoord",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      },
      step2: {
        jobRoles: "Functierollen",
        industry: "Industry (Job Role Category)",
        selectIndustry: "Select industry",
        minJobRoles: "Select at least 1 job role to continue.",
        selectIndustryHint: "Select an industry to see its job roles.",
        loadingRoles: "Loading job roles…",
        experiences: "Work Experience",
        addExperience: "Add Experience",
        selectJobRole: "Select job role",
        years: "Years",
        months: "Months",
        days: "Days"
      },
      step4: {
        certificates: "Certificaten",
        modal: {
          cancel: "Annuleer",
          title: "Add Certificate",
          selectCertificate: "Select Certificate",
          selectCertificatePlaceholder: "Choose a certificate type",
          other: "Other",
          customName: "Certificate Name",
          customNamePlaceholder: "Enter certificate name",
          expiryDate: "Expiry Date (Optional)",
          uploadFile: "Upload Certificate File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addCertificate: "Add Certificate",
        noCertificates: "No certificates added yet"
      },
      step5: {
        documents: "Documenten",
        modal: {
          cancel: "Annuleer",
          title: "Add Document",
          selectDocument: "Select Document Type",
          selectDocumentPlaceholder: "Choose a document type",
          other: "Other",
          customType: "Document Type",
          customTypePlaceholder: "Enter document type",
          frontImage: "Front Image",
          backImage: "Back Image",
          uploadFront: "Upload front image",
          uploadBack: "Upload back image",
          uploadFile: "Upload Document File",
          uploadFilePlaceholder: "Click to upload or drag and drop",
          add: "Add"
        },
        addDocument: "Add Document",
        noDocuments: "No documents added yet"
      },
      step3: {
        licenseNumber: "License Number",
        licenseNumberPlaceholder: "Enter driving license number",
        issueDate: "Issue Date",
        expiryDate: "Expiry Date",
        frontImage: "Front Image",
        backImage: "Back Image",
        uploadFront: "Upload front of license",
        uploadBack: "Upload back of license"
      },
      step6: {
        street: "Street Address",
        streetPlaceholder: "Enter street address",
        city: "City",
        cityPlaceholder: "Enter city",
        state: "State/Province",
        statePlaceholder: "Enter state or province",
        zipCode: "ZIP/Postal Code",
        zipCodePlaceholder: "Enter ZIP or postal code",
        country: "Country",
        countryPlaceholder: "Enter country"
      },
      step7: {
        selectDays: "Select Available Days",
        days: {
          monday: "Mon",
          tuesday: "Tue",
          wednesday: "Wed",
          thursday: "Thu",
          friday: "Fri",
          saturday: "Sat",
          sunday: "Sun"
        },
        timeWindows: "Time Windows",
        addTimeWindow: "Add Time Window",
        selectDay: "Select day"
      },
      step8: {
        customShifts: "Custom Shifts",
        addShift: "Add Shift",
        date: "Date",
        startTime: "Start Time",
        endTime: "End Time",
        notes: "Notes (optional)"
      }
    },
    admin: {
      step1: {
        email: "E-mail",
        phone: "Telefoon",
        password: "Wachtwoord",
        firstName: "First Name",
        firstNamePlaceholder: "Enter first name",
        lastName: "Last Name",
        lastNamePlaceholder: "Enter last name",
        birthday: "Birthday",
        ssn: "SSN",
        ssnPlaceholder: "Enter Social Security Number",
        itin: "ITIN",
        itinPlaceholder: "Enter ITIN if applicable",
        emailPlaceholder: "Enter email address",
        phonePlaceholder: "Enter phone number",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "Volgende",
      back: "Back",
      skip: "Skip",
      finish: "Finish",
      finishAndLogin: "Finish & Go to Login",
      stepSaved: "{step} saved successfully",
      stepSkipped: "{step} skipped",
      registerFailed: "Registration failed. Please try again.",
      registerSuccess: "Signup successful! Redirecting…",
      correctFields: "Please correct: {fields}"
    }
  },
  tr: {
    business: {
      step1: {
        email: "E-posta",
        phone: "Telefon",
        password: "Şifre",
        firstName: "Ad",
        firstNamePlaceholder: "Adı girin",
        lastName: "Soyad",
        lastNamePlaceholder: "Soyadı girin",
        birthday: "Doğum Tarihi",
        ssn: "SSN",
        ssnPlaceholder: "Sosyal Güvenlik Numarasını girin",
        itin: "ITIN",
        itinPlaceholder: "Varsa ITIN girin",
        emailPlaceholder: "E-posta adresini girin",
        phonePlaceholder: "Telefon numarasını girin",
        passwordPlaceholder: "Şifre girin"
      },
      step2: {
        description: "Yeni bir organizasyon mu oluşturuyorsunuz yoksa mevcut bir organizasyona mı katılıyorsunuz?",
        newOrganization: {
          title: "Yeni Organizasyon",
          description: "Yeni bir işletme/organizasyon oluşturmak istiyorum"
        },
        existingOrganization: {
          title: "Mevcut Organizasyon",
          description: "Mevcut bir organizasyona katılmak istiyorum"
        }
      },
      step3: {
        searchOrganization: "Organizasyon Ara",
        searchPlaceholder: "Organizasyon adına göre ara...",
        noResults: "Organizasyon bulunamadı. Farklı bir arama terimi deneyin.",
        noOrganizations: "Organizasyonları aramak için yazmaya başlayın...",
        selectedOrganization: "Seçilen Organizasyon:",
        companyName: "Şirket Adı",
        companyNamePlaceholder: "Şirket adını girin",
        legalEntityType: "Yasal Varlık Türü",
        legalEntityTypePlaceholder: "örn. AG, GmbH, LLC",
        companyTaxId: "Şirket Vergi Kimlik No",
        companyTaxIdPlaceholder: "Vergi kimlik numarasını girin",
        itin: "ITIN",
        itinPlaceholder: "Varsa ITIN girin",
        officialAddress: "Resmi Adres",
        officialAddressPlaceholder: "Kayıtlı iş adresini girin",
        vatNumber: "KDV Numarası",
        vatNumberPlaceholder: "KDV numarasını girin",
        registrationNumber: "Kayıt Numarası",
        registrationNumberPlaceholder: "İş kayıt numarasını girin",
        differentBillingAddress: "Farklı fatura adresi kullan",
        billingAddress: "Fatura Adresi",
        billingAddressPlaceholder: "Farklıysa fatura adresini girin"
      },
      step4: {
        industry: "Sektör",
        selectIndustry: "Sektör seçin",
        jobRoles: "İş Rolleri",
        hearAboutUs: "Bizi nereden duydunuz?",
        hearAboutUsPlaceholder: "örn. Google, LinkedIn, Arkadaş"
      }
    },
    employer: {
      step1: {
        email: "E-posta",
        phone: "Telefon",
        password: "Şifre",
        firstName: "Ad",
        firstNamePlaceholder: "Adı girin",
        lastName: "Soyad",
        lastNamePlaceholder: "Soyadı girin",
        birthday: "Doğum Tarihi",
        ssn: "SSN",
        ssnPlaceholder: "Sosyal Güvenlik Numarasını girin",
        itin: "ITIN",
        itinPlaceholder: "Varsa ITIN girin",
        emailPlaceholder: "E-posta adresini girin",
        phonePlaceholder: "Telefon numarasını girin",
        passwordPlaceholder: "Şifre girin",
        checkingEmail: "E-posta kontrol ediliyor…",
        checkingPhone: "Telefon kontrol ediliyor…",
        errors: {
          firstNameRequired: "Lütfen adınızı girin.",
          firstNameInvalid: "Ad en az 2 harf olmalıdır.",
          lastNameRequired: "Lütfen soyadınızı girin.",
          lastNameInvalid: "Soyad en az 2 harf olmalıdır.",
          emailRequired: "Lütfen e-posta adresinizi girin.",
          emailInvalid: "Geçerli bir e-posta girin (örn. isim@ornek.com).",
          emailExists: "Bu e-posta zaten kayıtlı.",
          phoneRequired: "Lütfen cep telefonu numaranızı girin.",
          phoneInvalid: "Ülke kodu ile geçerli bir numara girin (örn. +90 532 123 4567).",
          phoneExists: "Bu cep telefonu numarası zaten kayıtlı.",
          ssnRequired: "Lütfen SSN girin.",
          ssnInvalid: "SSN tam olarak 9 rakam olmalıdır.",
          itinInvalid: "ITIN 9 rakam olmalı ve 9 ile başlamalıdır.",
          passwordRequired: "Lütfen bir şifre girin.",
          passwordInvalid: "En az 8 karakter; büyük/küçük harf, rakam ve özel karakter kullanın.",
          birthdayRequired: "Lütfen doğum tarihinizi girin.",
          birthdayTooYoung: "En az {age} yaşında olmalısınız."
        }
      },
      step2: {
        industry: "Sektör",
        selectIndustry: "Sektör seçin",
        jobRoles: "İş Rolleri",
        hearAboutUs: "Bizi nereden duydunuz?",
        hearAboutUsPlaceholder: "örn. Google, LinkedIn, Arkadaş"
      }
    },
    worker: {
      step1: {
        email: "E-posta",
        phone: "Telefon",
        password: "Şifre",
        firstName: "Ad",
        firstNamePlaceholder: "Adı girin",
        lastName: "Soyad",
        lastNamePlaceholder: "Soyadı girin",
        birthday: "Doğum Tarihi",
        ssn: "SSN",
        ssnPlaceholder: "Sosyal Güvenlik Numarasını girin",
        itin: "ITIN",
        itinPlaceholder: "Varsa ITIN girin",
        emailPlaceholder: "E-posta adresini girin",
        phonePlaceholder: "Telefon numarasını girin",
        passwordPlaceholder: "Şifre girin"
      },
      step4: {
        modal: {
          cancel: "İptal",
          title: "Sertifika Ekle",
          selectCertificate: "Sertifika Seç",
          selectCertificatePlaceholder: "Bir sertifika türü seçin",
          other: "Diğer",
          customName: "Sertifika Adı",
          customNamePlaceholder: "Sertifika adını girin",
          expiryDate: "Son Kullanma Tarihi (İsteğe Bağlı)",
          uploadFile: "Sertifika Dosyası Yükle",
          uploadFilePlaceholder: "Yüklemek için tıklayın veya sürükleyip bırakın",
          add: "Ekle"
        },
        certificates: "Sertifikalar",
        addCertificate: "Sertifika Ekle",
        noCertificates: "Henüz sertifika eklenmedi"
      },
      step5: {
        modal: {
          cancel: "İptal",
          title: "Belge Ekle",
          selectDocument: "Belge Türü Seç",
          selectDocumentPlaceholder: "Bir belge türü seçin",
          other: "Diğer",
          customType: "Belge Türü",
          customTypePlaceholder: "Belge türünü girin",
          frontImage: "Ön Yüz",
          backImage: "Arka Yüz",
          uploadFront: "Ön yüzü yükle",
          uploadBack: "Arka yüzü yükle",
          uploadFile: "Belge Dosyası Yükle",
          uploadFilePlaceholder: "Yüklemek için tıklayın veya sürükleyip bırakın",
          add: "Ekle"
        },
        documents: "Belgeler",
        addDocument: "Belge Ekle",
        noDocuments: "Henüz belge eklenmedi"
      },
      step2: {
        industry: "Sektör (İş Rolü Kategorisi)",
        selectIndustry: "Sektör seçin",
        jobRoles: "İş Rolleri",
        minJobRoles: "Devam etmek için en az 1 iş rolü seçin.",
        selectIndustryHint: "İş rollerini görmek için bir sektör seçin.",
        loadingRoles: "İş rolleri yükleniyor…",
        experiences: "İş Deneyimi",
        addExperience: "Deneyim Ekle",
        selectJobRole: "İş rolü seçin",
        years: "Yıl",
        months: "Ay",
        days: "Gün"
      },
      step3: {
        licenseNumber: "Ehliyet Numarası",
        licenseNumberPlaceholder: "Ehliyet numarasını girin",
        issueDate: "Veriliş Tarihi",
        expiryDate: "Son Kullanma Tarihi",
        frontImage: "Ön Yüz",
        backImage: "Arka Yüz",
        uploadFront: "Ehliyetin önünü yükle",
        uploadBack: "Ehliyetin arkasını yükle"
      },
      step6: {
        street: "Sokak Adresi",
        streetPlaceholder: "Sokak adresini girin",
        city: "Şehir",
        cityPlaceholder: "Şehri girin",
        state: "İl/Eyalet",
        statePlaceholder: "İl veya eyaleti girin",
        zipCode: "Posta Kodu",
        zipCodePlaceholder: "Posta kodunu girin",
        country: "Ülke",
        countryPlaceholder: "Ülkeyi girin"
      },
      step7: {
        selectDays: "Müsait Günleri Seçin",
        days: {
          monday: "Pzt",
          tuesday: "Sal",
          wednesday: "Çar",
          thursday: "Per",
          friday: "Cum",
          saturday: "Cmt",
          sunday: "Paz"
        },
        timeWindows: "Zaman Pencereleri",
        addTimeWindow: "Zaman Penceresi Ekle",
        selectDay: "Gün seçin"
      },
      step8: {
        customShifts: "Özel Vardiyalar",
        addShift: "Vardiya Ekle",
        date: "Tarih",
        startTime: "Başlangıç Saati",
        endTime: "Bitiş Saati",
        notes: "Notlar (isteğe bağlı)"
      }
    },
    admin: {
      step1: {
        email: "E-posta",
        phone: "Telefon",
        password: "Şifre",
        firstName: "Ad",
        firstNamePlaceholder: "Adı girin",
        lastName: "Soyad",
        lastNamePlaceholder: "Soyadı girin",
        birthday: "Doğum Tarihi",
        ssn: "SSN",
        ssnPlaceholder: "Sosyal Güvenlik Numarasını girin",
        itin: "ITIN",
        itinPlaceholder: "Varsa ITIN girin",
        emailPlaceholder: "E-posta adresini girin",
        phonePlaceholder: "Telefon numarasını girin",
        passwordPlaceholder: "Enter password"
      }
    },
    common: {
      next: "İleri",
      back: "Geri",
      skip: "Atla",
      finish: "Bitir",
      finishAndLogin: "Bitir & Giriş'e Git",
      stepSaved: "{step} başarıyla kaydedildi",
      stepSkipped: "{step} atlandı",
      registerFailed: "Kayıt başarısız. Lütfen tekrar deneyin.",
      registerSuccess: "Kayıt başarılı! Yönlendiriliyorsunuz…",
      correctFields: "Lütfen düzeltin: {fields}"
    },
    selection: {
      title: "Bir işletme veya çalışan olarak kaydolun",
      business: {
        title: "İşletme",
        description: "Bir işletme olarak katılmak ve çalışan işe almak istiyorum"
      },
      employer: {
        title: "İşveren (şirket değil)",
        description: "Bir işveren olarak katılmak istiyorum"
      },
      worker: {
        title: "Çalışan",
        description: "Bir çalışan olarak katılmak ve vardiya almak istiyorum"
      },
      admin: {
        title: "System Admin",
        description: "I want to register as a system administrator"
      },
      loginInstead: "Bunun yerine giriş yap"
    },
    steps: {
      business: {
        1: {
          title: "Kişisel Bilgiler"
        },
        2: {
          title: "Organizasyon Türü"
        },
        3: {
          title: "Şirket Bilgileri"
        },
        4: {
          title: "Sektör & İş Rolleri"
        }
      },
      employer: {
        1: {
          title: "Kişisel Bilgiler"
        },
        2: {
          title: "Sektör & İş Rolleri"
        }
      },
      worker: {
        1: {
          title: "Kişisel Bilgiler"
        },
        2: {
          title: "Sektör & İş Rolleri"
        },
        3: {
          title: "Ehliyet"
        },
        4: {
          title: "Sertifikalar & Belgeler"
        },
        5: {
          title: "Adres"
        },
        6: {
          title: "Genel Müsaitlik"
        },
        7: {
          title: "Özel Vardiyalar"
        },
        8: {
          title: "Custom Shifts"
        }
      },
      admin: {
        1: {
          title: "Personal Information"
        }
      }
    }
  }
};

