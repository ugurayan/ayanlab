import type { Language } from '../../../state/i18n';
import { useLanguage } from '../../../state/i18n';
import type { AppLanguage } from '../../../i18n/localeCatalog';

export type JobWizardCopy = {
  shell: {
    kicker: string;
    title: string;
    subtitle: string;
    stepLabel: string;
    exit: string;
    helpTitle: string;
    helpBody: string;
    watchTutorial: string;
    supportTitle: string;
    contactSupport: string;
    chatNow: string;
    or: string;
  };
  nav: Record<`step${1 | 2 | 3 | 4 | 5 | 6 | 7 | 8}`, string>;
  common: {
    back: string;
    next: string;
    edit: string;
    notSet: string;
    none: string;
    loading: string;
    fixErrorsTitle: string;
    selectIndustry: string;
    selectIndustryFirst: string;
    selectRole: string;
    selectContract: string;
    certificationNeeded: string;
    add: string;
    required: string;
    custom: string;
  };
  step1: {
    title: string;
    subtitle: string;
    jobTitle: string;
    jobIndustry: string;
    jobRole: string;
    jobDescription: string;
    contractType: string;
    titlePlaceholder: string;
    descriptionPlaceholder: string;
  };
  step2: {
    title: string;
    subtitle: string;
    selectWorkLocation: string;
    selectLocation: string;
    selectedLocation: string;
    locationNotes: string;
    locationNotesPlaceholder: string;
    entrance: string;
    useBackDoor: string;
    useFrontDoor: string;
    meals: string;
    freeBreakfast: string;
    freeLunch: string;
    freeDinner: string;
    onsiteContacts: string;
    selectContacts: string;
    selectedContacts: string;
    contactsSelected: string;
    onsiteContact: string;
  };
  step3: {
    title: string;
    subtitle: string;
    recurringSchedule: string;
    scheduleName: string;
    scheduleNamePlaceholder: string;
    startDate: string;
    endDate: string;
    shiftDays: string;
    dates: string;
    startTime: string;
    endTime: string;
    unpaidBreak: string;
    preferSamePros: string;
    whenUnavailable: string;
    whenUnavailableDifferent: string;
    whenUnavailableUnfilled: string;
    employeesNeeded: string;
    employeesPlaceholder: string;
    wageAmount: string;
    wagePlaceholder: string;
    tipPercent: string;
    tipPercentPlaceholder: string;
    tipFixed: string;
    tipFixedPlaceholder: string;
    days: Record<string, string>;
    expectedBreaks: string;
    expectedBreaksNone: string;
    breakNoBreak: string;
    dateAndTimes: string;
    addDates: string;
    wageHourly: string;
    wageDaily: string;
  };
  step4: {
    title: string;
    subtitle: string;
    requiredSkills: string;
    requiredSkillsHint: string;
    selectRoleFirst: string;
    skillsLoadWarning: string;
    chooseSkills: string;
    skillsSelected: string;
    searchSkills: string;
    noSkillsMatch: string;
    addOwnSkill: string;
    skillNamePlaceholder: string;
    languages: string;
    languagesHint: string;
    selectLanguage: string;
    jobDuties: string;
    jobDutiesPlaceholder: string;
    additionalInstructions: string;
    additionalInstructionsPlaceholder: string;
    expertiseOptions: Array<{ value: string; label: string }>;
    experienceOptions: Array<{ value: string; label: string }>;
    skillColumn: string;
    expertiseColumn: string;
    experienceColumn: string;
    months: string;
    years: string;
    certificationRequired: string;
    loadingSkills: string;
  };
  step5: {
    title: string;
    subtitle: string;
    certificates: string;
    certificatesHint: string;
    noCertificates: string;
    documents: string;
    documentsHint: string;
    noDocuments: string;
    drivingLicence: string;
    drivingLicenceHint: string;
    noDrivingLicence: string;
    education: string;
    departments: string;
    references: string;
    howManyReferences: string;
    chooseCertificates: string;
    chooseDocuments: string;
    chooseLicence: string;
    chooseEducation: string;
    chooseDepartments: string;
    selectedCount: string;
    selectRoleHint: string;
    certificateNamePlaceholder: string;
    documentNamePlaceholder: string;
    departmentNamePlaceholder: string;
    selectRoleDocsHint: string;
    customRequired: string;
    certificatesLoadFail: string;
    noCertificatesForRole: string;
    documentsLoadFail: string;
    noDocumentsForRole: string;
  };
  step8: {
    title: string;
    subtitle: string;
    sections: {
      jobDefinition: string;
      location: string;
      schedule: string;
      requirements: string;
      certificates: string;
      dress: string;
      staff: string;
    };
    labels: {
      title: string;
      description: string;
      location: string;
      address: string;
      contact: string;
      type: string;
      recurring: string;
      range: string;
      days: string;
      dates: string;
      time: string;
      break: string;
      employees: string;
      wage: string;
      skills: string;
      languages: string;
      selected: string;
      certRequired: string;
    };
    submit: string;
    submitting: string;
  };
  alerts: {
    submitSuccess: string;
    submitFail: string;
  };
  validation: {
    step1: Record<string, string>;
    step2: Record<string, string>;
    step3: Record<string, string>;
    step4: Record<string, string>;
    step6: Record<string, string>;
    step7: Record<string, string>;
  };
};

const EN: JobWizardCopy = {
  shell: {
    kicker: "Create job",
    title: "Create Job",
    subtitle: "Step-by-step wizard",
    stepLabel: "Step",
    exit: "Exit",
    helpTitle: "How to book?",
    helpBody: "Learn how to create a booking with easy to follow steps.",
    watchTutorial: "Watch tutorial",
    supportTitle: "Questions about booking?",
    contactSupport: "Contact support",
    chatNow: "Chat now",
    or: "or"
  },
  nav: {
    step1: "Job definition",
    step2: "Location and contact",
    step3: "Schedule",
    step4: "Requirements, skills & language",
    step5: "Certificates & documents",
    step6: "Dress requirements",
    step7: "Staff selection",
    step8: "Review and confirm"
  },
  common: {
    back: "Back",
    next: "Next",
    edit: "Edit",
    notSet: "Not set",
    none: "None",
    loading: "Loading...",
    fixErrorsTitle: "Please fix the following before continuing:",
    selectIndustry: "Select an industry",
    selectIndustryFirst: "Select an industry first",
    selectRole: "Select a role",
    selectContract: "Select contract type",
    certificationNeeded: "Certification needed",
    add: "Add",
    required: "Required",
    custom: "Custom"
  },
  step1: {
    title: "Job definition",
    subtitle: "Define the basic information about your job posting.",
    jobTitle: "Job title",
    jobIndustry: "Job industry",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements..."
  },
  step2: {
    title: "Location & contact",
    subtitle: "Set the work location and onsite contact information.",
    selectWorkLocation: "Select work location",
    selectLocation: "Select a location",
    selectedLocation: "Selected location",
    locationNotes: "Location notes / directions",
    locationNotesPlaceholder: "Add clear directions or important notes about the location...",
    entrance: "Entrance",
    useBackDoor: "Use back door entrance",
    useFrontDoor: "Use front door entrance",
    meals: "Meals",
    freeBreakfast: "Free breakfast",
    freeLunch: "Free lunch",
    freeDinner: "Free dinner",
    onsiteContacts: "Onsite contacts",
    selectContacts: "Select contacts...",
    selectedContacts: "selected",
    contactsSelected: "{count} contact(s) selected",
    onsiteContact: "Onsite contact"
  },
  step3: {
    title: "Schedule",
    subtitle: "Define when and how long the work will take place.",
    recurringSchedule: "Recurring schedule",
    scheduleName: "Schedule name (optional)",
    scheduleNamePlaceholder: "e.g. Weekly morning shift",
    startDate: "Start date",
    endDate: "End date",
    shiftDays: "Shift days",
    dates: "Dates",
    startTime: "Start time",
    endTime: "End time",
    unpaidBreak: "Total unpaid break",
    preferSamePros: "Prefer same professionals when possible",
    whenUnavailable: "When preferred pros are unavailable",
    whenUnavailableDifferent: "Assign different professionals",
    whenUnavailableUnfilled: "Leave shift unfilled",
    employeesNeeded: "Employees needed",
    employeesPlaceholder: "Number of workers",
    wageAmount: "Wage amount",
    wagePlaceholder: "Amount",
    tipPercent: "Tip (optional) % of base",
    tipPercentPlaceholder: "e.g. 10, 15, 20",
    tipFixed: "Tip (optional) fixed amount",
    tipFixedPlaceholder: "0",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    expectedBreaks: "Expected breaks:",
    expectedBreaksNone: "None",
    breakNoBreak: "No break",
    dateAndTimes: "Date & times",
    addDates: "Add dates",
    wageHourly: "Hourly",
    wageDaily: "Daily"
  },
  step4: {
    title: "Requirements, skills & language",
    subtitle: "Specify what skills, experience, and languages are required for this job.",
    requiredSkills: "Required skills",
    requiredSkillsHint: "Suggested for the job role you chose in step 1. You can add your own skills.",
    selectRoleFirst: "Select a job role in Step 1 to see available skills for this role.",
    skillsLoadWarning: "Skills could not be loaded from the server. Try again or add skills manually below.",
    chooseSkills: "Choose skills (multi-select)",
    skillsSelected: "{count} skill(s) selected",
    searchSkills: "Search skills...",
    noSkillsMatch: "No skills match your search.",
    addOwnSkill: "Add your own skill",
    skillNamePlaceholder: "Type skill name...",
    languages: "Languages",
    languagesHint: "Languages workers must speak on this job.",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    jobDutiesPlaceholder: "List specific tasks and responsibilities...",
    additionalInstructions: "Additional instructions",
    additionalInstructionsPlaceholder: "Any additional instructions for workers...",
    expertiseOptions: [{
      value: "same-job-title",
      label: "Worked before with same job title"
    }, {
      value: "similar-role",
      label: "Worked in similar role"
    }, {
      value: "formally-trained",
      label: "Formally trained"
    }, {
      value: "some-experience",
      label: "Some experience"
    }, {
      value: "no-experience",
      label: "No experience / Willing to learn"
    }],
    experienceOptions: [{
      value: "none",
      label: "No experience"
    }, {
      value: "3m",
      label: "3 months"
    }, {
      value: "6m",
      label: "6 months"
    }, {
      value: "1yr",
      label: "1 year"
    }, {
      value: "2yr",
      label: "2 years"
    }, {
      value: "3yr",
      label: "3 years"
    }, {
      value: "4yr",
      label: "4 years"
    }, {
      value: "5yr",
      label: "5 years"
    }, {
      value: "custom",
      label: "Custom"
    }],
    skillColumn: "Skill",
    expertiseColumn: "Expertise level",
    experienceColumn: "Experience",
    months: "months",
    years: "years",
    certificationRequired: "(Certification required)",
    loadingSkills: "Loading skills..."
  },
  step5: {
    title: "Certificates & documents",
    subtitle: "Select required certificates and documents for this job.",
    certificates: "Certificates",
    certificatesHint: "Proof or training workers may need before starting.",
    noCertificates: "No certificates",
    documents: "Required documents",
    documentsHint: "Identity, work permit, and other paperwork.",
    noDocuments: "No documents",
    drivingLicence: "Driving licence",
    drivingLicenceHint: "Only if the job requires a vehicle.",
    noDrivingLicence: "No driving licence needed",
    education: "Education",
    departments: "Departments",
    references: "References needed",
    howManyReferences: "How many references",
    chooseCertificates: "Choose certificates (multi-select)",
    chooseDocuments: "Choose documents (multi-select)",
    chooseLicence: "Choose driving licence types (multi-select)",
    chooseEducation: "Choose education levels",
    chooseDepartments: "Choose departments",
    selectedCount: "{count} selected",
    selectRoleHint: "Select a job role in Step 1 to load certificates.",
    certificateNamePlaceholder: "Certificate name",
    documentNamePlaceholder: "Document name",
    departmentNamePlaceholder: "Department name",
    selectRoleDocsHint: "Select a job role in Step 1 to see documents.",
    customRequired: "Required",
    certificatesLoadFail: "Failed to load certificates. Check that you are signed in and the API is available.",
    noCertificatesForRole: "No certificates returned for this job role. You can add a custom certificate below.",
    documentsLoadFail: "Failed to load documents. Check that you are signed in and the API is available.",
    noDocumentsForRole: "No documents returned for this job role."
  },
  step8: {
    title: "Review & confirm",
    subtitle: "Review all details before confirming your job posting.",
    sections: {
      jobDefinition: "Job definition",
      location: "Location",
      schedule: "Schedule & positions",
      requirements: "Requirements",
      certificates: "Certificates & documents",
      dress: "Dress requirements",
      staff: "Staff selection"
    },
    labels: {
      title: "Title",
      description: "Description",
      location: "Location",
      address: "Address",
      contact: "Contact",
      type: "Type",
      recurring: "Recurring",
      range: "Range",
      days: "Days",
      dates: "Dates",
      time: "Time",
      break: "Break",
      employees: "Employees needed",
      wage: "Wage",
      skills: "Skills",
      languages: "Languages",
      selected: "{count} selected",
      certRequired: "cert. required"
    },
    submit: "Confirm job",
    submitting: "Creating..."
  },
  alerts: {
    submitSuccess: "Job created successfully!",
    submitFail: "Failed to create job. Please try again."
  },
  validation: {
    step1: {
      title: "Job title is required",
      selectedIndustryId: "Please select an industry",
      selectedRoleId: "Please select a job role",
      description: "Job description is required",
      selectedContractTypeId: "Please select a contract type"
    },
    step2: {
      selectedAddressId: "Please select or add a location",
      workLocationName: "Work location name is required",
      workLocationStreet: "Street address is required",
      selectedContactIds: "Please select at least one onsite contact"
    },
    step3: {
      recurringStartDate: "Start date is required",
      recurringEndDate: "End date is required",
      recurringEndBeforeStart: "End date must be on or after start date",
      shiftDays: "Select at least one shift day",
      selectedDates: "Please select at least one date",
      scheduleStartTime: "Start time is required",
      scheduleEndTime: "End time is required",
      scheduleEndBeforeStart: "End time must be after start time",
      totalUnpaidBreak: "Please select a break duration",
      employeesNeeded: "Number of employees is required (min 1)",
      wageAmount: "Wage amount is required"
    },
    step4: {
      selectedLanguages: "Please add at least one language"
    },
    step6: {
      selectedDressType: "Please select a dress code"
    },
    step7: {
      staffSelectionType: "Please select a staff selection method"
    }
  }
};
const ZH: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "职位定义",
    step2: "地点及联系方式",
    step4: "要求、技能和语言",
    step5: "证书及文件",
    step6: "着装要求",
    step7: "人员选拔",
    step8: "审核并确认"
  },
  common: {
    back: "返回",
    next: "下一个",
    edit: "编辑",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "添加",
    custom: "Custom",
    none: "无",
    loading: "加载中...",
    fixErrorsTitle: "请先修复以下问题，然后再继续：",
    selectIndustry: "选择行业",
    selectIndustryFirst: "先选择行业",
    selectRole: "选择角色",
    certificationNeeded: "需要认证",
    required: "必填"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "职位定义",
    subtitle: "定义有关您的职位发布的基本信息。",
    jobIndustry: "就业行业"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "太阳",
      mon: "周一",
      tue: "星期二",
      wed: "周三",
      thu: "星期四",
      fri: "周五",
      sat: "星期六"
    },
    subtitle: "定义工作进行的时间和时长。",
    recurringSchedule: "循环时间表",
    scheduleName: "日程名称（可选）",
    scheduleNamePlaceholder: "例如每周早班",
    shiftDays: "轮班日",
    dates: "日期",
    startTime: "开始时间",
    endTime: "结束时间",
    unpaidBreak: "总计无薪休息",
    preferSamePros: "尽可能选择相同的专业人员",
    whenUnavailable: "当首选专业人士不可用时",
    whenUnavailableDifferent: "分配不同的专业人员",
    whenUnavailableUnfilled: "班次空缺",
    employeesNeeded: "需要员工",
    employeesPlaceholder: "工人人数",
    wageAmount: "工资金额",
    tipPercent: "小费（可选）占碱基的%",
    tipPercentPlaceholder: "例如10、15、20",
    tipFixed: "小费（可选）固定金额",
    tipFixedPlaceholder: "0",
    expectedBreaks: "预计休息时间：",
    expectedBreaksNone: "无",
    breakNoBreak: "没有休息",
    dateAndTimes: "日期和时间",
    addDates: "添加日期",
    wageHourly: "每小时",
    wageDaily: "每日"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3m"
      },
      2: {
        label: "6 months",
        value: "6m"
      },
      3: {
        label: "1 year",
        value: "1年"
      },
      4: {
        label: "2 years",
        value: "2年"
      },
      5: {
        label: "3 years",
        value: "3年"
      },
      7: {
        label: "5 years",
        value: "5年"
      },
      8: {
        label: "Custom",
        value: "定制"
      },
      0: {
        value: "无",
        label: "没有经验"
      },
      6: {
        value: "4 年",
        label: "4年"
      }
    },
    expertiseColumn: "Expertise level",
    title: "要求、技能和语言",
    subtitle: "具体说明该工作需要哪些技能、经验和语言。",
    requiredSkillsHint: "针对您在步骤1中选择的工作角色提供建议。您可以添加自己的技能。",
    selectRoleFirst: "在步骤 1 中选择工作角色以查看该角色的可用技能。",
    skillsLoadWarning: "无法从服务器加载技能。再试一次或在下面手动添加技能。",
    chooseSkills: "选择技能（多选）\n已选择 ⟦7⟧{count} 项技能",
    skillsSelected: "已选择 {count} 项技能",
    searchSkills: "搜索技巧...",
    noSkillsMatch: "没有符合您搜索的技能。",
    addOwnSkill: "添加你自己的技能",
    skillNamePlaceholder: "输入技能名称...",
    languages: "语言",
    languagesHint: "语言工作者必须在这项工作中使用语言。",
    jobDutiesPlaceholder: "列出具体任务和职责...",
    additionalInstructionsPlaceholder: "对工人的任何其他说明...",
    expertiseOptions: {
      0: {
        value: "相同职位",
        label: "以前工作过相同的职位"
      },
      1: {
        value: "相似角色",
        label: "曾担任过类似角色"
      },
      2: {
        value: "接受过正规培训",
        label: "正规培训"
      },
      3: {
        value: "一些经验",
        label: "一些经验"
      },
      4: {
        value: "无经验",
        label: "没有经验/愿意学习"
      }
    },
    skillColumn: "技能",
    experienceColumn: "经验",
    months: "个月",
    years: "年",
    certificationRequired: "（需要认证）",
    loadingSkills: "加载技能..."
  },
  step5: {
    certificates: "证书",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "证书及文件",
    subtitle: "选择该工作所需的证书和文件。",
    certificatesHint: "工人在开始之前可能需要证明或培训。",
    noCertificates: "无证书",
    documentsHint: "身份证明、工作许可证和其他文件。",
    noDocuments: "无文件",
    drivingLicenceHint: "仅当工作需要车辆时。",
    noDrivingLicence: "无需驾驶执照",
    education: "教育",
    departments: "部门",
    references: "需要参考资料",
    howManyReferences: "参考文献有多少",
    chooseCertificates: "选择证书（多选）",
    chooseDocuments: "选择文档（多选）",
    chooseLicence: "选择驾驶执照类型（多选）",
    chooseEducation: "选择教育程度",
    chooseDepartments: "选择科室\n已选择 ⟦10⟧{count} 个",
    selectedCount: "已选择 {count} 个",
    selectRoleHint: "在步骤1中选择岗位角色，加载证书。",
    certificateNamePlaceholder: "证书名称",
    documentNamePlaceholder: "文件名称",
    departmentNamePlaceholder: "部门名称",
    selectRoleDocsHint: "在步骤1中选择工作角色以查看文档。",
    customRequired: "必填",
    certificatesLoadFail: "加载证书失败。检查您是否已登录且 API 可用。",
    noCertificatesForRole: "没有返回此工作角色的证书。您可以在下面添加自定义证书。",
    documentsLoadFail: "加载文档失败。检查您是否已登录且 API 可用。",
    noDocumentsForRole: "没有返回此工作角色的文件。"
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "职位定义",
      schedule: "日程及职位",
      requirements: "要求",
      certificates: "证书及文件",
      dress: "着装要求",
      staff: "人员选拔"
    },
    labels: {
      title: "标题",
      description: "描述",
      location: "Location",
      address: "地址",
      type: "Type",
      recurring: "重复",
      days: "天数",
      wage: "Wage",
      skills: "技能",
      contact: "联系方式",
      range: "范围",
      dates: "日期",
      time: "时间",
      break: "休息",
      employees: "需要员工",
      languages: "语言",
      selected: "{count} 个已选择",
      certRequired: "证书。必填"
    },
    title: "审核确认",
    subtitle: "在确认职位发布之前查看所有详细信息。",
    submit: "确认工作",
    submitting: "创建中..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "职位名称为必填项",
      selectedIndustryId: "请选择行业",
      selectedRoleId: "请选择职位",
      description: "职位描述为必填项",
      selectedContractTypeId: "请选择合同类型"
    },
    step2: {
      selectedAddressId: "请选择或添加地点",
      workLocationName: "工作地点名称为必填项",
      workLocationStreet: "街道地址为必填项",
      selectedContactIds: "请选择至少一位现场联系人"
    },
    step3: {
      recurringStartDate: "开始日期为必填项",
      recurringEndDate: "结束日期为必填项",
      recurringEndBeforeStart: "结束日期必须等于或晚于开始日期",
      shiftDays: "选择至少一个轮班日",
      selectedDates: "请选择至少一个日期",
      scheduleStartTime: "需要开始时间",
      scheduleEndTime: "结束时间为必填项",
      scheduleEndBeforeStart: "结束时间必须晚于开始时间",
      totalUnpaidBreak: "请选择休息时长",
      employeesNeeded: "员工人数为必填项（最少 1）",
      wageAmount: "工资金额为必填项"
    },
    step4: {
      selectedLanguages: "请添加至少一种语言"
    },
    step6: {
      selectedDressType: "请选择着装要求"
    }
  },
  shell: {
    kicker: "创造就业机会",
    title: "创造就业机会",
    subtitle: "分步向导",
    stepLabel: "步骤",
    exit: "退出",
    helpTitle: "如何预订？",
    helpBody: "了解如何通过易于遵循的步骤创建预订。",
    watchTutorial: "观看教程",
    supportTitle: "有关预订的问题吗？",
    contactSupport: "联系支持",
    chatNow: "立即聊天",
    or: "或"
  },
  step2: {
    title: "地点及联系方式",
    subtitle: "设定工作地点及现场联系方式。",
    selectWorkLocation: "选择工作地点",
    selectLocation: "选择地点",
    selectedLocation: "所选地点",
    locationNotes: "地点说明/路线",
    locationNotesPlaceholder: "添加有关位置的清晰指示或重要注释...",
    entrance: "入口",
    useBackDoor: "使用后门入口",
    useFrontDoor: "使用前门入口",
    meals: "餐食",
    freeBreakfast: "免费早餐",
    freeLunch: "免费午餐",
    freeDinner: "免费晚餐",
    onsiteContacts: "现场联系",
    selectContacts: "选择联系人...",
    selectedContacts: "已选\n已选择⟦22⟧{count} 个联系人",
    contactsSelected: "已选择 {count} 个联系人",
    onsiteContact: "现场联系"
  },
  alerts: {
    submitSuccess: "作业创建成功！",
    submitFail: "创建作业失败。请再试一次。"
  }
};
const HI: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "नौकरी की परिभाषा",
    step2: "स्थान और संपर्क",
    step4: "आवश्यकताएँ, कौशल और भाषा",
    step5: "प्रमाणपत्र और दस्तावेज़",
    step6: "पोशाक आवश्यकताएँ",
    step7: "कर्मचारी चयन",
    step8: "समीक्षा करें और पुष्टि करें"
  },
  common: {
    back: "वापस",
    next: "अगला",
    edit: "संपादन करना",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "जोड़ें",
    custom: "Custom",
    none: "कोई नहीं",
    loading: "लोड हो रहा है...",
    fixErrorsTitle: "कृपया जारी रखने से पहले निम्नलिखित को ठीक करें:",
    selectIndustry: "एक उद्योग का चयन करें",
    selectIndustryFirst: "पहले एक उद्योग चुनें",
    selectRole: "एक भूमिका चुनें",
    certificationNeeded: "प्रमाणन आवश्यक है",
    required: "आवश्यक"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "नौकरी की परिभाषा",
    subtitle: "अपनी नौकरी पोस्टिंग के बारे में बुनियादी जानकारी परिभाषित करें।",
    jobIndustry: "नौकरी उद्योग"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "रवि",
      mon: "सोम",
      tue: "मंगल",
      wed: "बुध",
      thu: "गुरु",
      fri: "शुक्र",
      sat: "शनि"
    },
    subtitle: "परिभाषित करें कि कार्य कब और कितने समय तक होगा।",
    recurringSchedule: "आवर्ती कार्यक्रम",
    scheduleName: "अनुसूची का नाम (वैकल्पिक)",
    scheduleNamePlaceholder: "उदा. साप्ताहिक सुबह की पाली",
    shiftDays: "शिफ्ट दिन",
    dates: "तिथियां",
    startTime: "प्रारंभ समय",
    endTime: "अंत समय",
    unpaidBreak: "कुल अवैतनिक अवकाश",
    preferSamePros: "जब संभव हो तो उन्हीं पेशेवरों को प्राथमिकता दें",
    whenUnavailable: "जब पसंदीदा पेशेवर अनुपलब्ध हों",
    whenUnavailableDifferent: "विभिन्न पेशेवरों को नियुक्त करें",
    whenUnavailableUnfilled: "शिफ्ट खाली छोड़ें",
    employeesNeeded: "कर्मचारियों की आवश्यकता है",
    employeesPlaceholder: "श्रमिकों की संख्या",
    wageAmount: "मजदूरी राशि",
    tipPercent: "टिप (वैकल्पिक) आधार का %",
    tipPercentPlaceholder: "उदा. 10, 15, 20",
    tipFixed: "टिप (वैकल्पिक) निश्चित राशि",
    tipFixedPlaceholder: "0",
    expectedBreaks: "अपेक्षित विराम:",
    expectedBreaksNone: "कोई नहीं",
    breakNoBreak: "कोई ब्रेक नहीं",
    dateAndTimes: "दिनांक और समय",
    addDates: "तिथियां जोड़ें",
    wageHourly: "प्रति घंटा",
    wageDaily: "दैनिक"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3मी"
      },
      2: {
        label: "6 months",
        value: "6मी"
      },
      3: {
        label: "1 year",
        value: "1वर्ष"
      },
      4: {
        label: "2 years",
        value: "2वर्ष"
      },
      5: {
        label: "3 years",
        value: "3वर्ष"
      },
      7: {
        label: "5 years",
        value: "5वर्ष"
      },
      8: {
        label: "Custom",
        value: "कस्टम"
      },
      0: {
        value: "कोई नहीं",
        label: "कोई अनुभव नहीं"
      },
      6: {
        value: "4वर्ष",
        label: "4 वर्ष"
      }
    },
    expertiseColumn: "Expertise level",
    title: "आवश्यकताएँ, कौशल और भाषा",
    subtitle: "निर्दिष्ट करें कि इस नौकरी के लिए कौन से कौशल, अनुभव और भाषाएं आवश्यक हैं।",
    requiredSkillsHint: "चरण 1 में आपके द्वारा चुनी गई नौकरी की भूमिका के लिए सुझाव दिया गया है। आप अपना कौशल जोड़ सकते हैं।",
    selectRoleFirst: "इस भूमिका के लिए उपलब्ध कौशल देखने के लिए चरण 1 में एक नौकरी भूमिका का चयन करें।",
    skillsLoadWarning: "सर्वर से कौशल लोड नहीं किया जा सका. पुनः प्रयास करें या नीचे मैन्युअल रूप से कौशल जोड़ें।",
    chooseSkills: "कौशल चुनें (बहु-चयन)",
    skillsSelected: "{गिनती} कौशल(कौशल) चयनित",
    searchSkills: "खोज कौशल...",
    noSkillsMatch: "कोई भी कौशल आपकी खोज से मेल नहीं खाता।",
    addOwnSkill: "अपना कौशल जोड़ें",
    skillNamePlaceholder: "कौशल का नाम टाइप करें...",
    languages: "भाषाएँ",
    languagesHint: "भाषा कार्यकर्ताओं को इस कार्य पर अवश्य बोलना चाहिए।",
    jobDutiesPlaceholder: "विशिष्ट कार्यों और जिम्मेदारियों की सूची बनाएं...",
    additionalInstructionsPlaceholder: "श्रमिकों के लिए कोई अतिरिक्त निर्देश...",
    expertiseOptions: {
      0: {
        value: "समान-कार्य-शीर्षक",
        label: "पहले भी इसी पदनाम पर काम किया"
      },
      1: {
        value: "समान-भूमिका",
        label: "समान भूमिका में काम किया"
      },
      2: {
        value: "औपचारिक रूप से प्रशिक्षित",
        label: "औपचारिक रूप से प्रशिक्षित"
      },
      3: {
        value: "कुछ-अनुभव",
        label: "कुछ अनुभव"
      },
      4: {
        value: "कोई अनुभव नहीं",
        label: "कोई अनुभव नहीं / सीखने की इच्छा नहीं"
      }
    },
    skillColumn: "कौशल",
    experienceColumn: "अनुभव",
    months: "माह",
    years: "वर्ष",
    certificationRequired: "(प्रमाणन आवश्यक)",
    loadingSkills: "कौशल लोड हो रहा है..."
  },
  step5: {
    certificates: "प्रमाणपत्र",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "प्रमाणपत्र और दस्तावेज़",
    subtitle: "इस नौकरी के लिए आवश्यक प्रमाणपत्र और दस्तावेजों का चयन करें।",
    certificatesHint: "कार्यकर्ताओं को शुरू करने से पहले प्रमाण या प्रशिक्षण की आवश्यकता हो सकती है।",
    noCertificates: "कोई प्रमाणपत्र नहीं",
    documentsHint: "पहचान, वर्क परमिट और अन्य कागजी कार्रवाई।",
    noDocuments: "कोई दस्तावेज़ नहीं",
    drivingLicenceHint: "केवल यदि कार्य के लिए वाहन की आवश्यकता हो।",
    noDrivingLicence: "ड्राइविंग लाइसेंस की जरूरत नहीं",
    education: "शिक्षा",
    departments: "विभाग",
    references: "सन्दर्भ आवश्यक",
    howManyReferences: "कितने सन्दर्भ",
    chooseCertificates: "प्रमाणपत्र चुनें (बहु-चयन)",
    chooseDocuments: "दस्तावेज़ चुनें (बहु-चयन)",
    chooseLicence: "ड्राइविंग लाइसेंस प्रकार चुनें (बहु-चयन)",
    chooseEducation: "शिक्षा स्तर चुनें",
    chooseDepartments: "विभाग चुनें",
    selectedCount: "{गिनती} चयनित",
    selectRoleHint: "प्रमाणपत्र लोड करने के लिए चरण 1 में एक कार्य भूमिका चुनें।",
    certificateNamePlaceholder: "प्रमाणपत्र का नाम",
    documentNamePlaceholder: "दस्तावेज़ का नाम",
    departmentNamePlaceholder: "विभाग का नाम",
    selectRoleDocsHint: "दस्तावेज़ देखने के लिए चरण 1 में नौकरी की भूमिका चुनें।",
    customRequired: "आवश्यक",
    certificatesLoadFail: "प्रमाणपत्र लोड करने में विफल। जांचें कि आप साइन इन हैं और एपीआई उपलब्ध है।",
    noCertificatesForRole: "इस कार्य भूमिका के लिए कोई प्रमाणपत्र वापस नहीं किया गया। आप नीचे एक कस्टम प्रमाणपत्र जोड़ सकते हैं.",
    documentsLoadFail: "दस्तावेज़ लोड करने में विफल। जांचें कि आप साइन इन हैं और एपीआई उपलब्ध है।",
    noDocumentsForRole: "इस कार्य भूमिका के लिए कोई दस्तावेज़ वापस नहीं किया गया।"
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "नौकरी की परिभाषा",
      schedule: "अनुसूची एवं पद",
      requirements: "आवश्यकताएँ",
      certificates: "प्रमाणपत्र और दस्तावेज़",
      dress: "पोशाक आवश्यकताएँ",
      staff: "कर्मचारी चयन"
    },
    labels: {
      title: "शीर्षक",
      description: "विवरण",
      location: "Location",
      address: "पता",
      type: "Type",
      recurring: "आवर्ती",
      days: "दिन",
      wage: "Wage",
      skills: "कौशल",
      contact: "संपर्क करें",
      range: "रेंज",
      dates: "तिथियाँ",
      time: "समय",
      break: "ब्रेक",
      employees: "कर्मचारियों की आवश्यकता है",
      languages: "भाषाएँ",
      selected: "{गिनती} चयनित",
      certRequired: "cert. आवश्यक"
    },
    title: "समीक्षा करें और पुष्टि करें",
    subtitle: "अपनी नौकरी की पोस्टिंग की पुष्टि करने से पहले सभी विवरणों की समीक्षा करें।",
    submit: "नौकरी की पुष्टि करें",
    submitting: "बनाना..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "कार्य शीर्षक आवश्यक है",
      selectedIndustryId: "कृपया एक उद्योग चुनें",
      selectedRoleId: "कृपया एक कार्य भूमिका चुनें",
      description: "कार्य विवरण आवश्यक है",
      selectedContractTypeId: "कृपया एक अनुबंध प्रकार चुनें"
    },
    step2: {
      selectedAddressId: "कृपया कोई स्थान चुनें या जोड़ें",
      workLocationName: "कार्य स्थान का नाम आवश्यक है",
      workLocationStreet: "सड़क का पता आवश्यक है",
      selectedContactIds: "कृपया कम से कम एक ऑनसाइट संपर्क चुनें"
    },
    step3: {
      recurringStartDate: "प्रारंभ तिथि आवश्यक है",
      recurringEndDate: "अंतिम तिथि आवश्यक है",
      recurringEndBeforeStart: "अंतिम तिथि आरंभ तिथि पर या उसके बाद की होनी चाहिए",
      shiftDays: "कम से कम एक शिफ्ट का दिन चुनें",
      selectedDates: "कृपया कम से कम एक तारीख चुनें",
      scheduleStartTime: "प्रारंभ समय आवश्यक है",
      scheduleEndTime: "अंत समय आवश्यक है",
      scheduleEndBeforeStart: "अंत समय प्रारंभ समय के बाद होना चाहिए",
      totalUnpaidBreak: "कृपया एक ब्रेक अवधि चुनें",
      employeesNeeded: "कर्मचारियों की संख्या आवश्यक है (न्यूनतम 1)",
      wageAmount: "मजदूरी राशि आवश्यक है"
    },
    step4: {
      selectedLanguages: "कृपया कम से कम एक भाषा जोड़ें"
    },
    step6: {
      selectedDressType: "कृपया एक ड्रेस कोड चुनें"
    }
  },
  shell: {
    kicker: "नौकरी बनाएं",
    title: "नौकरी बनाएँ",
    subtitle: "चरण-दर-चरण विज़ार्ड",
    stepLabel: "चरण",
    exit: "बाहर निकलें",
    helpTitle: "कैसे बुक करें?",
    helpBody: "आसान चरणों का पालन करके बुकिंग बनाना सीखें।",
    watchTutorial: "ट्यूटोरियल देखें",
    supportTitle: "बुकिंग के बारे में प्रश्न?",
    contactSupport: "समर्थन से संपर्क करें",
    chatNow: "अभी चैट करें",
    or: "या"
  },
  step2: {
    title: "स्थान एवं संपर्क",
    subtitle: "कार्य स्थान और ऑनसाइट संपर्क जानकारी सेट करें।",
    selectWorkLocation: "कार्य स्थान का चयन करें",
    selectLocation: "एक स्थान चुनें",
    selectedLocation: "चयनित स्थान",
    locationNotes: "स्थान नोट्स/दिशा-निर्देश",
    locationNotesPlaceholder: "स्थान के बारे में स्पष्ट दिशानिर्देश या महत्वपूर्ण नोट्स जोड़ें...",
    entrance: "प्रवेश",
    useBackDoor: "पिछले दरवाजे के प्रवेश द्वार का उपयोग करें",
    useFrontDoor: "सामने वाले दरवाजे का उपयोग करें",
    meals: "भोजन",
    freeBreakfast: "निःशुल्क नाश्ता",
    freeLunch: "निःशुल्क दोपहर का भोजन",
    freeDinner: "निःशुल्क रात्रिभोज",
    onsiteContacts: "ऑनसाइट संपर्क",
    selectContacts: "संपर्क चुनें...",
    selectedContacts: "चयनित",
    contactsSelected: "{गिनती} संपर्क चयनित",
    onsiteContact: "ऑनसाइट संपर्क"
  },
  alerts: {
    submitSuccess: "कार्य सफलतापूर्वक सृजित हुआ!",
    submitFail: "नौकरी बनाने में विफल। कृपया पुन: प्रयास करें।"
  }
};
const ES: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "Definición de trabajo",
    step2: "Ubicación y contacto",
    step4: "Requisitos, habilidades e idioma",
    step5: "Certificados y documentos",
    step6: "Requisitos de vestimenta",
    step7: "Selección de personal",
    step8: "Revisar y confirmar"
  },
  common: {
    back: "Atrás",
    next: "Próximo",
    edit: "Editar",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "Añadir",
    custom: "Custom",
    none: "Ninguno",
    loading: "Cargando...",
    fixErrorsTitle: "Corrija lo siguiente antes de continuar:",
    selectIndustry: "Seleccione una industria",
    selectIndustryFirst: "Seleccione una industria primero",
    selectRole: "Seleccione un rol",
    certificationNeeded: "Se necesita certificación",
    required: "Requerido"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "Definición de trabajo",
    subtitle: "Define la información básica sobre tu oferta de trabajo.",
    jobIndustry: "Industria laboral"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "sol",
      mon: "lun",
      tue: "mar",
      wed: "mié",
      thu: "jueves",
      fri: "viernes",
      sat: "sábado"
    },
    subtitle: "Definir cuándo y durante cuánto tiempo se realizará el trabajo.",
    recurringSchedule: "Horario recurrente",
    scheduleName: "Nombre del horario (opcional)",
    scheduleNamePlaceholder: "p.ej. turno mañana semanal",
    shiftDays: "Días de turno",
    dates: "Fechas",
    startTime: "Hora de inicio",
    endTime: "Hora de finalización",
    unpaidBreak: "Pausa total no remunerada",
    preferSamePros: "Prefiere los mismos profesionales cuando sea posible",
    whenUnavailable: "Cuando los profesionales preferidos no están disponibles",
    whenUnavailableDifferent: "Asignar diferentes profesionales",
    whenUnavailableUnfilled: "Dejar turno sin cubrir",
    employeesNeeded: "Se necesitan empleados",
    employeesPlaceholder: "Número de trabajadores",
    wageAmount: "Monto del salario",
    tipPercent: "Propina (opcional) % de la base",
    tipPercentPlaceholder: "p.ej. 10, 15, 20",
    tipFixed: "Monto fijo de propina (opcional)",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Descansos esperados:",
    expectedBreaksNone: "Ninguno",
    breakNoBreak: "Sin descanso",
    dateAndTimes: "Fecha y horario",
    addDates: "Agregar fechas",
    wageHourly: "Cada hora",
    wageDaily: "Diario"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3m"
      },
      2: {
        label: "6 months",
        value: "6m"
      },
      3: {
        label: "1 year",
        value: "1año"
      },
      4: {
        label: "2 years",
        value: "2años"
      },
      5: {
        label: "3 years",
        value: "3años"
      },
      7: {
        label: "5 years",
        value: "5 años"
      },
      8: {
        label: "Custom",
        value: "personalizado"
      },
      0: {
        value: "ninguno",
        label: "Sin experiencia"
      },
      6: {
        value: "4años",
        label: "4 años"
      }
    },
    expertiseColumn: "Expertise level",
    title: "Requisitos, habilidades e idioma",
    subtitle: "Especifique qué habilidades, experiencia e idiomas se requieren para este trabajo.",
    requiredSkillsHint: "Sugerido para el puesto de trabajo que eligió en el paso 1. Puede agregar sus propias habilidades.",
    selectRoleFirst: "Seleccione un puesto de trabajo en el Paso 1 para ver las habilidades disponibles para este puesto.",
    skillsLoadWarning: "No se pudieron cargar las habilidades desde el servidor. Inténtalo de nuevo o agrega habilidades manualmente a continuación.",
    chooseSkills: "Elegir habilidades (selección múltiple)",
    skillsSelected: "{count} habilidad(s) seleccionada(s)",
    searchSkills: "Habilidades de búsqueda...",
    noSkillsMatch: "Ninguna habilidad coincide con tu búsqueda.",
    addOwnSkill: "Agrega tu propia habilidad",
    skillNamePlaceholder: "Escribe el nombre de la habilidad...",
    languages: "Idiomas",
    languagesHint: "Idiomas que los trabajadores deben hablar en este trabajo.",
    jobDutiesPlaceholder: "Enumere tareas y responsabilidades específicas...",
    additionalInstructionsPlaceholder: "Algunas instrucciones adicionales para los trabajadores...",
    expertiseOptions: {
      0: {
        value: "mismo puesto de trabajo",
        label: "Trabajó antes con el mismo puesto de trabajo"
      },
      1: {
        value: "rol similar",
        label: "Trabajó en un rol similar"
      },
      2: {
        value: "con formación formal",
        label: "Capacitación formal"
      },
      3: {
        value: "alguna-experiencia",
        label: "Alguna experiencia"
      },
      4: {
        value: "sin experiencia",
        label: "Sin experiencia / Dispuesto a aprender"
      }
    },
    skillColumn: "Habilidad",
    experienceColumn: "Experiencia",
    months: "meses",
    years: "años",
    certificationRequired: "(Se requiere certificación)",
    loadingSkills: "Cargando habilidades..."
  },
  step5: {
    certificates: "Certificados",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "Certificados y documentos",
    subtitle: "Seleccione los certificados y documentos requeridos para este trabajo.",
    certificatesHint: "Los trabajadores pueden necesitar pruebas o capacitación antes de comenzar.",
    noCertificates: "Sin certificados",
    documentsHint: "Identidad, permiso de trabajo y otros trámites.",
    noDocuments: "Sin documentos",
    drivingLicenceHint: "Solo si el trabajo requiere vehículo.",
    noDrivingLicence: "No se necesita licencia de conducir",
    education: "Educación",
    departments: "Departamentos",
    references: "Referencias necesarias",
    howManyReferences: "Cuántas referencias",
    chooseCertificates: "Elegir certificados (selección múltiple)",
    chooseDocuments: "Elegir documentos (selección múltiple)",
    chooseLicence: "Elija tipos de permiso de conducir (selección múltiple)",
    chooseEducation: "Elige niveles de educación",
    chooseDepartments: "Elegir departamentos",
    selectedCount: "{count} seleccionado",
    selectRoleHint: "Seleccione un puesto de trabajo en el Paso 1 para cargar certificados.",
    certificateNamePlaceholder: "Nombre del certificado",
    documentNamePlaceholder: "Nombre del documento",
    departmentNamePlaceholder: "Nombre del departamento",
    selectRoleDocsHint: "Seleccione un puesto de trabajo en el Paso 1 para ver los documentos.",
    customRequired: "Requerido",
    certificatesLoadFail: "Error al cargar los certificados. Compruebe que haya iniciado sesión y que la API esté disponible.",
    noCertificatesForRole: "No se devolvieron certificados para este puesto de trabajo. Puede agregar un certificado personalizado a continuación.",
    documentsLoadFail: "Error al cargar los documentos. Compruebe que haya iniciado sesión y que la API esté disponible.",
    noDocumentsForRole: "No se devolvieron documentos para este puesto de trabajo."
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "Definición de trabajo",
      schedule: "Horario y posiciones",
      requirements: "Requisitos",
      certificates: "Certificados y documentos",
      dress: "Requisitos de vestimenta",
      staff: "Selección de personal"
    },
    labels: {
      title: "Título",
      description: "Descripción",
      location: "Location",
      address: "Dirección",
      type: "Type",
      recurring: "Recurrente",
      days: "dias",
      wage: "Wage",
      skills: "Habilidades",
      contact: "Contacto",
      range: "Rango",
      dates: "Fechas",
      time: "Tiempo",
      break: "Descanso",
      employees: "Se necesitan empleados",
      languages: "Idiomas",
      selected: "{count} seleccionado",
      certRequired: "cert. requerido"
    },
    title: "Revisar y confirmar",
    subtitle: "Revise todos los detalles antes de confirmar su oferta de trabajo.",
    submit: "Confirmar trabajo",
    submitting: "Creando..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "Se requiere el título del trabajo",
      selectedIndustryId: "Por favor seleccione una industria",
      selectedRoleId: "Seleccione un puesto de trabajo",
      description: "Se requiere descripción del trabajo",
      selectedContractTypeId: "Seleccione un tipo de contrato"
    },
    step2: {
      selectedAddressId: "Seleccione o agregue una ubicación",
      workLocationName: "Se requiere el nombre del lugar de trabajo",
      workLocationStreet: "Se requiere la dirección postal",
      selectedContactIds: "Seleccione al menos un contacto en el sitio"
    },
    step3: {
      recurringStartDate: "Se requiere fecha de inicio",
      recurringEndDate: "Se requiere fecha de finalización",
      recurringEndBeforeStart: "La fecha de finalización debe ser igual o posterior a la fecha de inicio",
      shiftDays: "Seleccione al menos un día de turno",
      selectedDates: "Por favor seleccione al menos una fecha",
      scheduleStartTime: "Se requiere hora de inicio",
      scheduleEndTime: "Se requiere hora de finalización",
      scheduleEndBeforeStart: "La hora de finalización debe ser posterior a la hora de inicio",
      totalUnpaidBreak: "Seleccione la duración del descanso",
      employeesNeeded: "Se requiere número de empleados (mínimo 1)",
      wageAmount: "Se requiere el monto del salario"
    },
    step4: {
      selectedLanguages: "Agregue al menos un idioma"
    },
    step6: {
      selectedDressType: "Selecciona un código de vestimenta"
    }
  },
  shell: {
    kicker: "Crear trabajo",
    title: "Crear trabajo",
    subtitle: "Asistente paso a paso",
    stepLabel: "Paso",
    exit: "Salir",
    helpTitle: "¿Cómo reservar?",
    helpBody: "Aprenda cómo crear una reserva con pasos fáciles de seguir.",
    watchTutorial: "Ver tutorial",
    supportTitle: "¿Preguntas sobre la reserva?",
    contactSupport: "Contactar con soporte",
    chatNow: "Chatea ahora",
    or: "o"
  },
  step2: {
    title: "Ubicación y contacto",
    subtitle: "Establezca la ubicación de trabajo y la información de contacto en el sitio.",
    selectWorkLocation: "Seleccione lugar de trabajo",
    selectLocation: "Seleccione una ubicación",
    selectedLocation: "Ubicación seleccionada",
    locationNotes: "Notas de ubicación/direcciones",
    locationNotesPlaceholder: "Agrega direcciones claras o notas importantes sobre la ubicación...",
    entrance: "Entrada",
    useBackDoor: "Usar la entrada por la puerta trasera",
    useFrontDoor: "Usar la entrada de la puerta principal",
    meals: "Comidas",
    freeBreakfast: "Desayuno gratis",
    freeLunch: "Almuerzo gratis",
    freeDinner: "Cena libre",
    onsiteContacts: "Contactos en el sitio",
    selectContacts: "Seleccionar contactos...",
    selectedContacts: "seleccionado",
    contactsSelected: "{count} contacto(s) seleccionados",
    onsiteContact: "Contacto in situ"
  },
  alerts: {
    submitSuccess: "¡Trabajo creado exitosamente!",
    submitFail: "No se pudo crear trabajo. Por favor inténtalo de nuevo."
  }
};
const AR: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "تعريف الوظيفة",
    step2: "الموقع والاتصال",
    step4: "المتطلبات والمهارات واللغة",
    step5: "الشهادات والوثائق",
    step6: "متطلبات اللباس",
    step7: "اختيار الموظفين",
    step8: "المراجعة والتأكيد"
  },
  common: {
    back: "العودة",
    next: "التالي",
    edit: "يحرر",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "أضف",
    custom: "Custom",
    none: "لا شيء",
    loading: "جارٍ التحميل...",
    fixErrorsTitle: "يرجى تصحيح ما يلي قبل المتابعة:",
    selectIndustry: "اختر الصناعة",
    selectIndustryFirst: "اختر الصناعة أولاً",
    selectRole: "اختر الدور",
    certificationNeeded: "الشهادة مطلوبة",
    required: "مطلوب"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "تعريف الوظيفة",
    subtitle: "حدد المعلومات الأساسية حول إعلان وظيفتك.",
    jobIndustry: "صناعة العمل"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "الشمس",
      mon: "الاثنين",
      tue: "الثلاثاء",
      wed: "الأربعاء",
      thu: "الخميس",
      fri: "الجمعة",
      sat: "جلس"
    },
    subtitle: "حدد متى ومتى سيتم العمل.",
    recurringSchedule: "الجدول الزمني المتكرر",
    scheduleName: "اسم الجدول الزمني (اختياري)",
    scheduleNamePlaceholder: "e.g. الوردية الصباحية الأسبوعية",
    shiftDays: "أيام التحول",
    dates: "التواريخ",
    startTime: "وقت البدء",
    endTime: "نهاية الوقت",
    unpaidBreak: "إجمالي الاستراحة غير مدفوعة الأجر",
    preferSamePros: "قم بتفضيل نفس المحترفين عندما يكون ذلك ممكنًا",
    whenUnavailable: "عندما لا يتوفر المحترفون المفضلون",
    whenUnavailableDifferent: "تعيين محترفين مختلفين",
    whenUnavailableUnfilled: "ترك الوردية شاغرة",
    employeesNeeded: "مطلوب موظفين",
    employeesPlaceholder: "عدد العاملين",
    wageAmount: "مبلغ الأجر",
    tipPercent: "إكرامية (اختياري) % من القاعدة",
    tipPercentPlaceholder: "e.g. 10، 15، 20",
    tipFixed: "إكرامية (اختيارية) مبلغ ثابت",
    tipFixedPlaceholder: "0",
    expectedBreaks: "فترات الراحة المتوقعة:",
    expectedBreaksNone: "لا شيء",
    breakNoBreak: "لا يوجد استراحة",
    dateAndTimes: "التاريخ والأوقات",
    addDates: "إضافة التواريخ",
    wageHourly: "كل ساعة",
    wageDaily: "يوميًا"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3 م"
      },
      2: {
        label: "6 months",
        value: "6 م"
      },
      3: {
        label: "1 year",
        value: "1 سنة"
      },
      4: {
        label: "2 years",
        value: "2 سنة"
      },
      5: {
        label: "3 years",
        value: "3 سنوات"
      },
      7: {
        label: "5 years",
        value: "5 سنوات"
      },
      8: {
        label: "Custom",
        value: "مخصص"
      },
      0: {
        value: "لا شيء",
        label: "لا يوجد خبرة"
      },
      6: {
        value: "4 سنوات",
        label: "4 سنوات"
      }
    },
    expertiseColumn: "Expertise level",
    title: "المتطلبات والمهارات واللغة",
    subtitle: "حدد المهارات والخبرة واللغات المطلوبة لهذه الوظيفة.",
    requiredSkillsHint: "مقترح للدور الوظيفي الذي اخترته في الخطوة 1. يمكنك إضافة مهاراتك الخاصة.",
    selectRoleFirst: "اختر دورًا وظيفيًا في الخطوة 1 لمعرفة المهارات المتاحة لهذا الدور.",
    skillsLoadWarning: "لا يمكن تحميل المهارات من الخادم. حاول مرة أخرى أو أضف المهارات يدويًا أدناه.",
    chooseSkills: "اختيار المهارات (اختيار متعدد)",
    skillsSelected: "{عدد} المهارات المحددة",
    searchSkills: "مهارات البحث...",
    noSkillsMatch: "لا توجد مهارات تطابق بحثك.",
    addOwnSkill: "أضف مهارتك الخاصة",
    skillNamePlaceholder: "اكتب اسم المهارة...",
    languages: "لغات",
    languagesHint: "يجب على العاملين باللغات التحدث في هذه الوظيفة.",
    jobDutiesPlaceholder: "قائمة المهام والمسؤوليات المحددة...",
    additionalInstructionsPlaceholder: "أي تعليمات إضافية للعاملين...",
    expertiseOptions: {
      0: {
        value: "نفس المسمى الوظيفي",
        label: "عملت من قبل بنفس المسمى الوظيفي"
      },
      1: {
        value: "دور مماثل",
        label: "عملت في دور مماثل"
      },
      2: {
        value: "متدرب رسميًا",
        label: "مدرب رسميًا"
      },
      3: {
        value: "بعض الخبرة",
        label: "بعض الخبرة"
      },
      4: {
        value: "بدون خبرة",
        label: "لا يوجد خبرة / على استعداد للتعلم"
      }
    },
    skillColumn: "مهارة",
    experienceColumn: "خبرة",
    months: "أشهر",
    years: "سنة",
    certificationRequired: "(الشهادة مطلوبة)",
    loadingSkills: "تحميل المهارات..."
  },
  step5: {
    certificates: "الشهادات",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "الشهادات والوثائق",
    subtitle: "اختر الشهادات والمستندات المطلوبة لهذه الوظيفة.",
    certificatesHint: "قد يحتاج العمال إلى إثبات أو تدريب قبل البدء.",
    noCertificates: "لا توجد شهادات",
    documentsHint: "الهوية وتصريح العمل والأوراق الأخرى.",
    noDocuments: "لا توجد وثائق",
    drivingLicenceHint: "فقط إذا كانت الوظيفة تتطلب سيارة.",
    noDrivingLicence: "لا حاجة لرخصة قيادة",
    education: "التعليم",
    departments: "الأقسام",
    references: "المراجع المطلوبة",
    howManyReferences: "كم عدد المراجع",
    chooseCertificates: "اختر الشهادات (اختيار متعدد)",
    chooseDocuments: "اختيار المستندات (تحديد متعدد)",
    chooseLicence: "اختيار أنواع رخص القيادة (اختيار متعدد)",
    chooseEducation: "اختيار مستويات التعليم",
    chooseDepartments: "اختر الأقسام",
    selectedCount: "{count} تم التحديد",
    selectRoleHint: "اختر الدور الوظيفي في الخطوة 1 لتحميل الشهادات.",
    certificateNamePlaceholder: "اسم الشهادة",
    documentNamePlaceholder: "اسم الوثيقة",
    departmentNamePlaceholder: "اسم القسم",
    selectRoleDocsHint: "اختر الدور الوظيفي في الخطوة 1 لرؤية المستندات.",
    customRequired: "مطلوب",
    certificatesLoadFail: "فشل تحميل الشهادات. تأكد من تسجيل الدخول ومن توفر واجهة برمجة التطبيقات.",
    noCertificatesForRole: "لم يتم إرجاع أي شهادات لهذا الدور الوظيفي. يمكنك إضافة شهادة مخصصة أدناه.",
    documentsLoadFail: "فشل في تحميل المستندات. تأكد من تسجيل الدخول ومن توفر واجهة برمجة التطبيقات.",
    noDocumentsForRole: "لم يتم إرجاع أي مستندات لهذا الدور الوظيفي."
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "تعريف الوظيفة",
      schedule: "الجدول والمناصب",
      requirements: "المتطلبات",
      certificates: "الشهادات والوثائق",
      dress: "متطلبات اللباس",
      staff: "اختيار الموظفين"
    },
    labels: {
      title: "العنوان",
      description: "الوصف",
      location: "Location",
      address: "العنوان",
      type: "Type",
      recurring: "متكرر",
      days: "أيام",
      wage: "Wage",
      skills: "المهارات",
      contact: "الاتصال",
      range: "المدى",
      dates: "التمر",
      time: "الوقت",
      break: "استراحة",
      employees: "مطلوب موظفين",
      languages: "اللغات",
      selected: "{عدد} تم التحديد",
      certRequired: "سيرت. مطلوب"
    },
    title: "المراجعة والتأكيد",
    subtitle: "قم بمراجعة جميع التفاصيل قبل تأكيد نشر وظيفتك.",
    submit: "تأكيد الوظيفة",
    submitting: "إنشاء..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "المسمى الوظيفي مطلوب",
      selectedIndustryId: "يرجى تحديد الصناعة",
      selectedRoleId: "يرجى تحديد الدور الوظيفي",
      description: "الوصف الوظيفي مطلوب",
      selectedContractTypeId: "يرجى تحديد نوع العقد"
    },
    step2: {
      selectedAddressId: "يرجى تحديد الموقع أو إضافته",
      workLocationName: "اسم موقع العمل مطلوب",
      workLocationStreet: "عنوان الشارع مطلوب",
      selectedContactIds: "يرجى تحديد جهة اتصال واحدة على الأقل في الموقع"
    },
    step3: {
      recurringStartDate: "تاريخ البدء مطلوب",
      recurringEndDate: "تاريخ الانتهاء مطلوب",
      recurringEndBeforeStart: "يجب أن يكون تاريخ الانتهاء في نفس تاريخ البدء أو بعده",
      shiftDays: "حدد يوم وردية واحد على الأقل",
      selectedDates: "يرجى تحديد تاريخ واحد على الأقل",
      scheduleStartTime: "مطلوب وقت البدء",
      scheduleEndTime: "مطلوب وقت الانتهاء",
      scheduleEndBeforeStart: "وقت الانتهاء يجب أن يكون بعد وقت البدء",
      totalUnpaidBreak: "يرجى تحديد مدة الاستراحة",
      employeesNeeded: "عدد الموظفين مطلوب (الحد الأدنى 1)",
      wageAmount: "مطلوب مبلغ الأجر"
    },
    step4: {
      selectedLanguages: "يرجى إضافة لغة واحدة على الأقل"
    },
    step6: {
      selectedDressType: "يرجى تحديد قواعد اللباس"
    }
  },
  shell: {
    kicker: "إنشاء وظيفة",
    title: "إنشاء وظيفة",
    subtitle: "معالج خطوة بخطوة",
    stepLabel: "الخطوة",
    exit: "خروج",
    helpTitle: "كيفية الحجز؟",
    helpBody: "تعرف على كيفية إنشاء حجز بخطوات سهلة المتابعة.",
    watchTutorial: "شاهد البرنامج التعليمي",
    supportTitle: "أسئلة حول الحجز؟",
    contactSupport: "اتصل بالدعم",
    chatNow: "الدردشة الآن",
    or: "أو"
  },
  step2: {
    title: "الموقع والاتصال",
    subtitle: "تحديد موقع العمل ومعلومات الاتصال بالموقع.",
    selectWorkLocation: "اختر مكان العمل",
    selectLocation: "اختر الموقع",
    selectedLocation: "الموقع المحدد",
    locationNotes: "ملاحظات الموقع / الاتجاهات",
    locationNotesPlaceholder: "إضافة توجيهات واضحة أو ملاحظات مهمة حول الموقع...",
    entrance: "المدخل",
    useBackDoor: "استخدم مدخل الباب الخلفي",
    useFrontDoor: "استخدم مدخل الباب الأمامي",
    meals: "وجبات",
    freeBreakfast: "وجبة إفطار مجانية",
    freeLunch: "وجبة غداء مجانية",
    freeDinner: "عشاء مجاني",
    onsiteContacts: "جهات الاتصال في الموقع",
    selectContacts: "حدد جهات الاتصال...",
    selectedContacts: "محدد",
    contactsSelected: "{count} جهة اتصال (جهات) محددة",
    onsiteContact: "الاتصال في الموقع"
  },
  alerts: {
    submitSuccess: "تم إنشاء الوظيفة بنجاح!",
    submitFail: "فشل في إنشاء وظيفة. يرجى المحاولة مرة أخرى."
  }
};
const FR: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "Définition du poste",
    step2: "Localisation et contact",
    step4: "Exigences, compétences et langue",
    step5: "Certificats & documents",
    step6: "Exigences vestimentaires",
    step7: "Sélection du personnel",
    step8: "Vérifiez et confirmez"
  },
  common: {
    back: "Retour",
    next: "Suivant",
    edit: "Modifier",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "Ajouter",
    custom: "Custom",
    none: "Aucun",
    loading: "Chargement...",
    fixErrorsTitle: "Veuillez corriger les éléments suivants avant de continuer :",
    selectIndustry: "Sélectionnez un secteur",
    selectIndustryFirst: "Sélectionnez d'abord un secteur",
    selectRole: "Sélectionnez un rôle",
    certificationNeeded: "Certification requise",
    required: "Obligatoire"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "Définition du poste",
    subtitle: "Définissez les informations de base sur votre offre d'emploi.",
    jobIndustry: "Secteur d'emploi"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "Soleil",
      mon: "lundi",
      tue: "mar.",
      wed: "mer",
      thu: "jeu.",
      fri: "vendredi",
      sat: "Samedi"
    },
    subtitle: "Définissez quand et combien de temps les travaux auront lieu.",
    recurringSchedule: "Horaire récurrent",
    scheduleName: "Nom de l'horaire (facultatif)",
    scheduleNamePlaceholder: "par ex. Poste hebdomadaire du matin",
    shiftDays: "Jours postés",
    dates: "Dates",
    startTime: "Heure de début",
    endTime: "Heure de fin",
    unpaidBreak: "Pause totale non rémunérée",
    preferSamePros: "Préférez les mêmes professionnels lorsque cela est possible",
    whenUnavailable: "Lorsque les pros préférés ne sont pas disponibles",
    whenUnavailableDifferent: "Assignez différents professionnels",
    whenUnavailableUnfilled: "Laisser le quart de travail vide",
    employeesNeeded: "Employés recherchés",
    employeesPlaceholder: "Nombre de travailleurs",
    wageAmount: "Montant du salaire",
    tipPercent: "Pourboire (facultatif) % de la base",
    tipPercentPlaceholder: "par ex. 10, 15, 20",
    tipFixed: "Pourboire (facultatif) montant fixe",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Pauses prévues :",
    expectedBreaksNone: "Aucun",
    breakNoBreak: "Pas de pause",
    dateAndTimes: "Date et heures",
    addDates: "Ajouter des dates",
    wageHourly: "Horaire",
    wageDaily: "Quotidiennement"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3m"
      },
      2: {
        label: "6 months",
        value: "6m"
      },
      3: {
        label: "1 year",
        value: "1 an"
      },
      4: {
        label: "2 years",
        value: "2 ans"
      },
      5: {
        label: "3 years",
        value: "3 ans"
      },
      7: {
        label: "5 years",
        value: "5 ans"
      },
      8: {
        label: "Custom",
        value: "personnalisé"
      },
      0: {
        value: "aucun",
        label: "Aucune expérience"
      },
      6: {
        value: "4 ans",
        label: "4 ans"
      }
    },
    expertiseColumn: "Expertise level",
    title: "Exigences, compétences et langue",
    subtitle: "Spécifiez les compétences, l'expérience et les langues requises pour ce poste.",
    requiredSkillsHint: "Suggéré pour le poste que vous avez choisi à l'étape 1. Vous pouvez ajouter vos propres compétences.",
    selectRoleFirst: "Sélectionnez un poste à l'étape 1 pour voir les compétences disponibles pour ce rôle.",
    skillsLoadWarning: "Les compétences n'ont pas pu être chargées depuis le serveur. Réessayez ou ajoutez des compétences manuellement ci-dessous.",
    chooseSkills: "Choisir les compétences (sélection multiple)",
    skillsSelected: "{count} compétence(s) sélectionnée(s)",
    searchSkills: "Compétences de recherche...",
    noSkillsMatch: "Aucune compétence ne correspond à votre recherche.",
    addOwnSkill: "Ajoutez votre propre compétence",
    skillNamePlaceholder: "Tapez le nom de la compétence...",
    languages: "Langues",
    languagesHint: "Langues que les travailleurs doivent parler dans le cadre de ce travail.",
    jobDutiesPlaceholder: "Énumérer les tâches et responsabilités spécifiques...",
    additionalInstructionsPlaceholder: "Toutes instructions supplémentaires pour les travailleurs...",
    expertiseOptions: {
      0: {
        value: "même titre d'emploi",
        label: "A travaillé auparavant avec le même titre de poste"
      },
      1: {
        value: "rôle similaire",
        label: "A travaillé dans un rôle similaire"
      },
      2: {
        value: "formellement formé",
        label: "Formation formelle"
      },
      3: {
        value: "une-expérience",
        label: "Un peu d'expérience"
      },
      4: {
        value: "sans expérience",
        label: "Aucune expérience / Désireux d'apprendre"
      }
    },
    skillColumn: "Compétence",
    experienceColumn: "Expérience",
    months: "mois",
    years: "ans",
    certificationRequired: "(Certification requise)",
    loadingSkills: "Chargement des compétences..."
  },
  step5: {
    certificates: "Certificats",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "Certificats et documents",
    subtitle: "Sélectionnez les certificats et les documents requis pour ce travail.",
    certificatesHint: "Preuve ou formation dont les travailleurs peuvent avoir besoin avant de commencer.",
    noCertificates: "Aucun certificat",
    documentsHint: "Identité, permis de travail et autres documents.",
    noDocuments: "Aucun document",
    drivingLicenceHint: "Seulement si le travail nécessite un véhicule.",
    noDrivingLicence: "Pas de permis de conduire nécessaire",
    education: "Éducation",
    departments: "Départements",
    references: "Références nécessaires",
    howManyReferences: "Combien de références",
    chooseCertificates: "Choisissez les certificats (sélection multiple)",
    chooseDocuments: "Choisir des documents (sélection multiple)",
    chooseLicence: "Choisissez les types de permis de conduire (sélection multiple)",
    chooseEducation: "Choisissez les niveaux d'éducation",
    chooseDepartments: "Choisissez les départements",
    selectedCount: "{count} sélectionnés",
    selectRoleHint: "Sélectionnez un rôle professionnel à l'étape 1 pour charger les certificats.",
    certificateNamePlaceholder: "Nom du certificat",
    documentNamePlaceholder: "Nom du document",
    departmentNamePlaceholder: "Nom du département",
    selectRoleDocsHint: "Sélectionnez un poste à l'étape 1 pour voir les documents.",
    customRequired: "Obligatoire",
    certificatesLoadFail: "Échec du chargement des certificats. Vérifiez que vous êtes connecté et que l'API est disponible.",
    noCertificatesForRole: "Aucun certificat renvoyé pour ce poste. Vous pouvez ajouter un certificat personnalisé ci-dessous.",
    documentsLoadFail: "Échec du chargement des documents. Vérifiez que vous êtes connecté et que l'API est disponible.",
    noDocumentsForRole: "Aucun document renvoyé pour ce poste."
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "Définition du poste",
      schedule: "Horaire & postes",
      requirements: "Exigences",
      certificates: "Certificats et documents",
      dress: "Exigences vestimentaires",
      staff: "Sélection du personnel"
    },
    labels: {
      title: "Titre",
      description: "Descriptif",
      location: "Location",
      address: "Adresse",
      type: "Type",
      recurring: "Récurrent",
      days: "Jours",
      wage: "Wage",
      skills: "Compétences",
      contact: "Contact",
      range: "Gamme",
      dates: "Dates",
      time: "Heure",
      break: "Pause",
      employees: "Employés recherchés",
      languages: "Langues",
      selected: "{count} sélectionné",
      certRequired: "cert. requis"
    },
    title: "Vérifiez et confirmez",
    subtitle: "Vérifiez tous les détails avant de confirmer votre offre d'emploi.",
    submit: "Confirmer le travail",
    submitting: "Création..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "Le titre du poste est requis",
      selectedIndustryId: "Veuillez sélectionner un secteur",
      selectedRoleId: "Veuillez sélectionner un poste",
      description: "Une description de poste est requise",
      selectedContractTypeId: "Veuillez sélectionner un type de contrat"
    },
    step2: {
      selectedAddressId: "Veuillez sélectionner ou ajouter un emplacement",
      workLocationName: "Le nom du lieu de travail est requis",
      workLocationStreet: "L'adresse postale est requise",
      selectedContactIds: "Veuillez sélectionner au moins un contact sur place"
    },
    step3: {
      recurringStartDate: "La date de début est requise",
      recurringEndDate: "La date de fin est requise",
      recurringEndBeforeStart: "La date de fin doit être identique ou postérieure à la date de début",
      shiftDays: "Sélectionnez au moins un jour de travail",
      selectedDates: "Veuillez sélectionner au moins une date",
      scheduleStartTime: "L'heure de début est requise",
      scheduleEndTime: "L'heure de fin est requise",
      scheduleEndBeforeStart: "L'heure de fin doit être postérieure à l'heure de début",
      totalUnpaidBreak: "Veuillez sélectionner une durée de pause",
      employeesNeeded: "Le nombre d'employés est requis (min 1)",
      wageAmount: "Le montant du salaire est requis"
    },
    step4: {
      selectedLanguages: "Veuillez ajouter au moins une langue"
    },
    step6: {
      selectedDressType: "Veuillez sélectionner un code vestimentaire"
    }
  },
  shell: {
    kicker: "Créer un emploi",
    title: "Créer un emploi",
    subtitle: "Assistant étape par étape",
    stepLabel: "Étape",
    exit: "Quitter",
    helpTitle: "Comment réserver ?",
    helpBody: "Apprenez à créer une réservation avec des étapes faciles à suivre.",
    watchTutorial: "Regarder le tutoriel",
    supportTitle: "Des questions sur la réservation ?",
    contactSupport: "Contacter l'assistance",
    chatNow: "Discutez maintenant",
    or: "ou"
  },
  step2: {
    title: "Localisation & contact",
    subtitle: "Définissez le lieu de travail et les coordonnées sur place.",
    selectWorkLocation: "Sélectionnez le lieu de travail",
    selectLocation: "Sélectionnez un emplacement",
    selectedLocation: "Emplacement sélectionné",
    locationNotes: "Notes de localisation/itinéraires",
    locationNotesPlaceholder: "Ajoutez des instructions claires ou des notes importantes sur l'emplacement...",
    entrance: "Entrée",
    useBackDoor: "Utilisez l'entrée par la porte arrière",
    useFrontDoor: "Utilisez l'entrée de la porte d'entrée",
    meals: "Repas",
    freeBreakfast: "Petit-déjeuner gratuit",
    freeLunch: "Déjeuner libre",
    freeDinner: "Dîner libre",
    onsiteContacts: "Contacts sur place",
    selectContacts: "Sélectionner les contacts...",
    selectedContacts: "sélectionné",
    contactsSelected: "{count} contact(s) sélectionné(s)",
    onsiteContact: "Contact sur place"
  },
  alerts: {
    submitSuccess: "Travail créé avec succès !",
    submitFail: "Échec de la création du travail. Veuillez réessayer."
  }
};
const BN: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "চাকরীর সংজ্ঞা",
    step2: "অবস্থান এবং যোগাযোগ",
    step4: "প্রয়োজনীয়তা, দক্ষতা এবং ভাষা",
    step5: "সার্টিফিকেট এবং নথি",
    step6: "পোশাকের প্রয়োজনীয়তা",
    step7: "কর্মী নির্বাচন",
    step8: "পর্যালোচনা করুন এবং নিশ্চিত করুন৷"
  },
  common: {
    back: "ফিরে",
    next: "পরবর্তী",
    edit: "সম্পাদনা করুন",
    notSet: "Not set",
    selectContract: "Select contract type",
    add: "যোগ করুন",
    custom: "Custom",
    none: "কোনটি নয়",
    loading: "লোড হচ্ছে...",
    fixErrorsTitle: "চালিয়ে যাওয়ার আগে অনুগ্রহ করে নিম্নলিখিতগুলি ঠিক করুন:",
    selectIndustry: "একটি শিল্প নির্বাচন করুন",
    selectIndustryFirst: "প্রথমে একটি শিল্প নির্বাচন করুন",
    selectRole: "একটি ভূমিকা নির্বাচন করুন৷",
    certificationNeeded: "সার্টিফিকেশন প্রয়োজন",
    required: "প্রয়োজনীয়"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "চাকরীর সংজ্ঞা",
    subtitle: "আপনার চাকরির পোস্টিং সম্পর্কে প্রাথমিক তথ্য সংজ্ঞায়িত করুন।",
    jobIndustry: "চাকরি শিল্প"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "সূর্য",
      mon: "সোম",
      tue: "মঙ্গল",
      wed: "বুধ",
      thu: "বৃহ",
      fri: "শুক্র",
      sat: "শনি"
    },
    subtitle: "কখন এবং কতক্ষণ কাজটি সংঘটিত হবে তা নির্ধারণ করুন।",
    recurringSchedule: "পুনরাবৃত্ত সময়সূচী",
    scheduleName: "সূচির নাম (ঐচ্ছিক)",
    scheduleNamePlaceholder: "e.g. সাপ্তাহিক সকালের শিফট",
    shiftDays: "শিফ্ট দিন",
    dates: "তারিখ",
    startTime: "শুরুর সময়",
    endTime: "শেষ সময়",
    unpaidBreak: "মোট অবৈতনিক বিরতি",
    preferSamePros: "যখন সম্ভব একই পেশাদারদের পছন্দ করুন",
    whenUnavailable: "যখন পছন্দের সুবিধা পাওয়া যায় না",
    whenUnavailableDifferent: "বিভিন্ন পেশাদার নিয়োগ করুন",
    whenUnavailableUnfilled: "শিফটটি পূরণ না করে ছেড়ে দিন",
    employeesNeeded: "কর্মচারী প্রয়োজন",
    employeesPlaceholder: "শ্রমিকের সংখ্যা",
    wageAmount: "মজুরির পরিমাণ",
    tipPercent: "টিপ (ঐচ্ছিক) বেসের %",
    tipPercentPlaceholder: "উদাঃ 10, 15, 20",
    tipFixed: "টিপ (ঐচ্ছিক) নির্দিষ্ট পরিমাণ",
    tipFixedPlaceholder: "0",
    expectedBreaks: "প্রত্যাশিত বিরতি:",
    expectedBreaksNone: "কোনোটিই নয়",
    breakNoBreak: "কোন বিরতি নেই",
    dateAndTimes: "তারিখ ও সময়",
    addDates: "তারিখ যোগ করুন",
    wageHourly: "ঘন্টায়",
    wageDaily: "প্রতিদিন"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3মি"
      },
      2: {
        label: "6 months",
        value: "6মি"
      },
      3: {
        label: "1 year",
        value: "1 বছর"
      },
      4: {
        label: "2 years",
        value: "2বছর"
      },
      5: {
        label: "3 years",
        value: "3 বছর"
      },
      7: {
        label: "5 years",
        value: "5 বছর"
      },
      8: {
        label: "Custom",
        value: "কাস্টম"
      },
      0: {
        value: "কোনোটিই নয়",
        label: "কোন অভিজ্ঞতা নেই"
      },
      6: {
        value: "4 বছর",
        label: "4 বছর"
      }
    },
    expertiseColumn: "Expertise level",
    title: "প্রয়োজনীয়তা, দক্ষতা এবং ভাষা",
    subtitle: "এই কাজের জন্য কী কী দক্ষতা, অভিজ্ঞতা এবং ভাষা প্রয়োজন তা উল্লেখ করুন।",
    requiredSkillsHint: "ধাপ 1 এ আপনি যে কাজের ভূমিকা বেছে নিয়েছেন তার জন্য প্রস্তাবিত। আপনি নিজের দক্ষতা যোগ করতে পারেন।",
    selectRoleFirst: "এই ভূমিকার জন্য উপলব্ধ দক্ষতা দেখতে ধাপ 1 এ একটি কাজের ভূমিকা নির্বাচন করুন।",
    skillsLoadWarning: "দক্ষতা সার্ভার থেকে লোড করা যায়নি। আবার চেষ্টা করুন বা নীচে ম্যানুয়ালি দক্ষতা যোগ করুন।",
    chooseSkills: "দক্ষতা চয়ন করুন (মাল্টি-সিলেক্ট)",
    skillsSelected: "{গণনা} দক্ষতা(গুলি) নির্বাচিত৷",
    searchSkills: "অনুসন্ধান দক্ষতা...",
    noSkillsMatch: "কোন দক্ষতা আপনার অনুসন্ধানের সাথে মেলে না।",
    addOwnSkill: "আপনার নিজস্ব দক্ষতা যোগ করুন",
    skillNamePlaceholder: "দক্ষতার নাম টাইপ করুন...",
    languages: "ভাষা",
    languagesHint: "ভাষা কর্মীদের এই কাজের বিষয়ে কথা বলতে হবে।",
    jobDutiesPlaceholder: "নির্দিষ্ট কাজ এবং দায়িত্বের তালিকা করুন...",
    additionalInstructionsPlaceholder: "কর্মীদের জন্য যেকোনো অতিরিক্ত নির্দেশনা...",
    expertiseOptions: {
      0: {
        value: "একই-চাকরি-শিরোনাম",
        label: "একই চাকরির শিরোনামে আগে কাজ করেছেন"
      },
      1: {
        value: "অনুরূপ-ভূমিকা",
        label: "অনুরূপ ভূমিকায় কাজ করেছেন"
      },
      2: {
        value: "আনুষ্ঠানিকভাবে প্রশিক্ষিত",
        label: "আনুষ্ঠানিকভাবে প্রশিক্ষিত"
      },
      3: {
        value: "কিছু-অভিজ্ঞতা",
        label: "কিছু অভিজ্ঞতা"
      },
      4: {
        value: "কোন অভিজ্ঞতা নেই",
        label: "কোন অভিজ্ঞতা নেই / শিখতে ইচ্ছুক"
      }
    },
    skillColumn: "দক্ষতা",
    experienceColumn: "অভিজ্ঞতা",
    months: "মাস",
    years: "বছর",
    certificationRequired: "(সার্টিফিকেশন প্রয়োজন)",
    loadingSkills: "লোডিং দক্ষতা..."
  },
  step5: {
    certificates: "সার্টিফিকেট",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "সার্টিফিকেট এবং নথি",
    subtitle: "এই কাজের জন্য প্রয়োজনীয় সার্টিফিকেট এবং নথি নির্বাচন করুন।",
    certificatesHint: "প্রুফ বা প্রশিক্ষণ কর্মীদের শুরু করার আগে প্রয়োজন হতে পারে।",
    noCertificates: "কোন শংসাপত্র নেই",
    documentsHint: "পরিচয়, ওয়ার্ক পারমিট এবং অন্যান্য কাগজপত্র।",
    noDocuments: "কোন নথি নেই",
    drivingLicenceHint: "শুধুমাত্র চাকরির জন্য গাড়ির প্রয়োজন হলে।",
    noDrivingLicence: "কোন ড্রাইভিং লাইসেন্সের প্রয়োজন নেই",
    education: "শিক্ষা",
    departments: "বিভাগ",
    references: "রেফারেন্স প্রয়োজন",
    howManyReferences: "কত রেফারেন্স",
    chooseCertificates: "শংসাপত্র চয়ন করুন (মাল্টি-সিলেক্ট)",
    chooseDocuments: "নথি নির্বাচন করুন (মাল্টি-সিলেক্ট)",
    chooseLicence: "ড্রাইভিং লাইসেন্সের ধরন নির্বাচন করুন (মাল্টি-সিলেক্ট)",
    chooseEducation: "শিক্ষার স্তর নির্বাচন করুন",
    chooseDepartments: "বিভাগ নির্বাচন করুন",
    selectedCount: "{count} নির্বাচিত",
    selectRoleHint: "শংসাপত্র লোড করতে ধাপ 1-এ চাকরির ভূমিকা নির্বাচন করুন।",
    certificateNamePlaceholder: "শংসাপত্রের নাম",
    documentNamePlaceholder: "নথির নাম",
    departmentNamePlaceholder: "বিভাগের নাম",
    selectRoleDocsHint: "নথি দেখতে ধাপ 1-এ চাকরির ভূমিকা নির্বাচন করুন।",
    customRequired: "প্রয়োজন",
    certificatesLoadFail: "শংসাপত্রগুলি লোড করতে ব্যর্থ৷ আপনি সাইন ইন করেছেন এবং API উপলব্ধ আছে কিনা তা পরীক্ষা করুন৷",
    noCertificatesForRole: "এই চাকরির ভূমিকার জন্য কোনো শংসাপত্র ফেরত দেওয়া হয়নি। আপনি নীচে একটি কাস্টম শংসাপত্র যোগ করতে পারেন.",
    documentsLoadFail: "নথি লোড করতে ব্যর্থ৷ আপনি সাইন ইন করেছেন এবং API উপলব্ধ আছে কিনা তা পরীক্ষা করুন৷",
    noDocumentsForRole: "এই কাজের ভূমিকার জন্য কোন নথি ফেরত দেওয়া হয়নি।"
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "চাকরীর সংজ্ঞা",
      schedule: "সূচি এবং অবস্থান",
      requirements: "প্রয়োজনীয়তা",
      certificates: "সার্টিফিকেট এবং নথি",
      dress: "পোশাকের প্রয়োজনীয়তা",
      staff: "কর্মী নির্বাচন"
    },
    labels: {
      title: "শিরোনাম",
      description: "বর্ণনা",
      location: "Location",
      address: "ঠিকানা",
      type: "প্রকার",
      recurring: "পুনরাবৃত্ত",
      days: "দিন",
      wage: "Wage",
      skills: "দক্ষতা",
      contact: "যোগাযোগ",
      range: "পরিসর",
      dates: "তারিখ",
      time: "সময়",
      break: "বিরতি",
      employees: "কর্মচারী প্রয়োজন",
      languages: "ভাষা",
      selected: "{count} নির্বাচন করা হয়েছে",
      certRequired: "শংসাপত্র। প্রয়োজনীয়"
    },
    title: "পর্যালোচনা করুন এবং নিশ্চিত করুন৷",
    subtitle: "আপনার চাকরির পোস্টিং নিশ্চিত করার আগে সমস্ত বিবরণ পর্যালোচনা করুন।",
    submit: "চাকরি নিশ্চিত করুন",
    submitting: "তৈরি করা হচ্ছে..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "চাকরীর শিরোনাম প্রয়োজন",
      selectedIndustryId: "অনুগ্রহ করে একটি শিল্প নির্বাচন করুন",
      selectedRoleId: "দয়া করে চাকরির ভূমিকা নির্বাচন করুন",
      description: "চাকরীর বিবরণ প্রয়োজন",
      selectedContractTypeId: "অনুগ্রহ করে একটি চুক্তির ধরন নির্বাচন করুন"
    },
    step2: {
      selectedAddressId: "অনুগ্রহ করে একটি অবস্থান নির্বাচন করুন বা যোগ করুন",
      workLocationName: "কর্মস্থলের নাম প্রয়োজন",
      workLocationStreet: "রাস্তার ঠিকানা প্রয়োজন",
      selectedContactIds: "অনুগ্রহ করে অন্তত একটি অনসাইট পরিচিতি নির্বাচন করুন"
    },
    step3: {
      recurringStartDate: "শুরুর তারিখ প্রয়োজন",
      recurringEndDate: "শেষ তারিখ প্রয়োজন",
      recurringEndBeforeStart: "শেষ তারিখ অবশ্যই শুরুর তারিখে বা তার পরে হতে হবে",
      shiftDays: "অন্তত একটি শিফটের দিন নির্বাচন করুন",
      selectedDates: "অনুগ্রহ করে অন্তত একটি তারিখ নির্বাচন করুন",
      scheduleStartTime: "শুরুর সময় প্রয়োজন",
      scheduleEndTime: "শেষ সময় প্রয়োজন",
      scheduleEndBeforeStart: "শেষ সময় অবশ্যই শুরুর সময়ের পরে হতে হবে",
      totalUnpaidBreak: "অনুগ্রহ করে একটি বিরতির সময়কাল নির্বাচন করুন",
      employeesNeeded: "কর্মচারীর সংখ্যা প্রয়োজন (মিনিট 1)",
      wageAmount: "মজুরির পরিমাণ প্রয়োজন"
    },
    step4: {
      selectedLanguages: "অনুগ্রহ করে অন্তত একটি ভাষা যোগ করুন"
    },
    step6: {
      selectedDressType: "অনুগ্রহ করে একটি ড্রেস কোড নির্বাচন করুন"
    }
  },
  shell: {
    kicker: "চাকরি তৈরি করুন",
    title: "চাকরি তৈরি করুন",
    subtitle: "ধাপে ধাপে উইজার্ড",
    stepLabel: "ধাপ",
    exit: "প্রস্থান করুন",
    helpTitle: "কিভাবে বুকিং করবেন?",
    helpBody: "কিভাবে সহজে ধাপ অনুসরণ করে বুকিং তৈরি করবেন তা জানুন।",
    watchTutorial: "টিউটোরিয়াল দেখুন",
    supportTitle: "বুকিং সম্পর্কে প্রশ্ন?",
    contactSupport: "সহায়তার সাথে যোগাযোগ করুন",
    chatNow: "এখন চ্যাট করুন",
    or: "বা"
  },
  step2: {
    title: "অবস্থান এবং যোগাযোগ",
    subtitle: "কাজের অবস্থান এবং অনসাইট যোগাযোগের তথ্য সেট করুন।",
    selectWorkLocation: "কাজের অবস্থান নির্বাচন করুন",
    selectLocation: "একটি অবস্থান নির্বাচন করুন",
    selectedLocation: "নির্বাচিত অবস্থান",
    locationNotes: "অবস্থান নোট / দিকনির্দেশ",
    locationNotesPlaceholder: "অবস্থান সম্পর্কে স্পষ্ট দিকনির্দেশ বা গুরুত্বপূর্ণ নোট যোগ করুন...",
    entrance: "প্রবেশ",
    useBackDoor: "পিছনের দরজার প্রবেশদ্বার ব্যবহার করুন",
    useFrontDoor: "সদর দরজার প্রবেশদ্বার ব্যবহার করুন",
    meals: "খাবার",
    freeBreakfast: "ফ্রি ব্রেকফাস্ট",
    freeLunch: "ফ্রি লাঞ্চ",
    freeDinner: "ফ্রি ডিনার",
    onsiteContacts: "অনসাইট পরিচিতি",
    selectContacts: "পরিচিতি নির্বাচন করুন...",
    selectedContacts: "নির্বাচিত",
    contactsSelected: "{count}টি পরিচিতি নির্বাচন করা হয়েছে",
    onsiteContact: "অনসাইট যোগাযোগ"
  },
  alerts: {
    submitSuccess: "চাকরি সফলভাবে তৈরি হয়েছে!",
    submitFail: "চাকরি তৈরি করতে ব্যর্থ হয়েছে৷ আবার চেষ্টা করুন."
  }
};
const PT: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "Definição do trabalho",
    step2: "Localização e contato",
    step4: "Requisitos, habilidades e idioma",
    step5: "Certificados e documentos",
    step6: "Requisitos de vestimenta",
    step7: "Seleção de pessoal",
    step8: "Revise e confirme"
  },
  common: {
    back: "Voltar",
    next: "Próximo",
    edit: "Editar",
    notSet: "Não definido",
    selectContract: "Select contract type",
    add: "Adicionar",
    custom: "Custom",
    none: "Nenhum",
    loading: "Carregando...",
    fixErrorsTitle: "Corrija o seguinte antes de continuar:",
    selectIndustry: "Selecione um setor",
    selectIndustryFirst: "Selecione primeiro um setor",
    selectRole: "Selecione uma função",
    certificationNeeded: "Certificação necessária",
    required: "Obrigatório"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "Definição do trabalho",
    subtitle: "Defina as informações básicas sobre o seu anúncio de emprego.",
    jobIndustry: "Setor de trabalho"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "Sol",
      mon: "segunda-feira",
      tue: "Terça",
      wed: "Quarta",
      thu: "Qui",
      fri: "Sexta-feira",
      sat: "Sábado"
    },
    subtitle: "Defina quando e por quanto tempo o trabalho ocorrerá.",
    recurringSchedule: "Programação recorrente",
    scheduleName: "Nome do agendamento (opcional)",
    scheduleNamePlaceholder: "por exemplo. Turno semanal da manhã",
    shiftDays: "Dias de turno",
    dates: "Datas",
    startTime: "Hora de início",
    endTime: "Hora de término",
    unpaidBreak: "Total de férias não remuneradas",
    preferSamePros: "Prefira os mesmos profissionais quando possível",
    whenUnavailable: "Quando os profissionais preferenciais não estão disponíveis",
    whenUnavailableDifferent: "Atribuir profissionais diferentes",
    whenUnavailableUnfilled: "Deixar turno em branco",
    employeesNeeded: "Precisa-se de funcionários",
    employeesPlaceholder: "Número de trabalhadores",
    wageAmount: "Valor do salário",
    tipPercent: "Dica (opcional)% da base",
    tipPercentPlaceholder: "por exemplo. 10, 15, 20",
    tipFixed: "Dica (opcional) valor fixo",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Pausas esperadas:",
    expectedBreaksNone: "Nenhum",
    breakNoBreak: "Sem pausa",
    dateAndTimes: "Data e horários",
    addDates: "Adicionar datas",
    wageHourly: "Por hora",
    wageDaily: "Diariamente"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3m"
      },
      2: {
        label: "6 months",
        value: "6m"
      },
      3: {
        label: "1 year",
        value: "1 ano"
      },
      4: {
        label: "2 years",
        value: "2 anos"
      },
      5: {
        label: "3 years",
        value: "3 anos"
      },
      7: {
        label: "5 years",
        value: "5 anos"
      },
      8: {
        label: "Custom",
        value: "personalizado"
      },
      0: {
        value: "nenhum",
        label: "Sem experiência"
      },
      6: {
        value: "4 anos",
        label: "4 anos"
      }
    },
    expertiseColumn: "Expertise level",
    title: "Requisitos, habilidades e idioma",
    subtitle: "Especifique quais habilidades, experiência e idiomas são necessários para este trabalho.",
    requiredSkillsHint: "Sugerido para o cargo que você escolheu na etapa 1. Você pode adicionar suas próprias habilidades.",
    selectRoleFirst: "Selecione uma função na Etapa 1 para ver as habilidades disponíveis para esta função.",
    skillsLoadWarning: "Não foi possível carregar as habilidades do servidor. Tente novamente ou adicione habilidades manualmente abaixo.",
    chooseSkills: "Escolher habilidades (seleção múltipla)",
    skillsSelected: "{contar} habilidades selecionadas",
    searchSkills: "Habilidades de pesquisa...",
    noSkillsMatch: "Nenhuma habilidade corresponde à sua pesquisa.",
    addOwnSkill: "Adicione sua própria habilidade",
    skillNamePlaceholder: "Digite o nome da habilidade...",
    languages: "Idiomas",
    languagesHint: "Os trabalhadores linguísticos devem falar neste trabalho.",
    jobDutiesPlaceholder: "Liste tarefas e responsabilidades específicas...",
    additionalInstructionsPlaceholder: "Quaisquer instruções adicionais para trabalhadores...",
    expertiseOptions: {
      0: {
        value: "mesmo cargo",
        label: "Trabalhou antes com o mesmo cargo"
      },
      1: {
        value: "função semelhante",
        label: "Trabalhou em função semelhante"
      },
      2: {
        value: "formalmente treinado",
        label: "Formalmente treinado"
      },
      3: {
        value: "alguma experiência",
        label: "Alguma experiência"
      },
      4: {
        value: "sem experiência",
        label: "Sem experiência / Disposto a aprender"
      }
    },
    skillColumn: "Habilidade",
    experienceColumn: "Experiência",
    months: "meses",
    years: "anos",
    certificationRequired: "(Certificação necessária)",
    loadingSkills: "Carregando habilidades..."
  },
  step5: {
    certificates: "Certificados",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "Certificados e documentos",
    subtitle: "Selecione os certificados e documentos necessários para este trabalho.",
    certificatesHint: "Prova ou treinamento que os trabalhadores podem precisar antes de começar.",
    noCertificates: "Sem certificados",
    documentsHint: "Identidade, autorização de trabalho e outros documentos.",
    noDocuments: "Sem documentos",
    drivingLicenceHint: "Somente se o trabalho exigir veículo.",
    noDrivingLicence: "Não é necessária carteira de motorista",
    education: "Educação",
    departments: "Departamentos",
    references: "Referências necessárias",
    howManyReferences: "Quantas referências",
    chooseCertificates: "Escolher certificados (seleção múltipla)",
    chooseDocuments: "Escolher documentos (seleção múltipla)",
    chooseLicence: "Escolha os tipos de carteira de motorista (seleção múltipla)",
    chooseEducation: "Escolha os níveis de educação",
    chooseDepartments: "Escolha os departamentos",
    selectedCount: "{contagem} selecionados",
    selectRoleHint: "Selecione uma função na Etapa 1 para carregar certificados.",
    certificateNamePlaceholder: "Nome do certificado",
    documentNamePlaceholder: "Nome do documento",
    departmentNamePlaceholder: "Nome do departamento",
    selectRoleDocsHint: "Selecione uma função na Etapa 1 para ver os documentos.",
    customRequired: "Obrigatório",
    certificatesLoadFail: "Falha ao carregar certificados. Verifique se você está conectado e se a API está disponível.",
    noCertificatesForRole: "Nenhum certificado retornado para esta função. Você pode adicionar um certificado personalizado abaixo.",
    documentsLoadFail: "Falha ao carregar documentos. Verifique se você está conectado e se a API está disponível.",
    noDocumentsForRole: "Nenhum documento devolvido para esta função."
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "Definição de trabalho",
      schedule: "Programação e posições",
      requirements: "Requisitos",
      certificates: "Certificados e documentos",
      dress: "Requisitos de vestimenta",
      staff: "Seleção de pessoal"
    },
    labels: {
      title: "Título",
      description: "Descrição",
      location: "Location",
      address: "Endereço",
      type: "Tipo",
      recurring: "Recorrente",
      days: "Dias",
      wage: "Wage",
      skills: "Habilidades",
      contact: "Contato",
      range: "Alcance",
      dates: "Datas",
      time: "Tempo",
      break: "Pausa",
      employees: "Funcionários necessários",
      languages: "Idiomas",
      selected: "{contagem} selecionados",
      certRequired: "cert. obrigatório"
    },
    title: "Revise e confirme",
    subtitle: "Revise todos os detalhes antes de confirmar seu anúncio de emprego.",
    submit: "Confirmar trabalho",
    submitting: "Criando..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "O cargo é obrigatório",
      selectedIndustryId: "Selecione um setor",
      selectedRoleId: "Selecione uma função",
      description: "A descrição do trabalho é obrigatória",
      selectedContractTypeId: "Selecione um tipo de contrato"
    },
    step2: {
      selectedAddressId: "Selecione ou adicione um local",
      workLocationName: "O nome do local de trabalho é obrigatório",
      workLocationStreet: "O endereço é obrigatório",
      selectedContactIds: "Selecione pelo menos um contato no local"
    },
    step3: {
      recurringStartDate: "A data de início é obrigatória",
      recurringEndDate: "A data de término é obrigatória",
      recurringEndBeforeStart: "A data de término deve ser igual ou posterior à data de início",
      shiftDays: "Selecione pelo menos um dia de turno",
      selectedDates: "Selecione pelo menos uma data",
      scheduleStartTime: "O horário de início é obrigatório",
      scheduleEndTime: "O horário de término é obrigatório",
      scheduleEndBeforeStart: "O horário de término deve ser posterior ao horário de início",
      totalUnpaidBreak: "Por favor, selecione uma duração de intervalo",
      employeesNeeded: "Número de funcionários é obrigatório (mínimo 1)",
      wageAmount: "O valor do salário é obrigatório"
    },
    step4: {
      selectedLanguages: "Por favor, adicione pelo menos um idioma"
    },
    step6: {
      selectedDressType: "Selecione um código de vestimenta"
    }
  },
  shell: {
    kicker: "Criar trabalho",
    title: "Criar trabalho",
    subtitle: "Assistente passo a passo",
    stepLabel: "Etapa",
    exit: "Sair",
    helpTitle: "Como reservar?",
    helpBody: "Aprenda como criar uma reserva com etapas fáceis de seguir.",
    watchTutorial: "Assistir ao tutorial",
    supportTitle: "Dúvidas sobre reserva?",
    contactSupport: "Entre em contato com o suporte",
    chatNow: "Converse agora",
    or: "ou"
  },
  step2: {
    title: "Localização e contato",
    subtitle: "Defina o local de trabalho e as informações de contato no local.",
    selectWorkLocation: "Selecione o local de trabalho",
    selectLocation: "Selecione um local",
    selectedLocation: "Local selecionado",
    locationNotes: "Notas/direções de localização",
    locationNotesPlaceholder: "Adicione instruções claras ou notas importantes sobre o local...",
    entrance: "Entrada",
    useBackDoor: "Use a entrada pela porta dos fundos",
    useFrontDoor: "Use a entrada da porta da frente",
    meals: "Refeições",
    freeBreakfast: "Café da manhã grátis",
    freeLunch: "Almoço grátis",
    freeDinner: "Jantar grátis",
    onsiteContacts: "Contatos no local",
    selectContacts: "Selecionar contatos...",
    selectedContacts: "selecionado",
    contactsSelected: "{count} contato(s) selecionados",
    onsiteContact: "Contato no local"
  },
  alerts: {
    submitSuccess: "Trabalho criado com sucesso!",
    submitFail: "Falha ao criar trabalho. Por favor, tente novamente."
  }
};
const ID: JobWizardCopy = {
  nav: {
    step3: "Schedule",
    step1: "Definisi pekerjaan",
    step2: "Lokasi dan kontak",
    step4: "Persyaratan, keterampilan & bahasa",
    step5: "Sertifikat & dokumen",
    step6: "Persyaratan pakaian",
    step7: "Pemilihan staf",
    step8: "Tinjau dan konfirmasi"
  },
  common: {
    back: "Kembali",
    next: "Berikutnya",
    edit: "Sunting",
    notSet: "Tidak disetel",
    selectContract: "Select contract type",
    add: "Tambahkan",
    custom: "Custom",
    none: "Tidak ada",
    loading: "Memuat...",
    fixErrorsTitle: "Harap perbaiki hal berikut sebelum melanjutkan:",
    selectIndustry: "Pilih industri",
    selectIndustryFirst: "Pilih industri terlebih dahulu",
    selectRole: "Pilih peran",
    certificationNeeded: "Sertifikasi diperlukan",
    required: "Wajib"
  },
  step1: {
    jobTitle: "Job title",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements...",
    title: "Definisi pekerjaan",
    subtitle: "Tentukan informasi dasar tentang lowongan pekerjaan Anda.",
    jobIndustry: "Industri pekerjaan"
  },
  step3: {
    title: "Schedule",
    startDate: "Start date",
    endDate: "End date",
    wagePlaceholder: "Amount",
    days: {
      sun: "Matahari",
      mon: "Senin",
      tue: "Selasa",
      wed: "Rabu",
      thu: "Kam",
      fri: "Jumat",
      sat: "Sabtu"
    },
    subtitle: "Tentukan kapan dan berapa lama pekerjaan akan dilakukan.",
    recurringSchedule: "Jadwal berulang",
    scheduleName: "Nama jadwal (opsional)",
    scheduleNamePlaceholder: "mis. Shift pagi mingguan",
    shiftDays: "Pergeseran hari",
    dates: "Tanggal",
    startTime: "Waktu mulai",
    endTime: "Waktu berakhir",
    unpaidBreak: "Total istirahat yang belum dibayar",
    preferSamePros: "Pilih profesional yang sama jika memungkinkan",
    whenUnavailable: "Ketika pemain profesional pilihan tidak tersedia",
    whenUnavailableDifferent: "Tugaskan profesional yang berbeda",
    whenUnavailableUnfilled: "Biarkan shift tidak terisi",
    employeesNeeded: "Dibutuhkan karyawan",
    employeesPlaceholder: "Jumlah pekerja",
    wageAmount: "Jumlah upah",
    tipPercent: "Tip (opsional) % dari dasar",
    tipPercentPlaceholder: "mis. 10, 15, 20",
    tipFixed: "Tip (opsional) jumlah tetap",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Istirahat yang diharapkan:",
    expectedBreaksNone: "Tidak ada",
    breakNoBreak: "Tidak ada istirahat",
    dateAndTimes: "Tanggal & waktu",
    addDates: "Tambahkan tanggal",
    wageHourly: "Setiap jam",
    wageDaily: "Setiap hari"
  },
  step4: {
    requiredSkills: "Required skills",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    additionalInstructions: "Additional instructions",
    experienceOptions: {
      1: {
        label: "3 months",
        value: "3m"
      },
      2: {
        label: "6 months",
        value: "6m"
      },
      3: {
        label: "1 year",
        value: "1 tahun"
      },
      4: {
        label: "2 years",
        value: "2 tahun"
      },
      5: {
        label: "3 years",
        value: "3 tahun"
      },
      7: {
        label: "5 years",
        value: "5 tahun"
      },
      8: {
        label: "Custom",
        value: "adat"
      },
      0: {
        value: "tidak ada",
        label: "Tidak ada pengalaman"
      },
      6: {
        value: "4 tahun",
        label: "4 tahun"
      }
    },
    expertiseColumn: "Expertise level",
    title: "Persyaratan, keterampilan & bahasa",
    subtitle: "Tentukan keterampilan, pengalaman, dan bahasa apa yang diperlukan untuk pekerjaan ini.",
    requiredSkillsHint: "Disarankan untuk peran pekerjaan yang Anda pilih pada langkah 1. Anda dapat menambahkan keahlian Anda sendiri.",
    selectRoleFirst: "Pilih peran pekerjaan pada Langkah 1 untuk melihat keterampilan yang tersedia untuk peran ini.",
    skillsLoadWarning: "Keterampilan tidak dapat dimuat dari server. Coba lagi atau tambahkan keterampilan secara manual di bawah.",
    chooseSkills: "Pilih keterampilan (pilih banyak)",
    skillsSelected: "{count} keterampilan dipilih",
    searchSkills: "Keterampilan pencarian...",
    noSkillsMatch: "Tidak ada keahlian yang cocok dengan pencarian Anda.",
    addOwnSkill: "Tambahkan keahlian Anda sendiri",
    skillNamePlaceholder: "Ketik nama keahlian...",
    languages: "Bahasa",
    languagesHint: "Pekerja bahasa harus berbicara dalam pekerjaan ini.",
    jobDutiesPlaceholder: "Tuliskan tugas dan tanggung jawab spesifik...",
    additionalInstructionsPlaceholder: "Instruksi tambahan apa pun untuk pekerja...",
    expertiseOptions: {
      0: {
        value: "jabatan yang sama",
        label: "Bekerja sebelumnya dengan jabatan yang sama"
      },
      1: {
        value: "peran serupa",
        label: "Bekerja dalam peran serupa"
      },
      2: {
        value: "dilatih secara formal",
        label: "Dilatih secara formal"
      },
      3: {
        value: "beberapa pengalaman",
        label: "Beberapa pengalaman"
      },
      4: {
        value: "tanpa pengalaman",
        label: "Tidak ada pengalaman / Mau belajar"
      }
    },
    skillColumn: "Keterampilan",
    experienceColumn: "Pengalaman",
    months: "bulan",
    years: "tahun",
    certificationRequired: "(Diperlukan sertifikasi)",
    loadingSkills: "Memuat keterampilan..."
  },
  step5: {
    certificates: "Sertifikat",
    documents: "Required documents",
    drivingLicence: "Driving licence",
    title: "Sertifikat & dokumen",
    subtitle: "Pilih sertifikat dan dokumen yang diperlukan untuk pekerjaan ini.",
    certificatesHint: "Pembuktian atau pelatihan mungkin diperlukan bagi pekerja sebelum memulai.",
    noCertificates: "Tidak ada sertifikat",
    documentsHint: "Identitas, izin kerja, dan dokumen lainnya.",
    noDocuments: "Tidak ada dokumen",
    drivingLicenceHint: "Hanya jika pekerjaan memerlukan kendaraan.",
    noDrivingLicence: "Tidak diperlukan SIM",
    education: "Pendidikan",
    departments: "Departemen",
    references: "Referensi diperlukan",
    howManyReferences: "Berapa banyak referensi",
    chooseCertificates: "Pilih sertifikat (pilih banyak)",
    chooseDocuments: "Pilih dokumen (pilih banyak)",
    chooseLicence: "Pilih jenis surat izin mengemudi (multi-pilih)",
    chooseEducation: "Pilih tingkat pendidikan",
    chooseDepartments: "Pilih departemen",
    selectedCount: "{hitungan} dipilih",
    selectRoleHint: "Pilih peran pekerjaan pada Langkah 1 untuk memuat sertifikat.",
    certificateNamePlaceholder: "Nama sertifikat",
    documentNamePlaceholder: "Nama dokumen",
    departmentNamePlaceholder: "Nama departemen",
    selectRoleDocsHint: "Pilih peran pekerjaan pada Langkah 1 untuk melihat dokumen.",
    customRequired: "Wajib",
    certificatesLoadFail: "Gagal memuat sertifikat. Periksa apakah Anda sudah masuk dan API tersedia.",
    noCertificatesForRole: "Tidak ada sertifikat yang dikembalikan untuk peran pekerjaan ini. Anda dapat menambahkan sertifikat khusus di bawah.",
    documentsLoadFail: "Gagal memuat dokumen. Periksa apakah Anda sudah masuk dan API tersedia.",
    noDocumentsForRole: "Tidak ada dokumen yang dikembalikan untuk peran pekerjaan ini."
  },
  step8: {
    sections: {
      location: "Location",
      jobDefinition: "Definisi pekerjaan",
      schedule: "Jadwal & posisi",
      requirements: "Persyaratan",
      certificates: "Sertifikat & dokumen",
      dress: "Persyaratan pakaian",
      staff: "Pemilihan staf"
    },
    labels: {
      title: "Judul",
      description: "Deskripsi",
      location: "Location",
      address: "Alamat",
      type: "Jenis",
      recurring: "Berulang",
      days: "hari",
      wage: "Wage",
      skills: "Keterampilan",
      contact: "Kontak",
      range: "Rentang",
      dates: "Tanggal",
      time: "Waktu",
      break: "Istirahat",
      employees: "Dibutuhkan karyawan",
      languages: "Bahasa",
      selected: "{jumlah} dipilih",
      certRequired: "sertifikat. diperlukan"
    },
    title: "Tinjau & konfirmasi",
    subtitle: "Tinjau semua detail sebelum mengonfirmasi postingan pekerjaan Anda.",
    submit: "Konfirmasi pekerjaan",
    submitting: "Membuat..."
  },
  validation: {
    step7: {
      staffSelectionType: "Please select a staff selection method"
    },
    step1: {
      title: "Judul pekerjaan wajib diisi",
      selectedIndustryId: "Silakan pilih industri",
      selectedRoleId: "Silakan pilih peran pekerjaan",
      description: "Deskripsi pekerjaan diperlukan",
      selectedContractTypeId: "Silakan pilih jenis kontrak"
    },
    step2: {
      selectedAddressId: "Silakan pilih atau tambahkan lokasi",
      workLocationName: "Nama lokasi kerja wajib diisi",
      workLocationStreet: "Alamat jalan wajib diisi",
      selectedContactIds: "Silakan pilih setidaknya satu kontak di lokasi"
    },
    step3: {
      recurringStartDate: "Tanggal mulai wajib diisi",
      recurringEndDate: "Tanggal akhir wajib diisi",
      recurringEndBeforeStart: "Tanggal akhir harus pada atau setelah tanggal mulai",
      shiftDays: "Pilih setidaknya satu hari shift",
      selectedDates: "Silakan pilih setidaknya satu tanggal",
      scheduleStartTime: "Waktu mulai diperlukan",
      scheduleEndTime: "Waktu berakhir diperlukan",
      scheduleEndBeforeStart: "Waktu berakhir harus setelah waktu mulai",
      totalUnpaidBreak: "Silakan pilih durasi istirahat",
      employeesNeeded: "Jumlah karyawan yang dibutuhkan (min 1)",
      wageAmount: "Jumlah upah diperlukan"
    },
    step4: {
      selectedLanguages: "Harap tambahkan setidaknya satu bahasa"
    },
    step6: {
      selectedDressType: "Silakan pilih kode berpakaian"
    }
  },
  shell: {
    kicker: "Buat pekerjaan",
    title: "Buat Pekerjaan",
    subtitle: "Wizard langkah demi langkah",
    stepLabel: "Langkah",
    exit: "Keluar",
    helpTitle: "Bagaimana cara memesannya?",
    helpBody: "Pelajari cara membuat pemesanan dengan langkah-langkah yang mudah diikuti.",
    watchTutorial: "Tonton tutorialnya",
    supportTitle: "Ada pertanyaan mengenai pemesanan?",
    contactSupport: "Hubungi dukungan",
    chatNow: "Ngobrol sekarang",
    or: "atau"
  },
  step2: {
    title: "Lokasi & kontak",
    subtitle: "Tetapkan lokasi kerja dan informasi kontak di tempat.",
    selectWorkLocation: "Pilih lokasi kerja",
    selectLocation: "Pilih lokasi",
    selectedLocation: "Lokasi yang dipilih",
    locationNotes: "Catatan lokasi / petunjuk arah",
    locationNotesPlaceholder: "Tambahkan petunjuk arah yang jelas atau catatan penting tentang lokasi...",
    entrance: "Pintu masuk",
    useBackDoor: "Gunakan pintu masuk belakang",
    useFrontDoor: "Gunakan pintu masuk depan",
    meals: "Makanan",
    freeBreakfast: "Sarapan gratis",
    freeLunch: "Makan siang gratis",
    freeDinner: "Makan malam gratis",
    onsiteContacts: "Kontak di lokasi",
    selectContacts: "Pilih kontak...",
    selectedContacts: "dipilih",
    contactsSelected: "{count} kontak dipilih",
    onsiteContact: "Kontak di lokasi"
  },
  alerts: {
    submitSuccess: "Pekerjaan berhasil dibuat!",
    submitFail: "Gagal menciptakan lapangan kerja. Silakan coba lagi."
  }
};
const UR: JobWizardCopy = {
  nav: {
    step3: "شیڈول",
    step1: "ملازمت کی تعریف",
    step2: "مقام اور رابطہ",
    step4: "تقاضے، ہنر اور زبان",
    step5: "سرٹیفکیٹس اور دستاویزات",
    step6: "لباس کی ضروریات",
    step7: "اسٹاف کا انتخاب",
    step8: "جائزہ لیں اور تصدیق کریں۔"
  },
  common: {
    back: "پیچھے",
    next: "اگلا",
    edit: "ترمیم کریں۔",
    notSet: "سیٹ نہیں ہے۔",
    selectContract: "معاہدے کی قسم منتخب کریں۔",
    add: "شامل کریں۔",
    custom: "حسب ضرورت",
    none: "کوئی نہیں۔",
    loading: "لوڈ ہو رہا ہے...",
    fixErrorsTitle: "براہ کرم جاری رکھنے سے پہلے درج ذیل کو ٹھیک کریں:",
    selectIndustry: "ایک صنعت منتخب کریں۔",
    selectIndustryFirst: "سب سے پہلے ایک صنعت منتخب کریں۔",
    selectRole: "ایک کردار منتخب کریں۔",
    certificationNeeded: "سرٹیفیکیشن درکار ہے۔",
    required: "درکار ہے۔"
  },
  step1: {
    jobTitle: "ملازمت کا عنوان",
    jobRole: "ملازمت کا کردار",
    jobDescription: "ملازمت کی تفصیل",
    contractType: "معاہدے کی قسم",
    titlePlaceholder: "e.g. سیلز ایسوسی ایٹ 80-100%",
    descriptionPlaceholder: "کردار، ذمہ داریوں اور تقاضوں کی وضاحت کریں...",
    title: "ملازمت کی تعریف",
    subtitle: "اپنی جاب پوسٹنگ کے بارے میں بنیادی معلومات کی وضاحت کریں۔",
    jobIndustry: "ملازمت کی صنعت"
  },
  step3: {
    title: "شیڈول",
    startDate: "آغاز کی تاریخ",
    endDate: "اختتام کی تاریخ",
    wagePlaceholder: "Amount",
    days: {
      sun: "سورج",
      mon: "پیر",
      tue: "منگل",
      wed: "بدھ",
      thu: "جمعرات",
      fri: "جمعہ",
      sat: "سات"
    },
    subtitle: "وضاحت کریں کہ کام کب اور کب تک ہوگا۔",
    recurringSchedule: "بار بار چلنے والا شیڈول",
    scheduleName: "شیڈول کا نام (اختیاری)",
    scheduleNamePlaceholder: "e.g. ہفتہ وار صبح کی شفٹ",
    shiftDays: "شفٹ دن",
    dates: "تاریخیں۔",
    startTime: "آغاز کا وقت",
    endTime: "اختتامی وقت",
    unpaidBreak: "کل بلا معاوضہ وقفہ",
    preferSamePros: "جب ممکن ہو اسی پیشہ ور افراد کو ترجیح دیں۔",
    whenUnavailable: "جب ترجیحی پیشہ دستیاب نہ ہوں۔",
    whenUnavailableDifferent: "مختلف پیشہ ور افراد کو تفویض کریں۔",
    whenUnavailableUnfilled: "شفٹ کو خالی چھوڑ دیں۔",
    employeesNeeded: "ملازمین کی ضرورت ہے۔",
    employeesPlaceholder: "کارکنوں کی تعداد",
    wageAmount: "اجرت کی رقم",
    tipPercent: "ٹپ (اختیاری) % بیس",
    tipPercentPlaceholder: "e.g. 10، 15، 20",
    tipFixed: "ٹپ (اختیاری) مقررہ رقم",
    tipFixedPlaceholder: "0",
    expectedBreaks: "متوقع وقفے:",
    expectedBreaksNone: "کوئی نہیں۔",
    breakNoBreak: "کوئی وقفہ نہیں۔",
    dateAndTimes: "تاریخ اور اوقات",
    addDates: "تاریخیں شامل کریں۔",
    wageHourly: "فی گھنٹہ",
    wageDaily: "روزانہ"
  },
  step4: {
    requiredSkills: "مطلوبہ ہنر",
    selectLanguage: "زبان منتخب کریں۔",
    jobDuties: "ملازمت کے فرائض",
    additionalInstructions: "اضافی ہدایات",
    experienceOptions: {
      1: {
        label: "3 ماہ",
        value: "3m"
      },
      2: {
        label: "6 ماہ",
        value: "6m"
      },
      3: {
        label: "1 سال",
        value: "1 سال"
      },
      4: {
        label: "2 سال",
        value: "2 سال"
      },
      5: {
        label: "3 سال",
        value: "3 سال"
      },
      7: {
        label: "5 سال",
        value: "5 سال"
      },
      8: {
        label: "حسب ضرورت",
        value: "حسب ضرورت"
      },
      0: {
        value: "کوئی نہیں۔",
        label: "کوئی تجربہ نہیں۔"
      },
      6: {
        value: "4 سال",
        label: "4 سال"
      }
    },
    expertiseColumn: "مہارت کی سطح",
    title: "تقاضے، ہنر اور زبان",
    subtitle: "اس کام کے لیے کون سی مہارت، تجربہ، اور زبانیں درکار ہیں۔",
    requiredSkillsHint: "جو کام آپ نے مرحلہ 1 میں منتخب کیا ہے اس کے لیے تجویز کردہ۔ آپ اپنی مہارتیں شامل کر سکتے ہیں۔",
    selectRoleFirst: "اس کردار کے لیے دستیاب ہنر دیکھنے کے لیے مرحلہ 1 میں نوکری کا کردار منتخب کریں۔",
    skillsLoadWarning: "Skills کو سرور سے لوڈ نہیں کیا جا سکا۔ دوبارہ کوشش کریں یا نیچے دستی طور پر مہارتیں شامل کریں۔",
    chooseSkills: "مہارتوں کا انتخاب کریں (ملٹی سلیکٹ)",
    skillsSelected: "{count} مہارتیں منتخب کی گئیں۔",
    searchSkills: "تلاش کی مہارتیں...",
    noSkillsMatch: "کوئی مہارت آپ کی تلاش سے مماثل نہیں ہے۔",
    addOwnSkill: "اپنی اپنی مہارت شامل کریں۔",
    skillNamePlaceholder: "مہارت کا نام ٹائپ کریں...",
    languages: "زبانیں۔",
    languagesHint: "زبانوں کے کارکنوں کو اس کام پر بات کرنی چاہیے۔",
    jobDutiesPlaceholder: "مخصوص کاموں اور ذمہ داریوں کی فہرست بنائیں...",
    additionalInstructionsPlaceholder: "کارکنوں کے لیے کوئی اضافی ہدایات...",
    expertiseOptions: {
      0: {
        value: "ایک جیسی نوکری کا عنوان",
        label: "اسی نوکری کے عنوان کے ساتھ پہلے کام کیا۔"
      },
      1: {
        value: "ملتے جلتے کردار",
        label: "ملتے جلتے کردار میں کام کیا۔"
      },
      2: {
        value: "رسمی طور پر تربیت یافتہ",
        label: "رسمی طور پر تربیت یافتہ"
      },
      3: {
        value: "کچھ تجربہ",
        label: "کچھ تجربہ"
      },
      4: {
        value: "کوئی تجربہ نہیں۔",
        label: "کوئی تجربہ نہیں / سیکھنے کو تیار نہیں۔"
      }
    },
    skillColumn: "ہنر",
    experienceColumn: "تجربہ",
    months: "ماہ",
    years: "سال",
    certificationRequired: "(سرٹیفیکیشن درکار ہے)",
    loadingSkills: "لوڈنگ کی مہارتیں..."
  },
  step5: {
    certificates: "سرٹیفکیٹس",
    documents: "مطلوبہ دستاویزات",
    drivingLicence: "Driving licence",
    title: "سرٹیفکیٹس اور دستاویزات",
    subtitle: "اس نوکری کے لیے مطلوبہ سرٹیفکیٹ اور دستاویزات منتخب کریں۔",
    certificatesHint: "ثبوت یا تربیتی کارکنوں کو شروع کرنے سے پہلے ضرورت ہو سکتی ہے۔",
    noCertificates: "کوئی سرٹیفکیٹ نہیں۔",
    documentsHint: "شناخت، ورک پرمٹ، اور دیگر کاغذی کارروائی۔",
    noDocuments: "کوئی دستاویزات نہیں۔",
    drivingLicenceHint: "صرف اس صورت میں جب نوکری کے لیے گاڑی کی ضرورت ہو۔",
    noDrivingLicence: "ڈرائیونگ لائسنس کی ضرورت نہیں ہے۔",
    education: "تعلیم",
    departments: "محکمے",
    references: "حوالہ جات درکار ہیں۔",
    howManyReferences: "کتنے حوالہ جات",
    chooseCertificates: "سرٹیفکیٹس کا انتخاب کریں (ملٹی سلیکٹ)",
    chooseDocuments: "دستاویزات کا انتخاب کریں (ملٹی سلیکٹ)",
    chooseLicence: "ڈرائیونگ لائسنس کی اقسام کا انتخاب کریں (ملٹی سلیکٹ)",
    chooseEducation: "تعلیمی سطحوں کا انتخاب کریں۔",
    chooseDepartments: "محکموں کا انتخاب کریں۔",
    selectedCount: "{count} کو منتخب کیا گیا۔",
    selectRoleHint: "سرٹیفکیٹس لوڈ کرنے کے لیے مرحلہ 1 میں نوکری کا کردار منتخب کریں۔",
    certificateNamePlaceholder: "سرٹیفکیٹ کا نام",
    documentNamePlaceholder: "دستاویز کا نام",
    departmentNamePlaceholder: "ڈیپارٹمنٹ کا نام",
    selectRoleDocsHint: "دستاویزات دیکھنے کے لیے مرحلہ 1 میں ملازمت کا کردار منتخب کریں۔",
    customRequired: "درکار ہے۔",
    certificatesLoadFail: "سرٹیفکیٹس لوڈ کرنے میں ناکام۔ چیک کریں کہ آپ سائن ان ہیں اور API دستیاب ہے۔",
    noCertificatesForRole: "اس ملازمت کے کردار کے لیے کوئی سرٹیفکیٹ واپس نہیں کیا گیا۔ آپ ذیل میں حسب ضرورت سرٹیفکیٹ شامل کر سکتے ہیں۔",
    documentsLoadFail: "دستاویزات لوڈ کرنے میں ناکام۔ چیک کریں کہ آپ سائن ان ہیں اور API دستیاب ہے۔",
    noDocumentsForRole: "اس ملازمت کے کردار کے لیے کوئی دستاویزات واپس نہیں کی گئیں۔"
  },
  step8: {
    sections: {
      location: "مقام",
      jobDefinition: "ملازمت کی تعریف",
      schedule: "شیڈول اور پوزیشنز",
      requirements: "تقاضے",
      certificates: "سرٹیفکیٹس اور دستاویزات",
      dress: "لباس کی ضروریات",
      staff: "اسٹاف کا انتخاب"
    },
    labels: {
      title: "عنوان",
      description: "تفصیل",
      location: "مقام",
      address: "پتہ",
      type: "قسم",
      recurring: "بار بار چلنے والا",
      days: "دن",
      wage: "اجرت",
      skills: "ہنر",
      contact: "رابطہ کریں۔",
      range: "رینج",
      dates: "تاریخیں۔",
      time: "وقت",
      break: "بریک",
      employees: "ملازمین کی ضرورت ہے۔",
      languages: "زبانیں۔",
      selected: "{count} کو منتخب کیا گیا۔",
      certRequired: "سرٹیفکیٹ۔ کی ضرورت ہے"
    },
    title: "جائزہ لیں اور تصدیق کریں۔",
    subtitle: "اپنی جاب پوسٹنگ کی تصدیق کرنے سے پہلے تمام تفصیلات کا جائزہ لیں۔",
    submit: "نوکری کی تصدیق کریں۔",
    submitting: "تخلیق ہو رہا ہے..."
  },
  validation: {
    step7: {
      staffSelectionType: "براہ کرم عملے کے انتخاب کا طریقہ منتخب کریں۔"
    },
    step1: {
      title: "ملازمت کا عنوان درکار ہے۔",
      selectedIndustryId: "براہ کرم ایک صنعت منتخب کریں۔",
      selectedRoleId: "براہ کرم نوکری کا کردار منتخب کریں۔",
      description: "ملازمت کی تفصیل درکار ہے۔",
      selectedContractTypeId: "براہ کرم معاہدہ کی قسم منتخب کریں۔"
    },
    step2: {
      selectedAddressId: "براہ کرم ایک مقام منتخب کریں یا شامل کریں۔",
      workLocationName: "کام کے مقام کا نام درکار ہے۔",
      workLocationStreet: "گلی کا پتہ درکار ہے۔",
      selectedContactIds: "براہ کرم کم از کم ایک آن سائٹ رابطہ منتخب کریں۔"
    },
    step3: {
      recurringStartDate: "آغاز کی تاریخ درکار ہے۔",
      recurringEndDate: "اختتام کی تاریخ درکار ہے۔",
      recurringEndBeforeStart: "اختتام کی تاریخ آغاز کی تاریخ پر یا اس کے بعد ہونی چاہیے۔",
      shiftDays: "کم از کم ایک شفٹ دن منتخب کریں۔",
      selectedDates: "براہ کرم کم از کم ایک تاریخ منتخب کریں۔",
      scheduleStartTime: "آغاز کا وقت درکار ہے۔",
      scheduleEndTime: "اختتامی وقت درکار ہے۔",
      scheduleEndBeforeStart: "اختتامی وقت آغاز کے وقت کے بعد ہونا چاہیے۔",
      totalUnpaidBreak: "براہ کرم وقفے کا دورانیہ منتخب کریں۔",
      employeesNeeded: "ملازمین کی تعداد درکار ہے (کم سے کم 1)",
      wageAmount: "اجرت کی رقم درکار ہے۔"
    },
    step4: {
      selectedLanguages: "براہ کرم کم از کم ایک زبان شامل کریں۔"
    },
    step6: {
      selectedDressType: "براہ کرم ڈریس کوڈ منتخب کریں۔"
    }
  },
  shell: {
    kicker: "جاب بنائیں",
    title: "جاب بنائیں",
    subtitle: "مرحلہ وار وزرڈ",
    stepLabel: "مرحلہ",
    exit: "باہر نکلیں۔",
    helpTitle: "بکنگ کیسے کریں؟",
    helpBody: "بکنگ بنانے کا طریقہ سیکھیں جس کی پیروی کرنے میں آسان مراحل ہیں۔",
    watchTutorial: "ٹیوٹوریل دیکھیں",
    supportTitle: "بکنگ کے بارے میں سوالات؟",
    contactSupport: "سپورٹ سے رابطہ کریں۔",
    chatNow: "ابھی چیٹ کریں۔",
    or: "یا"
  },
  step2: {
    title: "مقام اور رابطہ",
    subtitle: "کام کی جگہ اور آن سائٹ رابطے کی معلومات سیٹ کریں۔",
    selectWorkLocation: "کام کا مقام منتخب کریں۔",
    selectLocation: "ایک مقام منتخب کریں۔",
    selectedLocation: "منتخب مقام",
    locationNotes: "مقام کے نوٹس / ہدایات",
    locationNotesPlaceholder: "مقام کے بارے میں واضح ہدایات یا اہم نوٹ شامل کریں...",
    entrance: "داخلہ",
    useBackDoor: "پچھلے دروازے کے داخلی دروازے کا استعمال کریں۔",
    useFrontDoor: "سامنے کے دروازے کے داخلی دروازے کا استعمال کریں۔",
    meals: "کھانا",
    freeBreakfast: "مفت ناشتہ",
    freeLunch: "مفت لنچ",
    freeDinner: "مفت ڈنر",
    onsiteContacts: "آن سائٹ رابطے",
    selectContacts: "رابطے منتخب کریں...",
    selectedContacts: "منتخب",
    contactsSelected: "{count} رابطے منتخب کیے گئے۔",
    onsiteContact: "آن سائٹ رابطہ"
  },
  alerts: {
    submitSuccess: "ملازمت کامیابی کے ساتھ بن گئی!",
    submitFail: "جاب بنانے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔"
  }
};
const RU: JobWizardCopy = {
  nav: {
    step3: "Расписание",
    step1: "Определение должности",
    step2: "Местоположение и контакты",
    step4: "Требования, навыки и язык",
    step5: "Сертификаты и документы",
    step6: "Требования к одежде",
    step7: "Подбор персонала",
    step8: "Проверьте и подтвердите"
  },
  common: {
    back: "Назад",
    next: "Следующий",
    edit: "Редактировать",
    notSet: "Не установлено",
    selectContract: "Выберите тип контракта",
    add: "Добавить",
    custom: "Пользовательский",
    none: "Нет",
    loading: "Загрузка...",
    fixErrorsTitle: "Прежде чем продолжить, исправьте следующее:",
    selectIndustry: "Выберите отрасль",
    selectIndustryFirst: "Сначала выберите отрасль",
    selectRole: "Выберите роль",
    certificationNeeded: "Необходима сертификация",
    required: "Обязательно"
  },
  step1: {
    jobTitle: "Должность",
    jobRole: "Должность",
    jobDescription: "Описание вакансии",
    contractType: "Тип контракта",
    titlePlaceholder: "напр. Продавец-консультант 80-100%",
    descriptionPlaceholder: "Опишите роль, обязанности и требования...",
    title: "Определение должности",
    subtitle: "Определите основную информацию о вашей публикации о вакансии.",
    jobIndustry: "Сфера труда"
  },
  step3: {
    title: "Расписание",
    startDate: "Дата начала",
    endDate: "Дата окончания",
    wagePlaceholder: "Amount",
    days: {
      sun: "Солнце",
      mon: "Пн.",
      tue: "Вт",
      wed: "ср.",
      thu: "Чт",
      fri: "Пт",
      sat: "Суббота"
    },
    subtitle: "Определите, когда и как долго будет проходить работа.",
    recurringSchedule: "Периодический график",
    scheduleName: "Название расписания (необязательно)",
    scheduleNamePlaceholder: "напр. Еженедельная утренняя смена",
    shiftDays: "сменные дни",
    dates: "Даты",
    startTime: "Время начала",
    endTime: "Время окончания",
    unpaidBreak: "Полный неоплачиваемый отпуск",
    preferSamePros: "По возможности отдавайте предпочтение одним и тем же профессионалам",
    whenUnavailable: "Когда предпочтительные профессионалы недоступны",
    whenUnavailableDifferent: "Назначайте разных специалистов",
    whenUnavailableUnfilled: "Оставить смену незаполненной",
    employeesNeeded: "Требуются сотрудники",
    employeesPlaceholder: "Количество работников",
    wageAmount: "Размер заработной платы",
    tipPercent: "Совет (необязательно) % от базовой суммы",
    tipPercentPlaceholder: "напр. 10, 15, 20",
    tipFixed: "Чаевые (по желанию) фиксированная сумма.",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Ожидаемые перерывы:",
    expectedBreaksNone: "Нет",
    breakNoBreak: "Без перерыва",
    dateAndTimes: "Дата и время",
    addDates: "Добавить даты",
    wageHourly: "Ежечасно",
    wageDaily: "Ежедневно"
  },
  step4: {
    requiredSkills: "Необходимые навыки",
    selectLanguage: "Выберите язык",
    jobDuties: "Должностные обязанности",
    additionalInstructions: "Дополнительные инструкции",
    experienceOptions: {
      1: {
        label: "3 месяца",
        value: "3м"
      },
      2: {
        label: "6 месяцев",
        value: "6м"
      },
      3: {
        label: "1 год",
        value: "1 год"
      },
      4: {
        label: "2 года",
        value: "2 года"
      },
      5: {
        label: "3 года",
        value: "3 года"
      },
      7: {
        label: "5 лет",
        value: "5лет"
      },
      8: {
        label: "Пользовательский",
        value: "на заказ"
      },
      0: {
        value: "нет",
        label: "Нет опыта"
      },
      6: {
        value: "4 года",
        label: "4 года"
      }
    },
    expertiseColumn: "Уровень экспертности",
    title: "Требования, навыки и язык",
    subtitle: "Укажите, какие навыки, опыт и языки необходимы для этой работы.",
    requiredSkillsHint: "Рекомендуется для должности, которую вы выбрали на шаге 1. Вы можете добавить свои собственные навыки.",
    selectRoleFirst: "Выберите должность на шаге 1, чтобы просмотреть доступные навыки для этой роли.",
    skillsLoadWarning: "Не удалось загрузить навыки с сервера. Попробуйте еще раз или добавьте навыки вручную ниже.",
    chooseSkills: "Выбор навыков (множественный выбор)",
    skillsSelected: "{count} навыков выбрано",
    searchSkills: "Навыки поиска...",
    noSkillsMatch: "Нет навыков, соответствующих вашему запросу.",
    addOwnSkill: "Добавь свой навык",
    skillNamePlaceholder: "Введите название навыка...",
    languages: "Языки",
    languagesHint: "На этой работе работники должны говорить на разных языках.",
    jobDutiesPlaceholder: "Перечислите конкретные задачи и обязанности...",
    additionalInstructionsPlaceholder: "Любые дополнительные инструкции для работников...",
    expertiseOptions: {
      0: {
        value: "та же должность",
        label: "Работал ранее на той же должности"
      },
      1: {
        value: "похожая роль",
        label: "Работал на аналогичной должности"
      },
      2: {
        value: "формально обученный",
        label: "Официально обученный"
      },
      3: {
        value: "некоторый опыт",
        label: "Некоторый опыт"
      },
      4: {
        value: "без опыта",
        label: "Без опыта/Желание учиться"
      }
    },
    skillColumn: "Навык",
    experienceColumn: "Опыт",
    months: "месяцев",
    years: "лет",
    certificationRequired: "(Требуется сертификация)",
    loadingSkills: "Навыки загрузки..."
  },
  step5: {
    certificates: "Сертификаты",
    documents: "Необходимые документы",
    drivingLicence: "Driving licence",
    title: "Сертификаты и документы",
    subtitle: "Выберите необходимые сертификаты и документы для этой работы.",
    certificatesHint: "Перед началом работы работникам может потребоваться проверка или обучение.",
    noCertificates: "Нет сертификатов",
    documentsHint: "Удостоверение личности, разрешение на работу и другие документы.",
    noDocuments: "Нет документов",
    drivingLicenceHint: "Только если для работы требуется транспортное средство.",
    noDrivingLicence: "Не нужны водительские права",
    education: "Образование",
    departments: "Отделы",
    references: "Необходимы рекомендации",
    howManyReferences: "Сколько ссылок",
    chooseCertificates: "Выбор сертификатов (множественный выбор)",
    chooseDocuments: "Выбор документов (множественный выбор)",
    chooseLicence: "Выберите типы водительских прав (множественный выбор)",
    chooseEducation: "Выберите уровень образования",
    chooseDepartments: "Выберите отделы",
    selectedCount: "{количество} выбрано",
    selectRoleHint: "Выберите должность на шаге 1, чтобы загрузить сертификаты.",
    certificateNamePlaceholder: "Название сертификата",
    documentNamePlaceholder: "Название документа",
    departmentNamePlaceholder: "Название отдела",
    selectRoleDocsHint: "Выберите должность на шаге 1, чтобы просмотреть документы.",
    customRequired: "Обязательно",
    certificatesLoadFail: "Не удалось загрузить сертификаты. Убедитесь, что вы вошли в систему и API доступен.",
    noCertificatesForRole: "Для этой должности сертификаты не возвращены. Вы можете добавить собственный сертификат ниже.",
    documentsLoadFail: "Не удалось загрузить документы. Убедитесь, что вы вошли в систему и API доступен.",
    noDocumentsForRole: "Нет документов по данной должности."
  },
  step8: {
    sections: {
      location: "Местоположение",
      jobDefinition: "Определение должности",
      schedule: "Расписание и позиции",
      requirements: "Требования",
      certificates: "Сертификаты и документы",
      dress: "Требования к одежде",
      staff: "Подбор персонала"
    },
    labels: {
      title: "Название",
      description: "Описание",
      location: "Местоположение",
      address: "Адрес",
      type: "Тип",
      recurring: "Повторяющийся",
      days: "Дни",
      wage: "Заработная плата",
      skills: "Навыки",
      contact: "Контакт",
      range: "Диапазон",
      dates: "Даты",
      time: "Время",
      break: "Перерыв",
      employees: "Требуются сотрудники",
      languages: "Языки",
      selected: "{количество} выбрано",
      certRequired: "сертификат. требуется"
    },
    title: "Просмотр и подтверждение",
    subtitle: "Проверьте все детали, прежде чем подтверждать объявление о вакансии.",
    submit: "Подтвердить работу",
    submitting: "Создание..."
  },
  validation: {
    step7: {
      staffSelectionType: "Пожалуйста, выберите метод подбора персонала"
    },
    step1: {
      title: "Укажите название должности.",
      selectedIndustryId: "Пожалуйста, выберите отрасль",
      selectedRoleId: "Пожалуйста, выберите должность",
      description: "Обязательно должно быть описана должность.",
      selectedContractTypeId: "Пожалуйста, выберите тип контракта."
    },
    step2: {
      selectedAddressId: "Пожалуйста, выберите или добавьте местоположение.",
      workLocationName: "Укажите название места работы.",
      workLocationStreet: "Укажите адрес.",
      selectedContactIds: "Пожалуйста, выберите хотя бы один контакт на месте."
    },
    step3: {
      recurringStartDate: "Укажите дату начала.",
      recurringEndDate: "Укажите дату окончания.",
      recurringEndBeforeStart: "Дата окончания должна быть не позже даты начала.",
      shiftDays: "Выберите хотя бы один день смены.",
      selectedDates: "Пожалуйста, выберите хотя бы одну дату.",
      scheduleStartTime: "Укажите время начала.",
      scheduleEndTime: "Укажите время окончания.",
      scheduleEndBeforeStart: "Время окончания должно быть позже времени начала.",
      totalUnpaidBreak: "Пожалуйста, выберите продолжительность перерыва.",
      employeesNeeded: "Необходимое количество сотрудников (мин 1)",
      wageAmount: "Укажите сумму заработной платы"
    },
    step4: {
      selectedLanguages: "Пожалуйста, добавьте хотя бы один язык."
    },
    step6: {
      selectedDressType: "Пожалуйста, выберите дресс-код"
    }
  },
  shell: {
    kicker: "Создать работу",
    title: "Создать задание",
    subtitle: "Пошаговый мастер",
    stepLabel: "Шаг",
    exit: "Выход",
    helpTitle: "Как забронировать?",
    helpBody: "Узнайте, как создать бронирование, выполнив простые шаги.",
    watchTutorial: "Посмотреть руководство",
    supportTitle: "Вопросы по бронированию?",
    contactSupport: "Обратиться в службу поддержки",
    chatNow: "Общайтесь сейчас",
    or: "или"
  },
  step2: {
    title: "Местоположение и контакты",
    subtitle: "Укажите место работы и контактную информацию на месте.",
    selectWorkLocation: "Выберите место работы",
    selectLocation: "Выберите локацию",
    selectedLocation: "Выбранное место",
    locationNotes: "Примечания к местоположению / указания",
    locationNotesPlaceholder: "Добавьте четкие указания или важные примечания о местоположении...",
    entrance: "Вход",
    useBackDoor: "Используйте черный ход.",
    useFrontDoor: "Используйте вход через парадную дверь.",
    meals: "Питание",
    freeBreakfast: "Бесплатный завтрак",
    freeLunch: "Бесплатный обед",
    freeDinner: "Бесплатный ужин",
    onsiteContacts: "Контакты на месте",
    selectContacts: "Выберите контакты...",
    selectedContacts: "выбрано",
    contactsSelected: "{count} контакта(ов) выбрано",
    onsiteContact: "Контакт на месте"
  },
  alerts: {
    submitSuccess: "Работа успешно создана!",
    submitFail: "Не удалось создать задание. Пожалуйста, попробуйте еще раз."
  }
};
const DE: JobWizardCopy = {
  nav: {
    step3: "Zeitplan",
    step1: "Jobdefinition",
    step2: "Standort und Kontakt",
    step4: "Anforderungen, Fähigkeiten & Sprache",
    step5: "Zertifikate und Dokumente",
    step6: "Anforderungen an die Kleidung",
    step7: "Personalauswahl",
    step8: "Überprüfen und bestätigen"
  },
  common: {
    back: "Zurück",
    next: "Nächste",
    edit: "Bearbeiten",
    notSet: "Nicht eingestellt",
    selectContract: "Vertragstyp auswählen",
    add: "Hinzufügen",
    custom: "Benutzerdefiniert",
    none: "Keine",
    loading: "Laden...",
    fixErrorsTitle: "Bitte beheben Sie Folgendes, bevor Sie fortfahren:",
    selectIndustry: "Wählen Sie eine Branche aus",
    selectIndustryFirst: "Wählen Sie zunächst eine Branche aus",
    selectRole: "Wählen Sie eine Rolle aus",
    certificationNeeded: "Zertifizierung erforderlich",
    required: "Erforderlich"
  },
  step1: {
    jobTitle: "Berufsbezeichnung",
    jobRole: "Jobrolle",
    jobDescription: "Stellenbeschreibung",
    contractType: "Vertragstyp",
    titlePlaceholder: "z.B. Vertriebsmitarbeiter 80-100 %",
    descriptionPlaceholder: "Beschreiben Sie die Rolle, Verantwortlichkeiten und Anforderungen ...",
    title: "Jobdefinition",
    subtitle: "Definieren Sie die grundlegenden Informationen zu Ihrer Stellenausschreibung.",
    jobIndustry: "Arbeitsbranche"
  },
  step3: {
    title: "Zeitplan",
    startDate: "Startdatum",
    endDate: "Enddatum",
    wagePlaceholder: "Betrag",
    days: {
      sun: "Sonne",
      mon: "Mo",
      tue: "Di",
      wed: "Mi",
      thu: "Do",
      fri: "Fr",
      sat: "Sa"
    },
    subtitle: "Definieren Sie, wann und wie lange die Arbeiten stattfinden sollen.",
    recurringSchedule: "Wiederkehrender Zeitplan",
    scheduleName: "Zeitplanname (optional)",
    scheduleNamePlaceholder: "z.B. Wöchentliche Morgenschicht",
    shiftDays: "Schichttage",
    dates: "Termine",
    startTime: "Startzeit",
    endTime: "Endzeit",
    unpaidBreak: "Komplette unbezahlte Pause",
    preferSamePros: "Bevorzugen Sie nach Möglichkeit die gleichen Fachkräfte",
    whenUnavailable: "Wenn bevorzugte Profis nicht verfügbar sind",
    whenUnavailableDifferent: "Beauftragen Sie verschiedene Fachkräfte",
    whenUnavailableUnfilled: "Lassen Sie die Schicht unbesetzt",
    employeesNeeded: "Mitarbeiter gesucht",
    employeesPlaceholder: "Anzahl der Arbeiter",
    wageAmount: "Lohnbetrag",
    tipPercent: "Trinkgeld (optional) % der Basis",
    tipPercentPlaceholder: "z.B. 10, 15, 20",
    tipFixed: "Trinkgeld (optional), fester Betrag",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Erwartete Pausen:",
    expectedBreaksNone: "Keine",
    breakNoBreak: "Keine Pause",
    dateAndTimes: "Datum und Uhrzeit",
    addDates: "Daten hinzufügen",
    wageHourly: "Stündlich",
    wageDaily: "Täglich"
  },
  step4: {
    requiredSkills: "Erforderliche Fähigkeiten",
    selectLanguage: "Sprache auswählen",
    jobDuties: "Arbeitspflichten",
    additionalInstructions: "Zusätzliche Anweisungen",
    experienceOptions: {
      1: {
        label: "3 Monate",
        value: "3m"
      },
      2: {
        label: "6 Monate",
        value: "6m"
      },
      3: {
        label: "1 Jahr",
        value: "1 Jahr"
      },
      4: {
        label: "2 Jahre",
        value: "2 Jahre"
      },
      5: {
        label: "3 Jahre",
        value: "3Jahre"
      },
      7: {
        label: "5 Jahre",
        value: "5 Jahre"
      },
      8: {
        label: "Benutzerdefiniert",
        value: "Benutzerdefiniert"
      },
      0: {
        value: "keine",
        label: "Keine Erfahrung"
      },
      6: {
        value: "4 Jahre",
        label: "4 Jahre"
      }
    },
    expertiseColumn: "Expertise-Level",
    title: "Anforderungen, Fähigkeiten & Sprache",
    subtitle: "Geben Sie an, welche Fähigkeiten, Erfahrungen und Sprachen für diese Stelle erforderlich sind.",
    requiredSkillsHint: "Vorgeschlagen für die Jobrolle, die Sie in Schritt 1 ausgewählt haben. Sie können Ihre eigenen Fähigkeiten hinzufügen.",
    selectRoleFirst: "Wählen Sie in Schritt 1 eine Jobrolle aus, um die verfügbaren Fähigkeiten für diese Rolle anzuzeigen.",
    skillsLoadWarning: "Skills konnten nicht vom Server geladen werden. Versuchen Sie es noch einmal oder fügen Sie die Fertigkeiten unten manuell hinzu.",
    chooseSkills: "Fähigkeiten auswählen (Mehrfachauswahl)",
    skillsSelected: "{count} Fertigkeit(en) ausgewählt",
    searchSkills: "Suchfähigkeiten...",
    noSkillsMatch: "Keine Fähigkeiten entsprechen Ihrer Suche.",
    addOwnSkill: "Fügen Sie Ihre eigene Fähigkeit hinzu",
    skillNamePlaceholder: "Skill-Namen eingeben...",
    languages: "Sprachen",
    languagesHint: "Spracharbeiter müssen bei diesem Job sprechen.",
    jobDutiesPlaceholder: "Spezifische Aufgaben und Verantwortlichkeiten auflisten...",
    additionalInstructionsPlaceholder: "Alle zusätzlichen Anweisungen für Arbeitnehmer...",
    expertiseOptions: {
      0: {
        value: "gleiche Berufsbezeichnung",
        label: "Habe zuvor mit derselben Berufsbezeichnung gearbeitet"
      },
      1: {
        value: "ähnliche Rolle",
        label: "Habe in einer ähnlichen Funktion gearbeitet"
      },
      2: {
        value: "offiziell ausgebildet",
        label: "Formelle Ausbildung"
      },
      3: {
        value: "etwas Erfahrung",
        label: "Einige Erfahrung"
      },
      4: {
        value: "keine Erfahrung",
        label: "Keine Erfahrung / Lernbereitschaft"
      }
    },
    skillColumn: "Fähigkeit",
    experienceColumn: "Erfahrung",
    months: "Monate",
    years: "Jahre",
    certificationRequired: "(Zertifizierung erforderlich)",
    loadingSkills: "Fähigkeiten werden geladen..."
  },
  step5: {
    certificates: "Zertifikate",
    documents: "Erforderliche Dokumente",
    drivingLicence: "Führerschein",
    title: "Zertifikate und Dokumente",
    subtitle: "Wählen Sie die erforderlichen Zertifikate und Dokumente für diesen Job aus.",
    certificatesHint: "Vor Beginn sind möglicherweise Nachweise oder Schulungen erforderlich.",
    noCertificates: "Keine Zertifikate",
    documentsHint: "Identität, Arbeitserlaubnis und andere Unterlagen.",
    noDocuments: "Keine Dokumente",
    drivingLicenceHint: "Nur wenn für die Arbeit ein Fahrzeug erforderlich ist.",
    noDrivingLicence: "Kein Führerschein erforderlich",
    education: "Bildung",
    departments: "Abteilungen",
    references: "Referenzen erforderlich",
    howManyReferences: "Wie viele Referenzen",
    chooseCertificates: "Zertifikate auswählen (Mehrfachauswahl)",
    chooseDocuments: "Dokumente auswählen (Mehrfachauswahl)",
    chooseLicence: "Führerscheintypen auswählen (Mehrfachauswahl)",
    chooseEducation: "Wählen Sie das Bildungsniveau",
    chooseDepartments: "Abteilungen auswählen",
    selectedCount: "{count} ausgewählt",
    selectRoleHint: "Wählen Sie in Schritt 1 eine Jobrolle aus, um Zertifikate zu laden.",
    certificateNamePlaceholder: "Zertifikatsname",
    documentNamePlaceholder: "Dokumentname",
    departmentNamePlaceholder: "Abteilungsname",
    selectRoleDocsHint: "Wählen Sie in Schritt 1 eine Jobrolle aus, um Dokumente anzuzeigen.",
    customRequired: "Erforderlich",
    certificatesLoadFail: "Zertifikate konnten nicht geladen werden. Überprüfen Sie, ob Sie angemeldet sind und die API verfügbar ist.",
    noCertificatesForRole: "Für diese Jobrolle wurden keine Zertifikate zurückgegeben. Sie können unten ein benutzerdefiniertes Zertifikat hinzufügen.",
    documentsLoadFail: "Dokumente konnten nicht geladen werden. Überprüfen Sie, ob Sie angemeldet sind und die API verfügbar ist.",
    noDocumentsForRole: "Für diese Jobrolle wurden keine Dokumente zurückgegeben."
  },
  step8: {
    sections: {
      location: "Standort",
      jobDefinition: "Jobdefinition",
      schedule: "Zeitplan & Positionen",
      requirements: "Anforderungen",
      certificates: "Zertifikate und Dokumente",
      dress: "Anforderungen an die Kleidung",
      staff: "Personalauswahl"
    },
    labels: {
      title: "Titel",
      description: "Beschreibung",
      location: "Standort",
      address: "Adresse",
      type: "Typ",
      recurring: "Wiederkehrend",
      days: "Tage",
      wage: "Lohn",
      skills: "Fähigkeiten",
      contact: "Kontakt",
      range: "Bereich",
      dates: "Termine",
      time: "Zeit",
      break: "Pause",
      employees: "Mitarbeiter gesucht",
      languages: "Sprachen",
      selected: "{count} ausgewählt",
      certRequired: "zert. erforderlich"
    },
    title: "Überprüfen und bestätigen",
    subtitle: "Überprüfen Sie alle Details, bevor Sie Ihre Stellenausschreibung bestätigen.",
    submit: "Auftrag bestätigen",
    submitting: "Erstellen..."
  },
  validation: {
    step7: {
      staffSelectionType: "Bitte wählen Sie eine Personalauswahlmethode"
    },
    step1: {
      title: "Berufsbezeichnung ist erforderlich",
      selectedIndustryId: "Bitte wählen Sie eine Branche aus",
      selectedRoleId: "Bitte wählen Sie eine Jobrolle aus",
      description: "Stellenbeschreibung ist erforderlich",
      selectedContractTypeId: "Bitte wählen Sie eine Vertragsart aus"
    },
    step2: {
      selectedAddressId: "Bitte wählen Sie einen Standort aus oder fügen Sie ihn hinzu",
      workLocationName: "Der Name des Arbeitsorts ist erforderlich",
      workLocationStreet: "Straßenadresse ist erforderlich",
      selectedContactIds: "Bitte wählen Sie mindestens einen Ansprechpartner vor Ort aus"
    },
    step3: {
      recurringStartDate: "Startdatum ist erforderlich",
      recurringEndDate: "Enddatum ist erforderlich",
      recurringEndBeforeStart: "Das Enddatum muss am oder nach dem Startdatum liegen",
      shiftDays: "Wählen Sie mindestens einen Schichttag aus",
      selectedDates: "Bitte wählen Sie mindestens ein Datum aus",
      scheduleStartTime: "Startzeit ist erforderlich",
      scheduleEndTime: "Endzeit ist erforderlich",
      scheduleEndBeforeStart: "Die Endzeit muss nach der Startzeit liegen",
      totalUnpaidBreak: "Bitte wählen Sie eine Pausendauer",
      employeesNeeded: "Anzahl der Mitarbeiter ist erforderlich (mindestens 1)",
      wageAmount: "Lohnbetrag ist erforderlich"
    },
    step4: {
      selectedLanguages: "Bitte fügen Sie mindestens eine Sprache hinzu"
    },
    step6: {
      selectedDressType: "Bitte wählen Sie eine Kleiderordnung"
    }
  },
  shell: {
    kicker: "Auftrag erstellen",
    title: "Auftrag erstellen",
    subtitle: "Schritt-für-Schritt-Assistent",
    stepLabel: "Schritt",
    exit: "Beenden",
    helpTitle: "Wie buche ich?",
    helpBody: "Erfahren Sie, wie Sie mit einfach zu befolgenden Schritten eine Buchung erstellen.",
    watchTutorial: "Tutorial ansehen",
    supportTitle: "Fragen zur Buchung?",
    contactSupport: "Kontaktieren Sie den Support",
    chatNow: "Jetzt chatten",
    or: "oder"
  },
  step2: {
    title: "Standort & Kontakt",
    subtitle: "Legen Sie den Arbeitsort und die Kontaktinformationen vor Ort fest.",
    selectWorkLocation: "Arbeitsort auswählen",
    selectLocation: "Wählen Sie einen Standort aus",
    selectedLocation: "Ausgewählter Ort",
    locationNotes: "Standorthinweise/Wegbeschreibung",
    locationNotesPlaceholder: "Fügen Sie klare Wegbeschreibungen oder wichtige Notizen zum Standort hinzu ...",
    entrance: "Eintritt",
    useBackDoor: "Benutzen Sie den Hintertüreingang",
    useFrontDoor: "Benutzen Sie den Eingang durch die Vordertür",
    meals: "Mahlzeiten",
    freeBreakfast: "Kostenloses Frühstück",
    freeLunch: "Kostenloses Mittagessen",
    freeDinner: "Kostenloses Abendessen",
    onsiteContacts: "Kontakte vor Ort",
    selectContacts: "Kontakte auswählen...",
    selectedContacts: "ausgewählt",
    contactsSelected: "{count} Kontakt(e) ausgewählt",
    onsiteContact: "Kontakt vor Ort"
  },
  alerts: {
    submitSuccess: "Job erfolgreich erstellt!",
    submitFail: "Fehler beim Erstellen des Jobs. Bitte versuchen Sie es erneut."
  }
};
const JA: JobWizardCopy = {
  nav: {
    step3: "スケジュール",
    step1: "仕事の定義",
    step2: "所在地と連絡先",
    step4: "要件、スキル、言語",
    step5: "証明書と書類",
    step6: "服装要件",
    step7: "スタッフセレクション",
    step8: "見直して確認する"
  },
  common: {
    back: "戻る",
    next: "次",
    edit: "編集",
    notSet: "未設定",
    selectContract: "契約タイプの選択",
    add: "追加",
    custom: "Custom",
    none: "なし",
    loading: "読み込み中...",
    fixErrorsTitle: "続行する前に次の点を修正してください:",
    selectIndustry: "業界を選択してください",
    selectIndustryFirst: "最初に業界を選択してください",
    selectRole: "役割を選択してください",
    certificationNeeded: "認定が必要です",
    required: "必須"
  },
  step1: {
    jobTitle: "役職",
    jobRole: "役職",
    jobDescription: "仕事内容",
    contractType: "契約形態",
    titlePlaceholder: "例:販売員 80-100%",
    descriptionPlaceholder: "役割、責任、要件について説明します...",
    title: "仕事の定義",
    subtitle: "求人情報に関する基本情報を定義します。",
    jobIndustry: "就職業界"
  },
  step3: {
    title: "スケジュール",
    startDate: "開始日",
    endDate: "終了日",
    wagePlaceholder: "Amount",
    days: {
      sun: "太陽",
      mon: "月",
      tue: "火",
      wed: "水",
      thu: "木",
      fri: "金",
      sat: "土"
    },
    subtitle: "作業がいつ、どのくらいの期間行われるかを定義します。",
    recurringSchedule: "定期的なスケジュール",
    scheduleName: "スケジュール名（任意）",
    scheduleNamePlaceholder: "例:毎週の朝シフト",
    shiftDays: "シフト制",
    dates: "日付",
    startTime: "開始時間",
    endTime: "終了時間",
    unpaidBreak: "無給休憩の合計",
    preferSamePros: "可能な限り同じ専門家を好む",
    whenUnavailable: "優先プロが不在の場合",
    whenUnavailableDifferent: "さまざまな専門家を任命する",
    whenUnavailableUnfilled: "シフトは未入力のままにしておきます",
    employeesNeeded: "従業員が必要です",
    employeesPlaceholder: "従業員数",
    wageAmount: "賃金額",
    tipPercent: "チップ (オプション) ベースの %",
    tipPercentPlaceholder: "例: 10、15、20",
    tipFixed: "チップ（オプション）定額",
    tipFixedPlaceholder: "0",
    expectedBreaks: "予想される休憩時間:",
    expectedBreaksNone: "なし",
    breakNoBreak: "休憩なし",
    dateAndTimes: "日付と時刻",
    addDates: "日付を追加",
    wageHourly: "毎時",
    wageDaily: "毎日"
  },
  step4: {
    requiredSkills: "必要なスキル",
    selectLanguage: "言語を選択してください",
    jobDuties: "職務内容",
    additionalInstructions: "追加の指示",
    experienceOptions: {
      1: {
        label: "3ヶ月",
        value: "3m"
      },
      2: {
        label: "6ヶ月",
        value: "6m"
      },
      3: {
        label: "1年",
        value: "1歳"
      },
      4: {
        label: "2年",
        value: "2歳"
      },
      5: {
        label: "3年",
        value: "3歳"
      },
      7: {
        label: "5年",
        value: "5歳"
      },
      8: {
        label: "Custom",
        value: "カスタム"
      },
      0: {
        value: "なし",
        label: "未経験"
      },
      6: {
        value: "4歳",
        label: "4年"
      }
    },
    expertiseColumn: "専門レベル",
    title: "要件、スキル、言語",
    subtitle: "この仕事に必要なスキル、経験、言語を指定します。",
    requiredSkillsHint: "ステップ 1 で選択した職務に対して提案されます。独自のスキルを追加できます。",
    selectRoleFirst: "ステップ 1 で職務を選択すると、この職務で利用可能なスキルが表示されます。",
    skillsLoadWarning: "サーバーからスキルをロードできませんでした。もう一度試すか、以下でスキルを手動で追加してください。",
    chooseSkills: "スキルを選択（複数選択）",
    skillsSelected: "{count} 個のスキルが選択されました",
    searchSkills: "検索スキル...",
    noSkillsMatch: "検索に一致するスキルはありません。",
    addOwnSkill: "独自のスキルを追加する",
    skillNamePlaceholder: "スキル名を入力...",
    languages: "言語",
    languagesHint: "言語従事者はこの仕事に関して話さなければなりません。",
    jobDutiesPlaceholder: "具体的なタスクと責任をリストアップします...",
    additionalInstructionsPlaceholder: "作業者への追加指示...",
    expertiseOptions: {
      0: {
        value: "同じ役職",
        label: "以前同じ役職で働いていたことがある"
      },
      1: {
        value: "類似の役割",
        label: "同様の役割で働いていた"
      },
      2: {
        value: "正式な訓練を受けた",
        label: "正式な訓練を受けた"
      },
      3: {
        value: "ある経験",
        label: "経験あり"
      },
      4: {
        value: "未経験",
        label: "未経験・学びたい方"
      }
    },
    skillColumn: "スキル",
    experienceColumn: "体験",
    months: "ヶ月",
    years: "歳",
    certificationRequired: "(要証明書)",
    loadingSkills: "スキルを読み込み中..."
  },
  step5: {
    certificates: "証明書",
    documents: "必要書類",
    drivingLicence: "Driving licence",
    title: "証明書と書類",
    subtitle: "このジョブに必要な証明書と書類を選択します。",
    certificatesHint: "作業員は開始前に証明またはトレーニングが必要な場合があります。",
    noCertificates: "証明書がありません",
    documentsHint: "身分証明書、労働許可証、その他の書類。",
    noDocuments: "書類がありません",
    drivingLicenceHint: "作業に車両が必要な場合のみ。",
    noDrivingLicence: "運転免許証は必要ありません",
    education: "教育",
    departments: "部門",
    references: "参考文献が必要です",
    howManyReferences: "参考文献の数",
    chooseCertificates: "証明書を選択します (複数選択)",
    chooseDocuments: "ドキュメントの選択 (複数選択)",
    chooseLicence: "運転免許証の種類を選択してください (複数選択)",
    chooseEducation: "教育レベルを選択してください",
    chooseDepartments: "部門を選択してください",
    selectedCount: "{count} 個が選択されました",
    selectRoleHint: "手順 1 でジョブの役割を選択して、証明書をロードします。",
    certificateNamePlaceholder: "証明書名",
    documentNamePlaceholder: "文書名",
    departmentNamePlaceholder: "部署名",
    selectRoleDocsHint: "ステップ 1 で職務を選択してドキュメントを表示します。",
    customRequired: "必須",
    certificatesLoadFail: "証明書のロードに失敗しました。サインインしていること、および API が利用可能であることを確認してください。",
    noCertificatesForRole: "このジョブロールに対して返された証明書はありません。以下にカスタム証明書を追加できます。",
    documentsLoadFail: "ドキュメントの読み込みに失敗しました。サインインしていること、および API が利用可能であることを確認してください。",
    noDocumentsForRole: "この職務に対して返却された書類はありません。"
  },
  step8: {
    sections: {
      location: "場所",
      jobDefinition: "仕事の定義",
      schedule: "スケジュールとポジション",
      requirements: "要件",
      certificates: "証明書と書類",
      dress: "服装要件",
      staff: "スタッフの選定"
    },
    labels: {
      title: "タイトル",
      description: "説明",
      location: "場所",
      address: "住所",
      type: "タイプ",
      recurring: "定期的",
      days: "日数",
      wage: "賃金",
      skills: "スキル",
      contact: "連絡先",
      range: "範囲",
      dates: "日付",
      time: "時間",
      break: "休憩",
      employees: "従業員が必要です",
      languages: "言語",
      selected: "{count} 個が選択されました",
      certRequired: "証明書。必須"
    },
    title: "確認と確認",
    subtitle: "求人情報を確認する前に、すべての詳細を確認してください。",
    submit: "ジョブの確認",
    submitting: "作成中..."
  },
  validation: {
    step7: {
      staffSelectionType: "スタッフの選出方法を選択してください"
    },
    step1: {
      title: "役職は必須です",
      selectedIndustryId: "業界を選択してください",
      selectedRoleId: "役職を選択してください",
      description: "職務内容は必須です",
      selectedContractTypeId: "契約タイプを選択してください"
    },
    step2: {
      selectedAddressId: "場所を選択または追加してください",
      workLocationName: "勤務地名は必須です",
      workLocationStreet: "番地は必須です",
      selectedContactIds: "オンサイト連絡先を少なくとも 1 つ選択してください"
    },
    step3: {
      recurringStartDate: "開始日は必須です",
      recurringEndDate: "終了日は必須です",
      recurringEndBeforeStart: "終了日は開始日以降である必要があります",
      shiftDays: "少なくとも 1 つのシフト日を選択してください",
      selectedDates: "少なくとも 1 つの日付を選択してください",
      scheduleStartTime: "開始時間は必須です",
      scheduleEndTime: "終了時間は必須です",
      scheduleEndBeforeStart: "終了時間は開始時間より後である必要があります",
      totalUnpaidBreak: "休憩時間を選択してください",
      employeesNeeded: "従業員数は必須です (最小 1)",
      wageAmount: "賃金額は必須です"
    },
    step4: {
      selectedLanguages: "少なくとも 1 つの言語を追加してください"
    },
    step6: {
      selectedDressType: "ドレスコードを選択してください"
    }
  },
  shell: {
    kicker: "ジョブの作成",
    title: "ジョブの作成",
    subtitle: "ステップバイステップのウィザード",
    stepLabel: "ステップ",
    exit: "出口",
    helpTitle: "予約方法は？",
    helpBody: "簡単な手順で予約を作成する方法を学びます。",
    watchTutorial: "チュートリアルを見る",
    supportTitle: "予約についてご質問がありますか?",
    contactSupport: "サポートに連絡する",
    chatNow: "今すぐチャット",
    or: "または"
  },
  step2: {
    title: "所在地と連絡先",
    subtitle: "作業場所と現場の連絡先情報を設定します。",
    selectWorkLocation: "勤務地を選択してください",
    selectLocation: "場所を選択してください",
    selectedLocation: "選択した場所",
    locationNotes: "場所のメモ/道順",
    locationNotesPlaceholder: "場所に関する明確な道順や重要なメモを追加します...",
    entrance: "入口",
    useBackDoor: "裏口入口を使用する",
    useFrontDoor: "正面玄関をご利用ください",
    meals: "食事",
    freeBreakfast: "無料の朝食",
    freeLunch: "無料ランチ",
    freeDinner: "無料ディナー",
    onsiteContacts: "オンサイト連絡先",
    selectContacts: "連絡先を選択...",
    selectedContacts: "選択済み",
    contactsSelected: "{count} 人の連絡先が選択されました",
    onsiteContact: "現場連絡先"
  },
  alerts: {
    submitSuccess: "ジョブが正常に作成されました。",
    submitFail: "ジョブの作成に失敗しました。もう一度試してください。"
  }
};
const PCM: JobWizardCopy = {
  shell: {
    kicker: "Create job",
    title: "Create Job",
    subtitle: "Step-by-step wizard",
    stepLabel: "Step",
    exit: "Exit",
    helpTitle: "How to book?",
    helpBody: "Learn how to create a booking with easy to follow steps.",
    watchTutorial: "Watch tutorial",
    supportTitle: "Questions about booking?",
    contactSupport: "Contact support",
    chatNow: "Chat now",
    or: "or"
  },
  nav: {
    step1: "Job definition",
    step2: "Location and contact",
    step3: "Schedule",
    step4: "Requirements, skills & language",
    step5: "Certificates & documents",
    step6: "Dress requirements",
    step7: "Staff selection",
    step8: "Review and confirm"
  },
  common: {
    back: "Back",
    next: "Next",
    edit: "Edit",
    notSet: "Not set",
    none: "None",
    loading: "Loading...",
    fixErrorsTitle: "Please fix the following before continuing:",
    selectIndustry: "Select an industry",
    selectIndustryFirst: "Select an industry first",
    selectRole: "Select a role",
    selectContract: "Select contract type",
    certificationNeeded: "Certification needed",
    add: "Add",
    required: "Required",
    custom: "Custom"
  },
  step1: {
    title: "Job definition",
    subtitle: "Define the basic information about your job posting.",
    jobTitle: "Job title",
    jobIndustry: "Job industry",
    jobRole: "Job role",
    jobDescription: "Job description",
    contractType: "Contract type",
    titlePlaceholder: "e.g. Sales Associate 80-100%",
    descriptionPlaceholder: "Describe the role, responsibilities and requirements..."
  },
  step2: {
    title: "Location & contact",
    subtitle: "Set the work location and onsite contact information.",
    selectWorkLocation: "Select work location",
    selectLocation: "Select a location",
    selectedLocation: "Selected location",
    locationNotes: "Location notes / directions",
    locationNotesPlaceholder: "Add clear directions or important notes about the location...",
    entrance: "Entrance",
    useBackDoor: "Use back door entrance",
    useFrontDoor: "Use front door entrance",
    meals: "Meals",
    freeBreakfast: "Free breakfast",
    freeLunch: "Free lunch",
    freeDinner: "Free dinner",
    onsiteContacts: "Onsite contacts",
    selectContacts: "Select contacts...",
    selectedContacts: "selected",
    contactsSelected: "{count} contact(s) selected",
    onsiteContact: "Onsite contact"
  },
  step3: {
    title: "Schedule",
    subtitle: "Define when and how long the work will take place.",
    recurringSchedule: "Recurring schedule",
    scheduleName: "Schedule name (optional)",
    scheduleNamePlaceholder: "e.g. Weekly morning shift",
    startDate: "Start date",
    endDate: "End date",
    shiftDays: "Shift days",
    dates: "Dates",
    startTime: "Start time",
    endTime: "End time",
    unpaidBreak: "Total unpaid break",
    preferSamePros: "Prefer same professionals when possible",
    whenUnavailable: "When preferred pros are unavailable",
    whenUnavailableDifferent: "Assign different professionals",
    whenUnavailableUnfilled: "Leave shift unfilled",
    employeesNeeded: "Employees needed",
    employeesPlaceholder: "Number of workers",
    wageAmount: "Wage amount",
    wagePlaceholder: "Amount",
    tipPercent: "Tip (optional) % of base",
    tipPercentPlaceholder: "e.g. 10, 15, 20",
    tipFixed: "Tip (optional) fixed amount",
    tipFixedPlaceholder: "0",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    expectedBreaks: "Expected breaks:",
    expectedBreaksNone: "None",
    breakNoBreak: "No break",
    dateAndTimes: "Date & times",
    addDates: "Add dates",
    wageHourly: "Hourly",
    wageDaily: "Daily"
  },
  step4: {
    title: "Requirements, skills & language",
    subtitle: "Specify what skills, experience, and languages are required for this job.",
    requiredSkills: "Required skills",
    requiredSkillsHint: "Suggested for the job role you chose in step 1. You can add your own skills.",
    selectRoleFirst: "Select a job role in Step 1 to see available skills for this role.",
    skillsLoadWarning: "Skills could not be loaded from the server. Try again or add skills manually below.",
    chooseSkills: "Choose skills (multi-select)",
    skillsSelected: "{count} skill(s) selected",
    searchSkills: "Search skills...",
    noSkillsMatch: "No skills match your search.",
    addOwnSkill: "Add your own skill",
    skillNamePlaceholder: "Type skill name...",
    languages: "Languages",
    languagesHint: "Languages workers must speak on this job.",
    selectLanguage: "Select language",
    jobDuties: "Job duties",
    jobDutiesPlaceholder: "List specific tasks and responsibilities...",
    additionalInstructions: "Additional instructions",
    additionalInstructionsPlaceholder: "Any additional instructions for workers...",
    expertiseOptions: {
      0: {
        value: "same-job-title",
        label: "Worked before with same job title"
      },
      1: {
        value: "similar-role",
        label: "Worked in similar role"
      },
      2: {
        value: "formally-trained",
        label: "Formally trained"
      },
      3: {
        value: "some-experience",
        label: "Some experience"
      },
      4: {
        value: "no-experience",
        label: "No experience / Willing to learn"
      }
    },
    experienceOptions: {
      0: {
        value: "none",
        label: "No experience"
      },
      1: {
        value: "3m",
        label: "3 months"
      },
      2: {
        value: "6m",
        label: "6 months"
      },
      3: {
        value: "1yr",
        label: "1 year"
      },
      4: {
        value: "2yr",
        label: "2 years"
      },
      5: {
        value: "3yr",
        label: "3 years"
      },
      6: {
        value: "4yr",
        label: "4 years"
      },
      7: {
        value: "5yr",
        label: "5 years"
      },
      8: {
        value: "custom",
        label: "Custom"
      }
    },
    skillColumn: "Skill",
    expertiseColumn: "Expertise level",
    experienceColumn: "Experience",
    months: "months",
    years: "years",
    certificationRequired: "(Certification required)",
    loadingSkills: "Loading skills..."
  },
  step5: {
    title: "Certificates & documents",
    subtitle: "Select required certificates and documents for this job.",
    certificates: "Certificates",
    certificatesHint: "Proof or training workers may need before starting.",
    noCertificates: "No certificates",
    documents: "Required documents",
    documentsHint: "Identity, work permit, and other paperwork.",
    noDocuments: "No documents",
    drivingLicence: "Driving licence",
    drivingLicenceHint: "Only if the job requires a vehicle.",
    noDrivingLicence: "No driving licence needed",
    education: "Education",
    departments: "Departments",
    references: "References needed",
    howManyReferences: "How many references",
    chooseCertificates: "Choose certificates (multi-select)",
    chooseDocuments: "Choose documents (multi-select)",
    chooseLicence: "Choose driving licence types (multi-select)",
    chooseEducation: "Choose education levels",
    chooseDepartments: "Choose departments",
    selectedCount: "{count} selected",
    selectRoleHint: "Select a job role in Step 1 to load certificates.",
    certificateNamePlaceholder: "Certificate name",
    documentNamePlaceholder: "Document name",
    departmentNamePlaceholder: "Department name",
    selectRoleDocsHint: "Select a job role in Step 1 to see documents.",
    customRequired: "Required",
    certificatesLoadFail: "Failed to load certificates. Check that you are signed in and the API is available.",
    noCertificatesForRole: "No certificates returned for this job role. You can add a custom certificate below.",
    documentsLoadFail: "Failed to load documents. Check that you are signed in and the API is available.",
    noDocumentsForRole: "No documents returned for this job role."
  },
  step8: {
    title: "Review & confirm",
    subtitle: "Review all details before confirming your job posting.",
    sections: {
      jobDefinition: "Job definition",
      location: "Location",
      schedule: "Schedule & positions",
      requirements: "Requirements",
      certificates: "Certificates & documents",
      dress: "Dress requirements",
      staff: "Staff selection"
    },
    labels: {
      title: "Title",
      description: "Description",
      location: "Location",
      address: "Address",
      contact: "Contact",
      type: "Type",
      recurring: "Recurring",
      range: "Range",
      days: "Days",
      dates: "Dates",
      time: "Time",
      break: "Break",
      employees: "Employees needed",
      wage: "Wage",
      skills: "Skills",
      languages: "Languages",
      selected: "{count} selected",
      certRequired: "cert. required"
    },
    submit: "Confirm job",
    submitting: "Creating..."
  },
  alerts: {
    submitSuccess: "Job created successfully!",
    submitFail: "Failed to create job. Please try again."
  },
  validation: {
    step1: {
      title: "Job title is required",
      selectedIndustryId: "Please select an industry",
      selectedRoleId: "Please select a job role",
      description: "Job description is required",
      selectedContractTypeId: "Please select a contract type"
    },
    step2: {
      selectedAddressId: "Please select or add a location",
      workLocationName: "Work location name is required",
      workLocationStreet: "Street address is required",
      selectedContactIds: "Please select at least one onsite contact"
    },
    step3: {
      recurringStartDate: "Start date is required",
      recurringEndDate: "End date is required",
      recurringEndBeforeStart: "End date must be on or after start date",
      shiftDays: "Select at least one shift day",
      selectedDates: "Please select at least one date",
      scheduleStartTime: "Start time is required",
      scheduleEndTime: "End time is required",
      scheduleEndBeforeStart: "End time must be after start time",
      totalUnpaidBreak: "Please select a break duration",
      employeesNeeded: "Number of employees is required (min 1)",
      wageAmount: "Wage amount is required"
    },
    step4: {
      selectedLanguages: "Please add at least one language"
    },
    step6: {
      selectedDressType: "Please select a dress code"
    },
    step7: {
      staffSelectionType: "Please select a staff selection method"
    }
  }
};
const MR: JobWizardCopy = {
  nav: {
    step3: "वेळापत्रक",
    step1: "नोकरी व्याख्या",
    step2: "स्थान आणि संपर्क",
    step4: "आवश्यकता, कौशल्ये आणि भाषा",
    step5: "प्रमाणपत्रे आणि कागदपत्रे",
    step6: "ड्रेस आवश्यकता",
    step7: "कर्मचारी निवड",
    step8: "पुनरावलोकन करा आणि पुष्टी करा"
  },
  common: {
    back: "मागे",
    next: "पुढे",
    edit: "संपादित करा",
    notSet: "सेट नाही",
    selectContract: "कराराचा प्रकार निवडा",
    add: "ॲड",
    custom: "सानुकूल",
    none: "काहीही नाही",
    loading: "लोड करत आहे...",
    fixErrorsTitle: "कृपया पुढे सुरू ठेवण्यापूर्वी खालील गोष्टींचे निराकरण करा:",
    selectIndustry: "उद्योग निवडा",
    selectIndustryFirst: "प्रथम उद्योग निवडा",
    selectRole: "भूमिका निवडा",
    certificationNeeded: "प्रमाणन आवश्यक आहे",
    required: "आवश्यक"
  },
  step1: {
    jobTitle: "नोकरी शीर्षक",
    jobRole: "नोकरी भूमिका",
    jobDescription: "नोकरीचे वर्णन",
    contractType: "कराराचा प्रकार",
    titlePlaceholder: "e.g. सेल्स असोसिएट 80-100%",
    descriptionPlaceholder: "भूमिका, जबाबदाऱ्या आणि आवश्यकतांचे वर्णन करा...",
    title: "नोकरी व्याख्या",
    subtitle: "तुमच्या जॉब पोस्टिंगबद्दल मूलभूत माहिती परिभाषित करा.",
    jobIndustry: "नोकरी उद्योग"
  },
  step3: {
    title: "वेळापत्रक",
    startDate: "सुरुवात तारीख",
    endDate: "समाप्ती तारीख",
    wagePlaceholder: "Amount",
    days: {
      sun: "रवि",
      mon: "सोम",
      tue: "मंगळ",
      wed: "बुध",
      thu: "गुरु",
      fri: "शुक्र",
      sat: "शनि"
    },
    subtitle: "काम केव्हा आणि किती काळ चालेल ते परिभाषित करा.",
    recurringSchedule: "आवर्ती वेळापत्रक",
    scheduleName: "वेळापत्रक नाव (पर्यायी)",
    scheduleNamePlaceholder: "e.g. साप्ताहिक सकाळची पाळी",
    shiftDays: "शिफ्ट दिवस",
    dates: "तारखा",
    startTime: "सुरुवात वेळ",
    endTime: "समाप्ती वेळ",
    unpaidBreak: "एकूण न भरलेला ब्रेक",
    preferSamePros: "शक्य असेल तेव्हा समान व्यावसायिकांना प्राधान्य द्या",
    whenUnavailable: "जेव्हा प्राधान्यकृत साधक अनुपलब्ध असतात",
    whenUnavailableDifferent: "विविध व्यावसायिकांना नियुक्त करा",
    whenUnavailableUnfilled: "शिफ्ट न भरलेली सोडा",
    employeesNeeded: "कर्मचारी आवश्यक",
    employeesPlaceholder: "कामगारांची संख्या",
    wageAmount: "मजुरीची रक्कम",
    tipPercent: "टीप (पर्यायी) % बेस",
    tipPercentPlaceholder: "उदा. 10, 15, 20",
    tipFixed: "टीप (पर्यायी) निश्चित रक्कम",
    tipFixedPlaceholder: "0",
    expectedBreaks: "अपेक्षित ब्रेक:",
    expectedBreaksNone: "काहीही नाही",
    breakNoBreak: "ब्रेक नाही",
    dateAndTimes: "तारीख आणि वेळा",
    addDates: "तारखा जोडा",
    wageHourly: "ताशी",
    wageDaily: "दररोज"
  },
  step4: {
    requiredSkills: "आवश्यक कौशल्ये",
    selectLanguage: "भाषा निवडा",
    jobDuties: "नोकरी कर्तव्ये",
    additionalInstructions: "अतिरिक्त सूचना",
    experienceOptions: {
      1: {
        label: "3 महिने",
        value: "3मी"
      },
      2: {
        label: "6 महिने",
        value: "6मी"
      },
      3: {
        label: "1 वर्ष",
        value: "1वर्ष"
      },
      4: {
        label: "2 वर्षे",
        value: "2वर्ष"
      },
      5: {
        label: "3 वर्षे",
        value: "3वर्ष"
      },
      7: {
        label: "5 वर्षे",
        value: "5 वर्ष"
      },
      8: {
        label: "सानुकूल",
        value: "सानुकूल"
      },
      0: {
        value: "काहीही नाही",
        label: "अनुभव नाही"
      },
      6: {
        value: "4वर्ष",
        label: "4 वर्षे"
      }
    },
    expertiseColumn: "तज्ञ पातळी",
    title: "आवश्यकता, कौशल्ये आणि भाषा",
    subtitle: "या नोकरीसाठी कोणती कौशल्ये, अनुभव आणि भाषा आवश्यक आहेत ते निर्दिष्ट करा.",
    requiredSkillsHint: "तुम्ही चरण 1 मध्ये निवडलेल्या नोकरीच्या भूमिकेसाठी सुचवले आहे. तुम्ही तुमची स्वतःची कौशल्ये जोडू शकता.",
    selectRoleFirst: "या भूमिकेसाठी उपलब्ध कौशल्ये पाहण्यासाठी पायरी 1 मध्ये नोकरीची भूमिका निवडा.",
    skillsLoadWarning: "कौशल्य सर्व्हरवरून लोड करता आले नाही. पुन्हा प्रयत्न करा किंवा खाली व्यक्तिचलितपणे कौशल्ये जोडा.",
    chooseSkills: "कौशल्य निवडा (बहु-निवड)",
    skillsSelected: "{count} कौशल्य निवडले",
    searchSkills: "शोध कौशल्ये...",
    noSkillsMatch: "तुमच्या शोधाशी जुळणारे कोणतेही कौशल्य नाही.",
    addOwnSkill: "तुमचे स्वतःचे कौशल्य जोडा",
    skillNamePlaceholder: "कौशल्याचे नाव टाइप करा...",
    languages: "भाषा",
    languagesHint: "भाषा कामगारांनी या कामावर बोलणे आवश्यक आहे.",
    jobDutiesPlaceholder: "विशिष्ट कार्ये आणि जबाबदाऱ्यांची यादी करा...",
    additionalInstructionsPlaceholder: "कामगारांसाठी कोणत्याही अतिरिक्त सूचना...",
    expertiseOptions: {
      0: {
        value: "समान-नोकरी-शीर्षक",
        label: "पूर्वी समान नोकरी शीर्षकासह काम केले"
      },
      1: {
        value: "समान-भूमिका",
        label: "समान भूमिकेत काम केले"
      },
      2: {
        value: "औपचारिकपणे प्रशिक्षित",
        label: "औपचारिक प्रशिक्षित"
      },
      3: {
        value: "काही-अनुभव",
        label: "काही अनुभव"
      },
      4: {
        value: "अनुभव नाही",
        label: "अनुभव नाही / शिकण्याची इच्छा नाही"
      }
    },
    skillColumn: "कौशल्य",
    experienceColumn: "अनुभव",
    months: "महिने",
    years: "वर्षे",
    certificationRequired: "(प्रमाणीकरण आवश्यक)",
    loadingSkills: "लोडिंग कौशल्ये..."
  },
  step5: {
    certificates: "प्रमाणपत्रे",
    documents: "आवश्यक कागदपत्रे",
    drivingLicence: "Driving licence",
    title: "प्रमाणपत्रे आणि कागदपत्रे",
    subtitle: "या नोकरीसाठी आवश्यक प्रमाणपत्रे आणि कागदपत्रे निवडा.",
    certificatesHint: "पुरावा किंवा प्रशिक्षण कामगारांना सुरू करण्यापूर्वी आवश्यक असू शकते.",
    noCertificates: "कोणतीही प्रमाणपत्रे नाहीत",
    documentsHint: "ओळख, वर्क परमिट आणि इतर कागदपत्रे.",
    noDocuments: "कागदपत्रे नाहीत",
    drivingLicenceHint: "नोकरीसाठी वाहन आवश्यक असेल तरच.",
    noDrivingLicence: "ड्रायव्हिंग लायसन्सची गरज नाही",
    education: "शिक्षण",
    departments: "विभाग",
    references: "संदर्भ आवश्यक",
    howManyReferences: "किती संदर्भ",
    chooseCertificates: "प्रमाणपत्रे निवडा (बहु-निवड)",
    chooseDocuments: "दस्तऐवज निवडा (मल्टी-सिलेक्ट)",
    chooseLicence: "ड्रायव्हिंग लायसन्सचे प्रकार निवडा (बहु-निवड)",
    chooseEducation: "शिक्षण पातळी निवडा",
    chooseDepartments: "विभाग निवडा",
    selectedCount: "{count} निवडले",
    selectRoleHint: "प्रमाणपत्रे लोड करण्यासाठी पायरी 1 मध्ये नोकरीची भूमिका निवडा.",
    certificateNamePlaceholder: "प्रमाणपत्र नाव",
    documentNamePlaceholder: "दस्तऐवजाचे नाव",
    departmentNamePlaceholder: "विभागाचे नाव",
    selectRoleDocsHint: "कागदपत्रे पाहण्यासाठी पायरी 1 मध्ये नोकरीची भूमिका निवडा.",
    customRequired: "आवश्यक",
    certificatesLoadFail: "प्रमाणपत्रे लोड करण्यात अयशस्वी. तुम्ही साइन इन केले असल्याचे तपासा आणि API उपलब्ध आहे.",
    noCertificatesForRole: "या नोकरीच्या भूमिकेसाठी कोणतेही प्रमाणपत्र परत केलेले नाही. तुम्ही खाली सानुकूल प्रमाणपत्र जोडू शकता.",
    documentsLoadFail: "दस्तऐवज लोड करण्यात अयशस्वी. तुम्ही साइन इन केले असल्याचे तपासा आणि API उपलब्ध आहे.",
    noDocumentsForRole: "या नोकरीच्या भूमिकेसाठी कोणतीही कागदपत्रे परत केली नाहीत."
  },
  step8: {
    sections: {
      location: "स्थान",
      jobDefinition: "नोकरी व्याख्या",
      schedule: "वेळापत्रक आणि पदे",
      requirements: "आवश्यकता",
      certificates: "प्रमाणपत्रे आणि कागदपत्रे",
      dress: "ड्रेस आवश्यकता",
      staff: "कर्मचारी निवड"
    },
    labels: {
      title: "शीर्षक",
      description: "वर्णन",
      location: "स्थान",
      address: "पत्ता",
      type: "प्रकार",
      recurring: "आवर्ती",
      days: "दिवस",
      wage: "मजुरी",
      skills: "कौशल्य",
      contact: "संपर्क",
      range: "श्रेणी",
      dates: "तारखा",
      time: "वेळ",
      break: "ब्रेक",
      employees: "कर्मचारी आवश्यक",
      languages: "भाषा",
      selected: "{count} निवडले",
      certRequired: "प्रमाणपत्र. आवश्यक"
    },
    title: "पुनरावलोकन करा आणि पुष्टी करा",
    subtitle: "तुमच्या जॉब पोस्टिंगची पुष्टी करण्यापूर्वी सर्व तपशीलांचे पुनरावलोकन करा.",
    submit: "नोकरीची पुष्टी करा",
    submitting: "तयार करत आहे..."
  },
  validation: {
    step7: {
      staffSelectionType: "कृपया कर्मचारी निवड पद्धत निवडा"
    },
    step1: {
      title: "नोकरी शीर्षक आवश्यक आहे",
      selectedIndustryId: "कृपया उद्योग निवडा",
      selectedRoleId: "कृपया नोकरीची भूमिका निवडा",
      description: "नोकरीचे वर्णन आवश्यक आहे",
      selectedContractTypeId: "कृपया कराराचा प्रकार निवडा"
    },
    step2: {
      selectedAddressId: "कृपया स्थान निवडा किंवा जोडा",
      workLocationName: "कार्यस्थळाचे नाव आवश्यक आहे",
      workLocationStreet: "रस्त्याचा पत्ता आवश्यक आहे",
      selectedContactIds: "कृपया किमान एक ऑनसाइट संपर्क निवडा"
    },
    step3: {
      recurringStartDate: "प्रारंभ तारीख आवश्यक आहे",
      recurringEndDate: "समाप्ती तारीख आवश्यक आहे",
      recurringEndBeforeStart: "समाप्ती तारीख सुरू तारखेची किंवा नंतरची असणे आवश्यक आहे",
      shiftDays: "किमान एक शिफ्ट दिवस निवडा",
      selectedDates: "कृपया किमान एक तारीख निवडा",
      scheduleStartTime: "प्रारंभ वेळ आवश्यक आहे",
      scheduleEndTime: "समाप्ती वेळ आवश्यक आहे",
      scheduleEndBeforeStart: "समाप्ती वेळ प्रारंभ वेळेनंतरची असणे आवश्यक आहे",
      totalUnpaidBreak: "कृपया ब्रेकचा कालावधी निवडा",
      employeesNeeded: "कर्मचाऱ्यांची संख्या आवश्यक आहे (किमान 1)",
      wageAmount: "मजुरीची रक्कम आवश्यक आहे"
    },
    step4: {
      selectedLanguages: "कृपया किमान एक भाषा जोडा"
    },
    step6: {
      selectedDressType: "कृपया ड्रेस कोड निवडा"
    }
  },
  shell: {
    kicker: "नोकरी तयार करा",
    title: "नोकरी तयार करा",
    subtitle: "चरण-दर-चरण विझार्ड",
    stepLabel: "चरण",
    exit: "बाहेर पडा",
    helpTitle: "बुक कसे करायचे?",
    helpBody: "सोप्या पायऱ्या फॉलो करून बुकिंग कसे तयार करायचे ते जाणून घ्या.",
    watchTutorial: "ट्यूटोरियल पहा",
    supportTitle: "बुकिंगबद्दल प्रश्न आहेत?",
    contactSupport: "सपोर्टशी संपर्क साधा",
    chatNow: "आता गप्पा मारा",
    or: "किंवा"
  },
  step2: {
    title: "स्थान आणि संपर्क",
    subtitle: "कामाचे ठिकाण आणि ऑनसाइट संपर्क माहिती सेट करा.",
    selectWorkLocation: "कामाचे ठिकाण निवडा",
    selectLocation: "एक स्थान निवडा",
    selectedLocation: "निवडलेले स्थान",
    locationNotes: "स्थान टिपा / दिशानिर्देश",
    locationNotesPlaceholder: "स्थानाबद्दल स्पष्ट दिशानिर्देश किंवा महत्त्वाच्या टिपा जोडा...",
    entrance: "प्रवेश",
    useBackDoor: "मागील दरवाजाचे प्रवेशद्वार वापरा",
    useFrontDoor: "पुढील दरवाजाचे प्रवेशद्वार वापरा",
    meals: "जेवण",
    freeBreakfast: "मोफत नाश्ता",
    freeLunch: "मोफत दुपारचे जेवण",
    freeDinner: "मोफत डिनर",
    onsiteContacts: "ऑनसाइट संपर्क",
    selectContacts: "संपर्क निवडा...",
    selectedContacts: "निवडले",
    contactsSelected: "{count} संपर्क निवडले",
    onsiteContact: "ऑनसाइट संपर्क"
  },
  alerts: {
    submitSuccess: "नोकरी यशस्वीरीत्या तयार केली!",
    submitFail: "नोकरी तयार करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा."
  }
};
const VI: JobWizardCopy = {
  nav: {
    step3: "Lịch trình",
    step1: "Định nghĩa công việc",
    step2: "Địa điểm và liên hệ",
    step4: "Yêu cầu, kỹ năng & ngoại ngữ",
    step5: "Chứng chỉ & tài liệu",
    step6: "Yêu cầu về trang phục",
    step7: "Tuyển chọn nhân viên",
    step8: "Xem xét và xác nhận"
  },
  common: {
    back: "Quay lại",
    next: "Tiếp theo",
    edit: "Chỉnh sửa",
    notSet: "Chưa đặt",
    selectContract: "Chọn loại hợp đồng",
    add: "Thêm",
    custom: "Tùy chỉnh",
    none: "Không có",
    loading: "Đang tải...",
    fixErrorsTitle: "Vui lòng sửa những lỗi sau trước khi tiếp tục:",
    selectIndustry: "Chọn ngành",
    selectIndustryFirst: "Chọn ngành trước",
    selectRole: "Chọn vai trò",
    certificationNeeded: "Cần có chứng chỉ",
    required: "Bắt buộc"
  },
  step1: {
    jobTitle: "Chức danh",
    jobRole: "Vai trò công việc",
    jobDescription: "Mô tả công việc",
    contractType: "Loại hợp đồng",
    titlePlaceholder: "e.g. Cộng tác viên bán hàng 80-100%",
    descriptionPlaceholder: "Mô tả vai trò, trách nhiệm và yêu cầu...",
    title: "Định nghĩa công việc",
    subtitle: "Xác định các thông tin cơ bản về tin tuyển dụng của bạn.",
    jobIndustry: "Ngành việc làm"
  },
  step3: {
    title: "Lịch trình",
    startDate: "Ngày bắt đầu",
    endDate: "Ngày kết thúc",
    wagePlaceholder: "Amount",
    days: {
      sun: "mặt trời",
      mon: "Thứ hai",
      tue: "thứ ba",
      wed: "Thứ tư",
      thu: "Thứ năm",
      fri: "Thứ sáu",
      sat: "Thứ bảy"
    },
    subtitle: "Xác định thời gian và thời gian công việc sẽ diễn ra.",
    recurringSchedule: "Lịch định kỳ",
    scheduleName: "Tên lịch trình (tùy chọn)",
    scheduleNamePlaceholder: "e.g. Ca sáng hàng tuần",
    shiftDays: "Ngày làm ca",
    dates: "Ngày",
    startTime: "Thời gian bắt đầu",
    endTime: "Thời gian kết thúc",
    unpaidBreak: "Tổng thời gian nghỉ không lương",
    preferSamePros: "Ưu tiên các chuyên gia giống nhau khi có thể",
    whenUnavailable: "Khi không có chuyên gia ưu tiên",
    whenUnavailableDifferent: "Chỉ định các chuyên gia khác nhau",
    whenUnavailableUnfilled: "Để trống ca làm việc",
    employeesNeeded: "Cần tuyển nhân viên",
    employeesPlaceholder: "Số lượng công nhân",
    wageAmount: "Số tiền lương",
    tipPercent: "Tiền tip (tùy chọn) % cơ sở",
    tipPercentPlaceholder: "e.g. 10, 15, 20",
    tipFixed: "Tiền tip (tùy chọn) số tiền cố định",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Thời gian nghỉ dự kiến:",
    expectedBreaksNone: "Không có",
    breakNoBreak: "Không nghỉ",
    dateAndTimes: "Ngày & giờ",
    addDates: "Thêm ngày",
    wageHourly: "Hàng giờ",
    wageDaily: "Hàng ngày"
  },
  step4: {
    requiredSkills: "Kỹ năng cần thiết",
    selectLanguage: "Chọn ngôn ngữ",
    jobDuties: "Nhiệm vụ công việc",
    additionalInstructions: "Hướng dẫn bổ sung",
    experienceOptions: {
      1: {
        label: "3 tháng",
        value: "3m"
      },
      2: {
        label: "6 tháng",
        value: "6m"
      },
      3: {
        label: "1 năm",
        value: "1 năm"
      },
      4: {
        label: "2 năm",
        value: "2năm"
      },
      5: {
        label: "3 năm",
        value: "3 năm"
      },
      7: {
        label: "5 năm",
        value: "5 năm"
      },
      8: {
        label: "Tùy chỉnh",
        value: "tùy chỉnh"
      },
      0: {
        value: "không có",
        label: "Không có kinh nghiệm"
      },
      6: {
        value: "4năm",
        label: "4 năm"
      }
    },
    expertiseColumn: "Trình độ chuyên môn",
    title: "Yêu cầu, kỹ năng & ngoại ngữ",
    subtitle: "Chỉ định những kỹ năng, kinh nghiệm và ngôn ngữ cần thiết cho công việc này.",
    requiredSkillsHint: "Được đề xuất cho vai trò công việc bạn đã chọn ở bước 1. Bạn có thể bổ sung các kỹ năng của riêng mình.",
    selectRoleFirst: "Chọn vai trò công việc ở Bước 1 để xem các kỹ năng hiện có cho vai trò này.",
    skillsLoadWarning: "Không thể tải kỹ năng từ máy chủ. Hãy thử lại hoặc thêm kỹ năng theo cách thủ công bên dưới.",
    chooseSkills: "Chọn kỹ năng (nhiều lựa chọn)",
    skillsSelected: "{count} kỹ năng đã được chọn",
    searchSkills: "Kỹ năng tìm kiếm...",
    noSkillsMatch: "Không có kỹ năng nào phù hợp với tìm kiếm của bạn.",
    addOwnSkill: "Thêm kỹ năng của riêng bạn",
    skillNamePlaceholder: "Nhập tên kỹ năng...",
    languages: "Ngôn ngữ",
    languagesHint: "Người lao động ngôn ngữ phải nói trong công việc này.",
    jobDutiesPlaceholder: "Liệt kê nhiệm vụ, trách nhiệm cụ thể...",
    additionalInstructionsPlaceholder: "Bất kỳ hướng dẫn bổ sung nào dành cho người lao động...",
    expertiseOptions: {
      0: {
        value: "same-job-title",
        label: "Đã từng làm việc với cùng chức danh"
      },
      1: {
        value: "vai trò tương tự",
        label: "Đã làm ở vai trò tương tự"
      },
      2: {
        value: "được đào tạo chính quy",
        label: "Được đào tạo chính quy"
      },
      3: {
        value: "một số kinh nghiệm",
        label: "Một số kinh nghiệm"
      },
      4: {
        value: "không có kinh nghiệm",
        label: "Chưa có kinh nghiệm / Sẵn sàng học hỏi"
      }
    },
    skillColumn: "Kỹ năng",
    experienceColumn: "Trải nghiệm",
    months: "tháng",
    years: "năm",
    certificationRequired: "(Yêu cầu chứng nhận)",
    loadingSkills: "Nạp kỹ năng..."
  },
  step5: {
    certificates: "Chứng chỉ",
    documents: "Hồ sơ cần thiết",
    drivingLicence: "Driving licence",
    title: "Chứng chỉ & tài liệu",
    subtitle: "Chọn các chứng chỉ và tài liệu cần thiết cho công việc này.",
    certificatesHint: "Người lao động có thể cần bằng chứng hoặc đào tạo trước khi bắt đầu.",
    noCertificates: "Không có chứng chỉ",
    documentsHint: "Danh tính, giấy phép lao động và các giấy tờ khác.",
    noDocuments: "Không có tài liệu",
    drivingLicenceHint: "Chỉ khi công việc yêu cầu có phương tiện đi lại.",
    noDrivingLicence: "Không cần bằng lái xe",
    education: "Giáo dục",
    departments: "Các phòng ban",
    references: "Cần tài liệu tham khảo",
    howManyReferences: "Có bao nhiêu tài liệu tham khảo",
    chooseCertificates: "Chọn chứng chỉ (chọn nhiều lựa chọn)",
    chooseDocuments: "Chọn tài liệu (chọn nhiều)",
    chooseLicence: "Chọn loại giấy phép lái xe (nhiều lựa chọn)",
    chooseEducation: "Chọn trình độ học vấn",
    chooseDepartments: "Chọn khoa",
    selectedCount: "{count} đã chọn",
    selectRoleHint: "Chọn vai trò công việc ở Bước 1 để tải chứng chỉ.",
    certificateNamePlaceholder: "Tên chứng chỉ",
    documentNamePlaceholder: "Tên tài liệu",
    departmentNamePlaceholder: "Tên bộ phận",
    selectRoleDocsHint: "Chọn vai trò công việc ở Bước 1 để xem tài liệu.",
    customRequired: "Bắt buộc",
    certificatesLoadFail: "Không tải được chứng chỉ. Kiểm tra xem bạn đã đăng nhập và API có sẵn hay không.",
    noCertificatesForRole: "Không có chứng chỉ nào được trả lại cho vai trò công việc này. Bạn có thể thêm chứng chỉ tùy chỉnh bên dưới.",
    documentsLoadFail: "Không tải được tài liệu. Kiểm tra xem bạn đã đăng nhập và API có sẵn hay không.",
    noDocumentsForRole: "Không có tài liệu nào được trả lại cho vai trò công việc này."
  },
  step8: {
    sections: {
      location: "Vị trí",
      jobDefinition: "Định nghĩa công việc",
      schedule: "Lịch trình & vị trí",
      requirements: "Yêu cầu",
      certificates: "Chứng chỉ & tài liệu",
      dress: "Yêu cầu về trang phục",
      staff: "Tuyển chọn nhân viên"
    },
    labels: {
      title: "Tiêu đề",
      description: "Mô tả",
      location: "Vị trí",
      address: "Địa chỉ",
      type: "Loại",
      recurring: "Định kỳ",
      days: "Ngày",
      wage: "Tiền lương",
      skills: "Kỹ năng",
      contact: "Liên hệ",
      range: "Phạm vi",
      dates: "Ngày",
      time: "Thời gian",
      break: "Nghỉ",
      employees: "Cần tuyển nhân viên",
      languages: "Ngôn ngữ",
      selected: "{count} đã chọn",
      certRequired: "chứng chỉ. bắt buộc"
    },
    title: "Xem xét và xác nhận",
    subtitle: "Xem lại tất cả thông tin chi tiết trước khi xác nhận tin tuyển dụng của bạn.",
    submit: "Xác nhận công việc",
    submitting: "Đang tạo..."
  },
  validation: {
    step7: {
      staffSelectionType: "Vui lòng chọn phương thức tuyển chọn nhân viên"
    },
    step1: {
      title: "Yêu cầu chức danh",
      selectedIndustryId: "Vui lòng chọn ngành",
      selectedRoleId: "Hãy chọn vai trò công việc",
      description: "Yêu cầu mô tả công việc",
      selectedContractTypeId: "Vui lòng chọn loại hợp đồng"
    },
    step2: {
      selectedAddressId: "Vui lòng chọn hoặc thêm địa điểm",
      workLocationName: "Yêu cầu tên địa điểm làm việc",
      workLocationStreet: "Cần có địa chỉ đường phố",
      selectedContactIds: "Vui lòng chọn ít nhất một liên hệ tại chỗ"
    },
    step3: {
      recurringStartDate: "Ngày bắt đầu là bắt buộc",
      recurringEndDate: "Ngày kết thúc là bắt buộc",
      recurringEndBeforeStart: "Ngày kết thúc phải trùng hoặc sau ngày bắt đầu",
      shiftDays: "Chọn ít nhất một ngày làm ca",
      selectedDates: "Vui lòng chọn ít nhất một ngày",
      scheduleStartTime: "Thời gian bắt đầu là bắt buộc",
      scheduleEndTime: "Cần có thời gian kết thúc",
      scheduleEndBeforeStart: "Thời gian kết thúc phải sau thời gian bắt đầu",
      totalUnpaidBreak: "Vui lòng chọn thời gian nghỉ giải lao",
      employeesNeeded: "Số lượng nhân viên là bắt buộc (tối thiểu 1)",
      wageAmount: "Yêu cầu số tiền lương"
    },
    step4: {
      selectedLanguages: "Vui lòng thêm ít nhất một ngôn ngữ"
    },
    step6: {
      selectedDressType: "Vui lòng chọn quy định về trang phục"
    }
  },
  shell: {
    kicker: "Tạo công việc",
    title: "Tạo công việc",
    subtitle: "Trình hướng dẫn từng bước",
    stepLabel: "Bước",
    exit: "Thoát",
    helpTitle: "Làm thế nào để đặt chỗ?",
    helpBody: "Tìm hiểu cách tạo đặt chỗ với các bước dễ thực hiện.",
    watchTutorial: "Xem hướng dẫn",
    supportTitle: "Bạn có thắc mắc về việc đặt chỗ?",
    contactSupport: "Liên hệ hỗ trợ",
    chatNow: "Trò chuyện ngay",
    or: "hoặc"
  },
  step2: {
    title: "Địa điểm & liên hệ",
    subtitle: "Đặt địa điểm làm việc và thông tin liên hệ tại chỗ.",
    selectWorkLocation: "Chọn địa điểm làm việc",
    selectLocation: "Chọn địa điểm",
    selectedLocation: "Địa điểm đã chọn",
    locationNotes: "Ghi chú vị trí/chỉ đường",
    locationNotesPlaceholder: "Thêm chỉ đường rõ ràng hoặc ghi chú quan trọng về vị trí...",
    entrance: "Lối vào",
    useBackDoor: "Sử dụng lối vào bằng cửa sau",
    useFrontDoor: "Sử dụng lối vào bằng cửa trước",
    meals: "Các bữa ăn",
    freeBreakfast: "Bữa sáng miễn phí",
    freeLunch: "Bữa trưa miễn phí",
    freeDinner: "Bữa tối miễn phí",
    onsiteContacts: "Liên hệ tại chỗ",
    selectContacts: "Chọn liên hệ...",
    selectedContacts: "đã chọn",
    contactsSelected: "{count} địa chỉ liên hệ đã được chọn",
    onsiteContact: "Liên hệ tại chỗ"
  },
  alerts: {
    submitSuccess: "Tạo công việc thành công!",
    submitFail: "Không tạo được việc làm. Vui lòng thử lại."
  }
};
const TE: JobWizardCopy = {
  nav: {
    step3: "షెడ్యూల్",
    step1: "ఉద్యోగ నిర్వచనం",
    step2: "స్థానం మరియు పరిచయం",
    step4: "అవసరాలు, నైపుణ్యాలు & భాష",
    step5: "సర్టిఫికెట్లు & పత్రాలు",
    step6: "డ్రెస్ అవసరాలు",
    step7: "సిబ్బంది ఎంపిక",
    step8: "సమీక్షించి నిర్ధారించండి"
  },
  common: {
    back: "వెనుకకు",
    next: "తదుపరి",
    edit: "సవరించు",
    notSet: "సెట్ చేయబడలేదు",
    selectContract: "కాంట్రాక్ట్ రకాన్ని ఎంచుకోండి",
    add: "జోడించు",
    custom: "అనుకూలమైనది",
    none: "ఏదీ కాదు",
    loading: "లోడ్ అవుతోంది...",
    fixErrorsTitle: "దయచేసి కొనసాగించే ముందు కింది వాటిని పరిష్కరించండి:",
    selectIndustry: "పరిశ్రమను ఎంచుకోండి",
    selectIndustryFirst: "మొదట పరిశ్రమను ఎంచుకోండి",
    selectRole: "ఒక పాత్రను ఎంచుకోండి",
    certificationNeeded: "సర్టిఫికేషన్ అవసరం",
    required: "అవసరం"
  },
  step1: {
    jobTitle: "ఉద్యోగ శీర్షిక",
    jobRole: "ఉద్యోగ పాత్ర",
    jobDescription: "ఉద్యోగ వివరణ",
    contractType: "కాంట్రాక్ట్ రకం",
    titlePlaceholder: "e.g. సేల్స్ అసోసియేట్ 80-100%",
    descriptionPlaceholder: "పాత్ర, బాధ్యతలు మరియు అవసరాలను వివరించండి...",
    title: "ఉద్యోగ నిర్వచనం",
    subtitle: "మీ ఉద్యోగ పోస్టింగ్ గురించి ప్రాథమిక సమాచారాన్ని నిర్వచించండి.",
    jobIndustry: "ఉద్యోగ పరిశ్రమ"
  },
  step3: {
    title: "షెడ్యూల్",
    startDate: "ప్రారంభ తేదీ",
    endDate: "ముగింపు తేదీ",
    wagePlaceholder: "Amount",
    days: {
      sun: "సూర్యుడు",
      mon: "సోమ",
      tue: "మంగళ",
      wed: "బుధ",
      thu: "గురు",
      fri: "శుక్ర",
      sat: "శని"
    },
    subtitle: "పని ఎప్పుడు మరియు ఎంతకాలం జరుగుతుందో నిర్వచించండి.",
    recurringSchedule: "పునరావృత షెడ్యూల్",
    scheduleName: "షెడ్యూల్ పేరు (ఐచ్ఛికం)",
    scheduleNamePlaceholder: "e.g. వీక్లీ మార్నింగ్ షిఫ్ట్",
    shiftDays: "షిఫ్ట్ రోజులు",
    dates: "తేదీలు",
    startTime: "ప్రారంభ సమయం",
    endTime: "ముగింపు సమయం",
    unpaidBreak: "మొత్తం చెల్లించని విరామం",
    preferSamePros: "వీలైనప్పుడు అదే నిపుణులకు ప్రాధాన్యత ఇవ్వండి",
    whenUnavailable: "ప్రాధాన్యమైన ప్రోస్ అందుబాటులో లేనప్పుడు",
    whenUnavailableDifferent: "వివిధ నిపుణులను కేటాయించండి",
    whenUnavailableUnfilled: "లీవ్ షిఫ్ట్ పూరించబడలేదు",
    employeesNeeded: "ఉద్యోగులు అవసరం",
    employeesPlaceholder: "కార్మికుల సంఖ్య",
    wageAmount: "వేతనం మొత్తం",
    tipPercent: "చిట్కా (ఐచ్ఛికం) బేస్ %",
    tipPercentPlaceholder: "e.g. 10, 15, 20",
    tipFixed: "చిట్కా (ఐచ్ఛికం) స్థిర మొత్తం",
    tipFixedPlaceholder: "0",
    expectedBreaks: "అంచనా విరామాలు:",
    expectedBreaksNone: "ఏదీ లేదు",
    breakNoBreak: "విరామం లేదు",
    dateAndTimes: "తేదీ & సమయాలు",
    addDates: "తేదీలను జోడించండి",
    wageHourly: "గంటకు",
    wageDaily: "రోజువారీ"
  },
  step4: {
    requiredSkills: "అవసరమైన నైపుణ్యాలు",
    selectLanguage: "భాషను ఎంచుకోండి",
    jobDuties: "ఉద్యోగ విధులు",
    additionalInstructions: "అదనపు సూచనలు",
    experienceOptions: {
      1: {
        label: "3 నెలలు",
        value: "3మీ"
      },
      2: {
        label: "6 నెలలు",
        value: "6మీ"
      },
      3: {
        label: "1 సంవత్సరం",
        value: "1సం"
      },
      4: {
        label: "2 సంవత్సరాలు",
        value: "2సం"
      },
      5: {
        label: "3 సంవత్సరాలు",
        value: "3సం"
      },
      7: {
        label: "5 సంవత్సరాలు",
        value: "5సం"
      },
      8: {
        label: "అనుకూలమైనది",
        value: "కస్టమ్"
      },
      0: {
        value: "ఏదీ లేదు",
        label: "అనుభవం లేదు"
      },
      6: {
        value: "4సం",
        label: "4 సంవత్సరాలు"
      }
    },
    expertiseColumn: "నైపుణ్యం స్థాయి",
    title: "అవసరాలు, నైపుణ్యాలు & భాష",
    subtitle: "ఈ ఉద్యోగానికి ఏ నైపుణ్యాలు, అనుభవం మరియు భాషలు అవసరమో పేర్కొనండి.",
    requiredSkillsHint: "1వ దశలో మీరు ఎంచుకున్న ఉద్యోగ పాత్ర కోసం సూచించారు. మీరు మీ స్వంత నైపుణ్యాలను జోడించవచ్చు.",
    selectRoleFirst: "ఈ పాత్ర కోసం అందుబాటులో ఉన్న నైపుణ్యాలను చూడటానికి దశ 1లో ఉద్యోగ పాత్రను ఎంచుకోండి.",
    skillsLoadWarning: "స్కిల్స్ సర్వర్ నుండి లోడ్ కాలేదు. మళ్లీ ప్రయత్నించండి లేదా దిగువన మాన్యువల్‌గా నైపుణ్యాలను జోడించండి.",
    chooseSkills: "నైపుణ్యాలను ఎంచుకోండి (బహుళ ఎంపిక)",
    skillsSelected: "{count} నైపుణ్యం(లు) ఎంచుకోబడ్డాయి",
    searchSkills: "శోధన నైపుణ్యాలు...",
    noSkillsMatch: "మీ శోధనకు సరిపోలే నైపుణ్యాలు లేవు.",
    addOwnSkill: "మీ స్వంత నైపుణ్యాన్ని జోడించండి",
    skillNamePlaceholder: "రకం నైపుణ్యం పేరు...",
    languages: "భాషలు",
    languagesHint: "భాషా కార్మికులు తప్పనిసరిగా ఈ ఉద్యోగంపై మాట్లాడాలి.",
    jobDutiesPlaceholder: "నిర్దిష్ట పనులు మరియు బాధ్యతలను జాబితా చేయండి...",
    additionalInstructionsPlaceholder: "కార్మికులకు ఏవైనా అదనపు సూచనలు...",
    expertiseOptions: {
      0: {
        value: "అదే-ఉద్యోగం-శీర్షిక",
        label: "ఇంతకు ముందు ఇదే ఉద్యోగ శీర్షికతో పని చేసారు"
      },
      1: {
        value: "ఇలాంటి-పాత్ర",
        label: "ఇలాంటి పాత్రలో పనిచేశారు"
      },
      2: {
        value: "అధికారికంగా-శిక్షణ పొందినవారు",
        label: "అధికారికంగా శిక్షణ పొందారు"
      },
      3: {
        value: "కొంత-అనుభవం",
        label: "కొంత అనుభవం"
      },
      4: {
        value: "అనుభవం లేదు",
        label: "అనుభవం లేదు / నేర్చుకోవడానికి ఇష్టపడరు"
      }
    },
    skillColumn: "నైపుణ్యం",
    experienceColumn: "అనుభవం",
    months: "నెలలు",
    years: "సంవత్సరాలు",
    certificationRequired: "(ధృవీకరణ అవసరం)",
    loadingSkills: "లోడింగ్ నైపుణ్యాలు..."
  },
  step5: {
    certificates: "సర్టిఫికెట్లు",
    documents: "అవసరమైన పత్రాలు",
    drivingLicence: "Driving licence",
    title: "సర్టిఫికెట్లు & డాక్యుమెంట్లు",
    subtitle: "ఈ ఉద్యోగం కోసం అవసరమైన సర్టిఫికేట్‌లు మరియు పత్రాలను ఎంచుకోండి.",
    certificatesHint: "ప్రారంభించే ముందు కార్మికులకు ప్రూఫ్ లేదా శిక్షణ అవసరం కావచ్చు.",
    noCertificates: "ప్రమాణపత్రాలు లేవు",
    documentsHint: "గుర్తింపు, పని అనుమతి మరియు ఇతర వ్రాతపని.",
    noDocuments: "పత్రాలు లేవు",
    drivingLicenceHint: "ఉద్యోగానికి వాహనం అవసరమైతే మాత్రమే.",
    noDrivingLicence: "డ్రైవింగ్ లైసెన్స్ అవసరం లేదు",
    education: "విద్య",
    departments: "విభాగాలు",
    references: "సూచనలు అవసరం",
    howManyReferences: "ఎన్ని సూచనలు",
    chooseCertificates: "ప్రమాణపత్రాలను ఎంచుకోండి (బహుళ ఎంపిక)",
    chooseDocuments: "పత్రాలను ఎంచుకోండి (బహుళ ఎంపిక)",
    chooseLicence: "డ్రైవింగ్ లైసెన్స్ రకాలను ఎంచుకోండి (బహుళ ఎంపిక)",
    chooseEducation: "విద్యా స్థాయిలను ఎంచుకోండి",
    chooseDepartments: "విభాగాలను ఎంచుకోండి",
    selectedCount: "{count} ఎంచుకోబడింది",
    selectRoleHint: "సర్టిఫికేట్‌లను లోడ్ చేయడానికి దశ 1లో ఉద్యోగ పాత్రను ఎంచుకోండి.",
    certificateNamePlaceholder: "సర్టిఫికెట్ పేరు",
    documentNamePlaceholder: "పత్రం పేరు",
    departmentNamePlaceholder: "డిపార్ట్‌మెంట్ పేరు",
    selectRoleDocsHint: "పత్రాలను చూడటానికి దశ 1లో ఉద్యోగ పాత్రను ఎంచుకోండి.",
    customRequired: "అవసరం",
    certificatesLoadFail: "ప్రమాణపత్రాలను లోడ్ చేయడంలో విఫలమైంది. మీరు సైన్ ఇన్ చేశారని మరియు API అందుబాటులో ఉందో లేదో తనిఖీ చేయండి.",
    noCertificatesForRole: "ఈ ఉద్యోగ పాత్ర కోసం ఏ సర్టిఫికెట్‌లు తిరిగి ఇవ్వబడలేదు. మీరు దిగువ అనుకూల ప్రమాణపత్రాన్ని జోడించవచ్చు.",
    documentsLoadFail: "పత్రాలను లోడ్ చేయడంలో విఫలమైంది. మీరు సైన్ ఇన్ చేశారని మరియు API అందుబాటులో ఉందో లేదో తనిఖీ చేయండి.",
    noDocumentsForRole: "ఈ ఉద్యోగ పాత్ర కోసం ఎలాంటి పత్రాలు తిరిగి ఇవ్వబడలేదు."
  },
  step8: {
    sections: {
      location: "స్థానం",
      jobDefinition: "ఉద్యోగ నిర్వచనం",
      schedule: "షెడ్యూల్ & స్థానాలు",
      requirements: "అవసరాలు",
      certificates: "సర్టిఫికెట్లు & పత్రాలు",
      dress: "డ్రెస్ అవసరాలు",
      staff: "సిబ్బంది ఎంపిక"
    },
    labels: {
      title: "శీర్షిక",
      description: "వివరణ",
      location: "స్థానం",
      address: "చిరునామా",
      type: "రకం",
      recurring: "పునరావృతం",
      days: "రోజులు",
      wage: "వేతనం",
      skills: "నైపుణ్యాలు",
      contact: "సంప్రదించండి",
      range: "శ్రేణి",
      dates: "తేదీలు",
      time: "సమయం",
      break: "బ్రేక్",
      employees: "ఉద్యోగులు అవసరం",
      languages: "భాషలు",
      selected: "{count} ఎంచుకోబడింది",
      certRequired: "సర్ట్. అవసరం"
    },
    title: "సమీక్ష & నిర్ధారించండి",
    subtitle: "మీ ఉద్యోగ పోస్టింగ్‌ని నిర్ధారించే ముందు అన్ని వివరాలను సమీక్షించండి.",
    submit: "ఉద్యోగాన్ని నిర్ధారించండి",
    submitting: "సృష్టిస్తోంది..."
  },
  validation: {
    step7: {
      staffSelectionType: "దయచేసి సిబ్బంది ఎంపిక పద్ధతిని ఎంచుకోండి"
    },
    step1: {
      title: "ఉద్యోగ శీర్షిక అవసరం",
      selectedIndustryId: "దయచేసి పరిశ్రమను ఎంచుకోండి",
      selectedRoleId: "దయచేసి ఉద్యోగ పాత్రను ఎంచుకోండి",
      description: "ఉద్యోగ వివరణ అవసరం",
      selectedContractTypeId: "దయచేసి కాంట్రాక్ట్ రకాన్ని ఎంచుకోండి"
    },
    step2: {
      selectedAddressId: "దయచేసి స్థానాన్ని ఎంచుకోండి లేదా జోడించండి",
      workLocationName: "వర్క్ లొకేషన్ పేరు అవసరం",
      workLocationStreet: "వీధి చిరునామా అవసరం",
      selectedContactIds: "దయచేసి కనీసం ఒక ఆన్‌సైట్ పరిచయాన్ని ఎంచుకోండి"
    },
    step3: {
      recurringStartDate: "ప్రారంభ తేదీ అవసరం",
      recurringEndDate: "ముగింపు తేదీ అవసరం",
      recurringEndBeforeStart: "ముగింపు తేదీ తప్పనిసరిగా ప్రారంభ తేదీ లేదా తర్వాత ఉండాలి",
      shiftDays: "కనీసం ఒక షిఫ్ట్ రోజుని ఎంచుకోండి",
      selectedDates: "దయచేసి కనీసం ఒక తేదీని ఎంచుకోండి",
      scheduleStartTime: "ప్రారంభ సమయం అవసరం",
      scheduleEndTime: "ముగింపు సమయం అవసరం",
      scheduleEndBeforeStart: "ముగింపు సమయం తప్పనిసరిగా ప్రారంభ సమయం తర్వాత ఉండాలి",
      totalUnpaidBreak: "దయచేసి విరామం వ్యవధిని ఎంచుకోండి",
      employeesNeeded: "ఉద్యోగుల సంఖ్య అవసరం (నిమి 1)",
      wageAmount: "వేతనం మొత్తం అవసరం"
    },
    step4: {
      selectedLanguages: "దయచేసి కనీసం ఒక భాషను జోడించండి"
    },
    step6: {
      selectedDressType: "దయచేసి దుస్తుల కోడ్‌ను ఎంచుకోండి"
    }
  },
  shell: {
    kicker: "ఉద్యోగాన్ని సృష్టించండి",
    title: "ఉద్యోగాన్ని సృష్టించండి",
    subtitle: "దశల వారీ విజార్డ్",
    stepLabel: "దశ",
    exit: "నిష్క్రమించు",
    helpTitle: "ఎలా బుక్ చేసుకోవాలి?",
    helpBody: "సులభంగా అనుసరించగల దశలతో బుకింగ్‌ను ఎలా సృష్టించాలో తెలుసుకోండి.",
    watchTutorial: "ట్యుటోరియల్ చూడండి",
    supportTitle: "బుకింగ్ గురించి ప్రశ్నలు ఉన్నాయా?",
    contactSupport: "మద్దతును సంప్రదించండి",
    chatNow: "ఇప్పుడే చాట్ చేయండి",
    or: "లేదా"
  },
  step2: {
    title: "స్థానం & పరిచయం",
    subtitle: "పని స్థానాన్ని మరియు ఆన్‌సైట్ సంప్రదింపు సమాచారాన్ని సెట్ చేయండి.",
    selectWorkLocation: "పని స్థానాన్ని ఎంచుకోండి",
    selectLocation: "ఒక స్థానాన్ని ఎంచుకోండి",
    selectedLocation: "ఎంచుకున్న స్థానం",
    locationNotes: "స్థాన గమనికలు / దిశలు",
    locationNotesPlaceholder: "స్థానం గురించి స్పష్టమైన ఆదేశాలు లేదా ముఖ్యమైన గమనికలను జోడించండి...",
    entrance: "ప్రవేశం",
    useBackDoor: "వెనుక తలుపు ప్రవేశాన్ని ఉపయోగించండి",
    useFrontDoor: "ముందు తలుపు ప్రవేశాన్ని ఉపయోగించండి",
    meals: "భోజనాలు",
    freeBreakfast: "ఉచిత అల్పాహారం",
    freeLunch: "ఉచిత భోజనం",
    freeDinner: "ఉచిత విందు",
    onsiteContacts: "ఆన్‌సైట్ పరిచయాలు",
    selectContacts: "పరిచయాలను ఎంచుకోండి...",
    selectedContacts: "ఎంచుకోబడింది",
    contactsSelected: "{count} పరిచయం(లు) ఎంచుకోబడ్డాయి",
    onsiteContact: "ఆన్‌సైట్ పరిచయం"
  },
  alerts: {
    submitSuccess: "జాబ్ విజయవంతంగా సృష్టించబడింది!",
    submitFail: "ఉద్యోగాన్ని సృష్టించడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి."
  }
};
const SW: JobWizardCopy = {
  nav: {
    step3: "Ratiba",
    step1: "Ufafanuzi wa kazi",
    step2: "Mahali na mwasiliani",
    step4: "Mahitaji, ujuzi na lugha",
    step5: "Vyeti na hati",
    step6: "Mahitaji ya mavazi",
    step7: "Uteuzi wa wafanyikazi",
    step8: "Kagua na uthibitishe"
  },
  common: {
    back: "Nyuma",
    next: "Inayofuata",
    edit: "Hariri",
    notSet: "Haijawekwa",
    selectContract: "Chagua aina ya mkataba",
    add: "Ongeza",
    custom: "Custom",
    none: "Hakuna",
    loading: "Inapakia...",
    fixErrorsTitle: "Tafadhali rekebisha yafuatayo kabla ya kuendelea:",
    selectIndustry: "Chagua sekta",
    selectIndustryFirst: "Chagua sekta kwanza",
    selectRole: "Chagua jukumu",
    certificationNeeded: "Uthibitisho unahitajika",
    required: "Inahitajika"
  },
  step1: {
    jobTitle: "Jina la kazi",
    jobRole: "Jukumu la kazi",
    jobDescription: "Maelezo ya kazi",
    contractType: "Aina ya mkataba",
    titlePlaceholder: "k.m. Mshirika wa Uuzaji 80-100%",
    descriptionPlaceholder: "Eleza jukumu, majukumu na mahitaji...",
    title: "Ufafanuzi wa kazi",
    subtitle: "Fafanua maelezo ya msingi kuhusu uchapishaji wako wa kazi.",
    jobIndustry: "Tasnia ya kazi"
  },
  step3: {
    title: "Ratiba",
    startDate: "Tarehe ya kuanza",
    endDate: "Tarehe ya mwisho",
    wagePlaceholder: "Amount",
    days: {
      sun: "Jua",
      mon: "Mon",
      tue: "Jumanne",
      wed: "Jumatano",
      thu: "Alhamisi",
      fri: "Ijumaa",
      sat: "Sat"
    },
    subtitle: "Fafanua ni lini na muda gani kazi itafanyika.",
    recurringSchedule: "Ratiba inayojirudia",
    scheduleName: "Jina la ratiba (si lazima)",
    scheduleNamePlaceholder: "k.m. Mabadiliko ya asubuhi ya kila wiki",
    shiftDays: "Siku za kubadilisha",
    dates: "Tarehe",
    startTime: "Saa ya kuanza",
    endTime: "Saa ya mwisho",
    unpaidBreak: "Jumla ya mapumziko ambayo hayajalipwa",
    preferSamePros: "Pendelea wataalamu sawa inapowezekana",
    whenUnavailable: "Wakati wataalamu wanaopendekezwa hawapatikani",
    whenUnavailableDifferent: "Wape wataalamu tofauti",
    whenUnavailableUnfilled: "Ocha zamu bila kujazwa",
    employeesNeeded: "Wafanyikazi wanahitajika",
    employeesPlaceholder: "Idadi ya wafanyakazi",
    wageAmount: "Kiasi cha mshahara",
    tipPercent: "Kidokezo (si lazima) % ya msingi",
    tipPercentPlaceholder: "k.m. 10, 15, 20",
    tipFixed: "Kidokezo (si lazima) kiasi kisichobadilika",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Mapumziko yanayotarajiwa:",
    expectedBreaksNone: "Hakuna",
    breakNoBreak: "Hakuna mapumziko",
    dateAndTimes: "Tarehe na saa",
    addDates: "Ongeza tarehe",
    wageHourly: "Kila saa",
    wageDaily: "Kila siku"
  },
  step4: {
    requiredSkills: "Ujuzi unaohitajika",
    selectLanguage: "Chagua lugha",
    jobDuties: "Kazi za kazi",
    additionalInstructions: "Maelekezo ya ziada",
    experienceOptions: {
      1: {
        label: "miezi 3",
        value: "3m"
      },
      2: {
        label: "miezi 6",
        value: "6m"
      },
      3: {
        label: "1 mwaka",
        value: "1 mwaka"
      },
      4: {
        label: "miaka 2",
        value: "2 miaka"
      },
      5: {
        label: "miaka 3",
        value: "miaka 3"
      },
      7: {
        label: "miaka 5",
        value: "miaka 5"
      },
      8: {
        label: "Custom",
        value: "desturi"
      },
      0: {
        value: "hakuna",
        label: "Hakuna uzoefu"
      },
      6: {
        value: "4 miaka",
        label: "miaka 4"
      }
    },
    expertiseColumn: "Kiwango cha utaalamu",
    title: "Mahitaji, ujuzi na lugha",
    subtitle: "Bainisha ujuzi, uzoefu na lugha zipi zinazohitajika kwa kazi hii.",
    requiredSkillsHint: "Imependekezwa kwa jukumu la kazi ulilochagua katika hatua ya 1. Unaweza kuongeza ujuzi wako mwenyewe.",
    selectRoleFirst: "Chagua jukumu la kazi katika Hatua ya 1 ili kuona ujuzi unaopatikana wa jukumu hili.",
    skillsLoadWarning: "Ujuzi haukuweza kupakiwa kutoka kwa seva. Jaribu tena au uongeze ujuzi wewe mwenyewe hapa chini.",
    chooseSkills: "Chagua ujuzi (chagua nyingi)",
    skillsSelected: "{count} ujuzi umechaguliwa",
    searchSkills: "Tafuta ujuzi...",
    noSkillsMatch: "Hakuna ujuzi unaolingana na utafutaji wako.",
    addOwnSkill: "Ongeza ujuzi wako mwenyewe",
    skillNamePlaceholder: "Chapa jina la ujuzi...",
    languages: "Lugha",
    languagesHint: "Wafanyikazi wa lugha lazima wazungumzie kazi hii.",
    jobDutiesPlaceholder: "Orodhesha kazi na majukumu mahususi...",
    additionalInstructionsPlaceholder: "Maelekezo yoyote ya ziada kwa wafanyakazi...",
    expertiseOptions: {
      0: {
        value: "cheo-sawa-kazi",
        label: "Nilifanya kazi hapo awali na jina sawa la kazi"
      },
      1: {
        value: "jukumu-sawa",
        label: "Alifanya kazi katika jukumu sawa"
      },
      2: {
        value: "umefunzwa rasmi",
        label: "Kufunzwa rasmi"
      },
      3: {
        value: "uzoefu fulani",
        label: "Tajriba fulani"
      },
      4: {
        value: "kutokuwa na uzoefu",
        label: "Hakuna uzoefu / Nia ya kujifunza"
      }
    },
    skillColumn: "Ujuzi",
    experienceColumn: "Uzoefu",
    months: "miezi",
    years: "miaka",
    certificationRequired: "(Uthibitisho unahitajika)",
    loadingSkills: "Ujuzi wa kupakia..."
  },
  step5: {
    certificates: "Vyeti",
    documents: "Nyaraka zinazohitajika",
    drivingLicence: "Driving licence",
    title: "Vyeti na hati",
    subtitle: "Chagua vyeti na hati zinazohitajika kwa kazi hii.",
    certificatesHint: "Wafanyikazi wa uthibitisho au mafunzo wanaweza kuhitaji kabla ya kuanza.",
    noCertificates: "Hakuna vyeti",
    documentsHint: "Kitambulisho, kibali cha kufanya kazi na makaratasi mengine.",
    noDocuments: "Hakuna hati",
    drivingLicenceHint: "Ikiwa tu kazi inahitaji gari.",
    noDrivingLicence: "Hakuna leseni ya kuendesha gari inahitajika",
    education: "Elimu",
    departments: "Idara",
    references: "Marejeleo yanahitajika",
    howManyReferences: "Marejeleo ngapi",
    chooseCertificates: "Chagua vyeti (chagua nyingi)",
    chooseDocuments: "Chagua hati (chagua nyingi)",
    chooseLicence: "Chagua aina za leseni ya kuendesha gari (chaguo nyingi)",
    chooseEducation: "Chagua viwango vya elimu",
    chooseDepartments: "Chagua idara",
    selectedCount: "{count} imechaguliwa",
    selectRoleHint: "Chagua jukumu la kazi katika Hatua ya 1 ili kupakia vyeti.",
    certificateNamePlaceholder: "Jina la cheti",
    documentNamePlaceholder: "Jina la hati",
    departmentNamePlaceholder: "Jina la Idara",
    selectRoleDocsHint: "Chagua jukumu la kazi katika Hatua ya 1 ili kuona hati.",
    customRequired: "Inahitajika",
    certificatesLoadFail: "Imeshindwa kupakia vyeti. Hakikisha kuwa umeingia na API inapatikana.",
    noCertificatesForRole: "Hakuna vyeti vilivyorejeshwa kwa jukumu hili la kazi. Unaweza kuongeza cheti maalum hapa chini.",
    documentsLoadFail: "Imeshindwa kupakia hati. Hakikisha kuwa umeingia na API inapatikana.",
    noDocumentsForRole: "Hakuna hati zilizorejeshwa kwa jukumu hili la kazi."
  },
  step8: {
    sections: {
      location: "Eneo",
      jobDefinition: "Ufafanuzi wa kazi",
      schedule: "Ratiba na nafasi",
      requirements: "Mahitaji",
      certificates: "Vyeti na hati",
      dress: "Mahitaji ya mavazi",
      staff: "Uteuzi wa wafanyikazi"
    },
    labels: {
      title: "Kichwa",
      description: "Maelezo",
      location: "Eneo",
      address: "Anwani",
      type: "Aina",
      recurring: "Inajirudia",
      days: "Siku",
      wage: "Mshahara",
      skills: "Ujuzi",
      contact: "Wasiliana",
      range: "Msururu",
      dates: "Tarehe",
      time: "Wakati",
      break: "Mapumziko",
      employees: "Wafanyikazi wanahitajika",
      languages: "Lugha",
      selected: "{count} imechaguliwa",
      certRequired: "cheti. inahitajika"
    },
    title: "Kagua na uthibitishe",
    subtitle: "Kagua maelezo yote kabla ya kuthibitisha uchapishaji wako wa kazi.",
    submit: "Thibitisha kazi",
    submitting: "Inaunda..."
  },
  validation: {
    step7: {
      staffSelectionType: "Tafadhali chagua mbinu ya kuchagua wafanyakazi"
    },
    step1: {
      title: "Jina la kazi linahitajika",
      selectedIndustryId: "Tafadhali chagua sekta",
      selectedRoleId: "Tafadhali chagua jukumu la kazi",
      description: "Maelezo ya kazi yanahitajika",
      selectedContractTypeId: "Tafadhali chagua aina ya mkataba"
    },
    step2: {
      selectedAddressId: "Tafadhali chagua au ongeza eneo",
      workLocationName: "Jina la eneo la kazi linahitajika",
      workLocationStreet: "Anwani ya mtaa inahitajika",
      selectedContactIds: "Tafadhali chagua angalau anwani moja ya tovuti"
    },
    step3: {
      recurringStartDate: "Tarehe ya kuanza inahitajika",
      recurringEndDate: "Tarehe ya mwisho inahitajika",
      recurringEndBeforeStart: "Tarehe ya mwisho lazima iwe tarehe ya kuanza au baada ya hapo",
      shiftDays: "Chagua angalau siku moja ya zamu",
      selectedDates: "Tafadhali chagua angalau tarehe moja",
      scheduleStartTime: "Saa ya kuanza inahitajika",
      scheduleEndTime: "Saa ya mwisho inahitajika",
      scheduleEndBeforeStart: "Saa ya mwisho lazima iwe baada ya muda wa kuanza",
      totalUnpaidBreak: "Tafadhali chagua muda wa mapumziko",
      employeesNeeded: "Inahitajika idadi ya wafanyikazi (dakika 1)",
      wageAmount: "Kiasi cha mshahara kinahitajika"
    },
    step4: {
      selectedLanguages: "Tafadhali ongeza angalau lugha moja"
    },
    step6: {
      selectedDressType: "Tafadhali chagua msimbo wa mavazi"
    }
  },
  shell: {
    kicker: "Unda kazi",
    title: "Tengeneza Kazi",
    subtitle: "Mchawi wa hatua kwa hatua",
    stepLabel: "Hatua",
    exit: "Ondoka",
    helpTitle: "Jinsi ya kuweka nafasi?",
    helpBody: "Jifunze jinsi ya kuweka nafasi kwa kutumia hatua rahisi kufuata.",
    watchTutorial: "Tazama mafunzo",
    supportTitle: "Maswali kuhusu kuhifadhi nafasi?",
    contactSupport: "Wasiliana na usaidizi",
    chatNow: "Ongea sasa",
    or: "au"
  },
  step2: {
    title: "Mahali na mwasiliani",
    subtitle: "Weka eneo la kazi na maelezo ya mawasiliano ya tovuti.",
    selectWorkLocation: "Chagua eneo la kazi",
    selectLocation: "Chagua eneo",
    selectedLocation: "Eneo lililochaguliwa",
    locationNotes: "Maelezo / maelekezo ya eneo",
    locationNotesPlaceholder: "Ongeza maelekezo wazi au vidokezo muhimu kuhusu eneo...",
    entrance: "Kiingilio",
    useBackDoor: "Tumia mlango wa nyuma wa mlango",
    useFrontDoor: "Tumia mlango wa mbele",
    meals: "Milo",
    freeBreakfast: "Kiamsha kinywa bila malipo",
    freeLunch: "Chakula cha mchana bila malipo",
    freeDinner: "Chakula cha jioni bila malipo",
    onsiteContacts: "Anwani za tovuti",
    selectContacts: "Chagua anwani...",
    selectedContacts: "imechaguliwa",
    contactsSelected: "{count} anwani zimechaguliwa",
    onsiteContact: "Mwasiliani wa tovuti"
  },
  alerts: {
    submitSuccess: "Kazi imeundwa!",
    submitFail: "Imeshindwa kuunda kazi. Tafadhali jaribu tena."
  }
};
const HA: JobWizardCopy = {
  nav: {
    step3: "Jadawalin",
    step1: "Ma'anar aiki",
    step2: "Location da lamba",
    step4: "Bukatun, basira & harshe",
    step5: "Takaddun shaida & takardu",
    step6: "Buƙatun sutura",
    step7: "Zabin ma'aikata",
    step8: "Bita da tabbatarwa"
  },
  common: {
    back: "Back",
    next: "Na gaba",
    edit: "Gyara",
    notSet: "Ba a saita ba",
    selectContract: "Zaɓi nau'in kwangila",
    add: "Ƙara",
    custom: "Custom",
    none: "Babu",
    loading: "Loading...",
    fixErrorsTitle: "Don Allah a gyara wadannan kafin a ci gaba:",
    selectIndustry: "Zaɓi masana'antu",
    selectIndustryFirst: "Zaɓi masana'antu tukuna",
    selectRole: "Zaɓi rawa",
    certificationNeeded: "Takaddar da ake bukata",
    required: "Abukata"
  },
  step1: {
    jobTitle: "Takin Aiki\n⟦3 misali. Abokin Ciniki 80-100%",
    jobRole: "Matsayin aiki",
    jobDescription: "Bayanin aiki",
    contractType: "Nau'in kwangila",
    titlePlaceholder: "misali Abokin Ciniki 80-100%",
    descriptionPlaceholder: "Bayyana rawar, nauyi da buƙatun...",
    title: "Ma'anar aiki",
    subtitle: "Tana mahimman bayanai game da aika aikinku.",
    jobIndustry: "Masana'antar aiki"
  },
  step3: {
    title: "Jadawalin",
    startDate: "Taron farawa\n⟦24 misali. 4 Jan",
    endDate: "Ƙarshen kwanan wata",
    wagePlaceholder: "Adadin",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Kayyade lokacin da kuma tsawon lokacin da aikin zai gudana.",
    recurringSchedule: "Tsarin maimaituwa",
    scheduleName: "Sunan jadawalin (na zaɓi)\n⟦2 misali. Canjin safiya na mako-mako",
    scheduleNamePlaceholder: "misali Canjin safiya na mako-mako",
    shiftDays: "Kwanaki na canjawa",
    dates: "Dates",
    startTime: "Lokacin farawa",
    endTime: "Karshen lokaci",
    unpaidBreak: "Jimlar hutun da ba a biya ba",
    preferSamePros: "Fi son ƙwararru iri ɗaya idan zai yiwu",
    whenUnavailable: "Lokacin da ba a samu ribobi da aka fi so ba",
    whenUnavailableDifferent: "Bayan kwararru daban-daban",
    whenUnavailableUnfilled: "A barin aiki ba a cika ba",
    employeesNeeded: "Ma'aikata da ake bukata",
    employeesPlaceholder: "Yawan ma'aikata",
    wageAmount: "Yawan albashi",
    tipPercent: "Tip (na zaɓi)% na tushe\n⟦16 misali. 10, 15, 20",
    tipPercentPlaceholder: "misali 10, 15, 20",
    tipFixed: "Tip (na zaɓi) ƙayyadadden adadin\n18⃣0",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Fatan hutu:",
    expectedBreaksNone: "Babu",
    breakNoBreak: "Ba hutu",
    dateAndTimes: "Kwanan wata & lokuta",
    addDates: "Ƙara kwanakin",
    wageHourly: "Sa'a",
    wageDaily: "Kullum"
  },
  step4: {
    requiredSkills: "Dabarun da ake buƙata",
    selectLanguage: "Zaɓi harshe",
    jobDuties: "Ayyukan aiki",
    additionalInstructions: "Ƙarin umarni",
    experienceOptions: {
      1: {
        label: "3 watanni",
        value: "3m"
      },
      2: {
        label: "6 watanni",
        value: "6m"
      },
      3: {
        label: "1 shekara",
        value: "1 shekara"
      },
      4: {
        label: "2 shekaru",
        value: "2 shekara\n7 shekaru 3\n8 shekaru 4"
      },
      5: {
        label: "3 shekaru",
        value: "shekara 3"
      },
      7: {
        label: "5 shekaru",
        value: "5 shekara\n⟦11"
      },
      8: {
        label: "Custom",
        value: "al'ada"
      },
      0: {
        value: "babu",
        label: "Babu kwarewa"
      },
      6: {
        value: "shekara 4",
        label: "4 shekaru"
      }
    },
    expertiseColumn: "Matsayin gwaninta",
    title: "Bukatu, basira & harshe",
    subtitle: "Tafiye waɗanne ƙwarewa, ƙwarewa, da harsuna ake buƙata don wannan aikin.",
    requiredSkillsHint: "An ba da shawarar aikin aikin da kuka zaɓa a mataki na 1. Kuna iya ƙara ƙwarewar ku.",
    selectRoleFirst: "Zaɓa rawar aiki a Mataki na 1 don ganin ƙwarewar da ake da ita don wannan rawar.",
    skillsLoadWarning: "Ba za a iya loda gwaninta daga uwar garken ba. Sake gwadawa ko ƙara ƙwarewa da hannu a ƙasa.",
    chooseSkills: "Zaɓi ƙwarewa (multi-zaɓi)",
    skillsSelected: "{ƙidaya} fasaha(s) da aka zaɓa",
    searchSkills: "Kwarewar neman...",
    noSkillsMatch: "Babu fasaha da ta dace da bincikenku.",
    addOwnSkill: "Ƙara ƙwarewar ku",
    skillNamePlaceholder: "Buga gwaninta sunan...",
    languages: "Harsuna",
    languagesHint: "Ma'aikatan yare dole ne suyi magana akan wannan aikin.",
    jobDutiesPlaceholder: "Lissafi takamaiman ayyuka da nauyi...",
    additionalInstructionsPlaceholder: "Duk wani ƙarin umarni ga ma'aikata...",
    expertiseOptions: {
      0: {
        value: "wa-lakabin aiki-daya",
        label: "Ya yi aiki kafin da taken aiki iri daya"
      },
      1: {
        value: "mi makamancin rawar",
        label: "Yayi aiki a irin wannan rawar"
      },
      2: {
        value: "ma horarwa",
        label: "Tsarin horarwa"
      },
      3: {
        value: "wa-kwarewa",
        label: "Wasu kwarewa\n⟦24 ⟧no-kwarewa"
      },
      4: {
        value: "babu-kwarewa",
        label: "Babu gogewa / Son koyo"
      }
    },
    skillColumn: "Kware",
    experienceColumn: "Kwarewa\n⟦14 watanni\n⟦15 shekaru",
    months: "watanni",
    years: "shekaru",
    certificationRequired: "(Takaddar da ake bukata)",
    loadingSkills: "Kwarewar lodawa..."
  },
  step5: {
    certificates: "Takaddun shaida",
    documents: "Takardun da ake buƙata",
    drivingLicence: "Driving licence",
    title: "Takaddun shaida & takardu",
    subtitle: "Zaɓi takaddun shaida da takaddun da ake buƙata don wannan aikin.",
    certificatesHint: "Tabbaci ko ma'aikatan horarwa na iya buƙata kafin farawa.",
    noCertificates: "Babu takaddun shaida",
    documentsHint: "Shaida, izinin aiki, da sauran takardun aiki.",
    noDocuments: "Babu takardu",
    drivingLicenceHint: "Sai idan aikin yana buƙatar abin hawa.",
    noDrivingLicence: "Ba a buƙatar lasisin tuƙi",
    education: "Ilimi",
    departments: "Yan Sashe",
    references: "Waɗanda ake bukata",
    howManyReferences: "Nawa ne nassoshi",
    chooseCertificates: "Zaɓi takaddun shaida (multi-zaɓi)",
    chooseDocuments: "Zaɓi takardu (zaɓi da yawa)",
    chooseLicence: "Zaɓi nau'ikan lasisin tuƙi (zaɓi da yawa)",
    chooseEducation: "Zabi matakan ilimi",
    chooseDepartments: "Zabi sassan\nAn zaɓa ⟦10⟧{ƙidaya}",
    selectedCount: "An zaɓi {count}",
    selectRoleHint: "Zaɓa aikin aiki a Mataki na 1 don loda takaddun shaida.",
    certificateNamePlaceholder: "Takarda Sunan",
    documentNamePlaceholder: "Sunan takarda",
    departmentNamePlaceholder: "Sunan sashen",
    selectRoleDocsHint: "Zaɓa aikin aiki a Mataki na 1 don ganin takardu.",
    customRequired: "Abukata",
    certificatesLoadFail: "An kasa loda takaddun shaida. Bincika cewa an shiga kuma API ɗin yana nan.",
    noCertificatesForRole: "Ba a dawo da satifiket na wannan aikin ba. Kuna iya ƙara takaddun shaida na al'ada a ƙasa.",
    documentsLoadFail: "An kasa loda takardu. Bincika cewa an shiga kuma API ɗin yana nan.",
    noDocumentsForRole: "Babu wani takaddun da aka dawo don wannan aikin."
  },
  step8: {
    sections: {
      location: "Lokaci",
      jobDefinition: "Ma'anar aiki",
      schedule: "Jadawalin & matsayi",
      requirements: "Bukatun",
      certificates: "Takaddun shaida & takardu",
      dress: "Buƙatun sutura",
      staff: "Zaɓin ma'aikata"
    },
    labels: {
      title: "Take",
      description: "Bayani",
      location: "Lokaci",
      address: "Adireshi",
      type: "Nau'i",
      recurring: "Maimaitawa\nAmincewar EFT 10\nKasafin kudi 11",
      days: "Kwanaki",
      wage: "wa Albashi\n⟦14 misali. CHF 30 / awa",
      skills: "Ƙwarewa",
      contact: "A tuntube\n⟦5 ⟧Range\n⟦6 ⟧Dates",
      range: "Rage",
      dates: "Kwanan wata",
      time: "Lokaci\n⟦8 Break",
      break: "Karya",
      employees: "Ma'aikata da ake bukata",
      languages: "Harsuna\nAn zaɓa ⟦11⟧{ƙidaya}\n⟦12⃣ cert. ake bukata",
      selected: "An zaɓi {count}",
      certRequired: "takardar shaida. ake bukata"
    },
    title: "Bita & tabbatarwa",
    subtitle: "Bita duk cikakkun bayanai kafin tabbatar da aikinku.",
    submit: "Tabbatar da aiki",
    submitting: "Kirkira..."
  },
  validation: {
    step7: {
      staffSelectionType: "Don Allah a zaɓi hanyar zaɓin ma'aikata"
    },
    step1: {
      title: "Ana buƙatar taken aiki",
      selectedIndustryId: "Don Allah a zaɓi masana'antu",
      selectedRoleId: "Don Allah a zaɓi rawar aiki",
      description: "Ana buƙatar bayanin aikin",
      selectedContractTypeId: "Don Allah a zaɓi nau'in kwangila"
    },
    step2: {
      selectedAddressId: "Don Allah zaɓi ko ƙara wuri",
      workLocationName: "Ana buƙatar sunan wurin aiki\nAna buƙatar adireshin titi",
      workLocationStreet: "Ana buƙatar adireshin titi",
      selectedContactIds: "Da fatan za a zaɓi aƙalla lamba ɗaya a wurin\nAna buƙatar ranar farawa ⟦1"
    },
    step3: {
      recurringStartDate: "Ana buƙatar ranar farawa",
      recurringEndDate: "Ana buƙatar ranar ƙarshe",
      recurringEndBeforeStart: "Karshen ƙarshen dole ne ya kasance a kan ko bayan ranar farawa",
      shiftDays: "Zaɓi aƙalla rana guda",
      selectedDates: "Don Allah a zaɓi aƙalla kwanan wata",
      scheduleStartTime: "Ana buƙatar lokacin farawa",
      scheduleEndTime: "Ƙarshen lokacin ana buƙatar",
      scheduleEndBeforeStart: "Karshen lokacin dole ne ya kasance bayan lokacin farawa",
      totalUnpaidBreak: "Don Allah a zaɓi lokacin hutu\nAna buƙatar adadin ma'aikata ⟦10 (min 1)",
      employeesNeeded: "Ana buƙatar adadin ma'aikata (minti 1)",
      wageAmount: "Ana buƙatar adadin albashi"
    },
    step4: {
      selectedLanguages: "Don Allah a ƙara aƙalla harshe ɗaya"
    },
    step6: {
      selectedDressType: "Don Allah a zaɓi lambar tufafi"
    }
  },
  shell: {
    kicker: "Ƙirƙiri aiki",
    title: "Ƙirƙiri Ayuba",
    subtitle: "Mayen mataki-mataki",
    stepLabel: "Taki",
    exit: "Fita",
    helpTitle: "Yaya ake booking?",
    helpBody: "Koyi yadda ake ƙirƙirar booking tare da sauƙi bi matakai.",
    watchTutorial: "Kallon koyarwa",
    supportTitle: "Tambayoyi game da booking?",
    contactSupport: "Tallafin tuntuɓar",
    chatNow: "Tattaunawa yanzu\n⟦11 ko",
    or: "ko"
  },
  step2: {
    title: "Location & contact",
    subtitle: "Saita wurin aiki da bayanin tuntuɓar wurin.",
    selectWorkLocation: "Zaɓi wurin aiki",
    selectLocation: "Zaɓi wuri",
    selectedLocation: "Zaɓaɓɓen wuri",
    locationNotes: "Bayanan kula / kwatance",
    locationNotesPlaceholder: "Ƙara bayyanannun kwatance ko mahimman bayanai game da wurin...",
    entrance: "Shiga",
    useBackDoor: "Yi amfani da ƙofar baya",
    useFrontDoor: "Yi amfani da ƙofar gaba\n⟦15",
    meals: "Abinci",
    freeBreakfast: "karin kumallo kyauta",
    freeLunch: "Abincin rana kyauta\n⟦18 ⟧ Abincin dare kyauta",
    freeDinner: "Abincin dare kyauta",
    onsiteContacts: "Tambayoyin yanar gizo",
    selectContacts: "Zaɓi lambobin sadarwa...",
    selectedContacts: "wanda aka zaba",
    contactsSelected: "{ƙidaya} adireshi da aka zaɓa",
    onsiteContact: "Tambaya ta yanar gizo"
  },
  alerts: {
    submitSuccess: "A yi nasara cikin nasara!",
    submitFail: "An kasa samar da aikin yi. Da fatan za a sake gwadawa."
  }
};
const IT: JobWizardCopy = {
  nav: {
    step3: "Programma",
    step1: "Definizione del lavoro",
    step2: "Posizione e contatti",
    step4: "Requisiti, competenze e lingua",
    step5: "Certificati e documenti",
    step6: "Requisiti di abbigliamento",
    step7: "Selezione del personale",
    step8: "Rivedi e conferma"
  },
  common: {
    back: "Back",
    next: "Avanti",
    edit: "Modifica",
    notSet: "Non impostato",
    selectContract: "Seleziona il tipo di contratto",
    add: "Add",
    custom: "Personalizzato",
    none: "Nessuno",
    loading: "Caricamento in corso...",
    fixErrorsTitle: "Prima di continuare, correggere quanto segue:",
    selectIndustry: "Seleziona un settore",
    selectIndustryFirst: "Seleziona prima un settore",
    selectRole: "Seleziona un ruolo",
    certificationNeeded: "Certificazione necessaria",
    required: "Obbligatorio"
  },
  step1: {
    jobTitle: "Titolo professionale",
    jobRole: "Ruolo lavorativo",
    jobDescription: "Descrizione del lavoro",
    contractType: "Tipologia contratto",
    titlePlaceholder: "ad es. Addetto alle vendite 80-100%",
    descriptionPlaceholder: "Descrivere il ruolo, le responsabilità e i requisiti...",
    title: "Definizione del lavoro",
    subtitle: "Definisci le informazioni di base sul tuo annuncio di lavoro.",
    jobIndustry: "Settore del lavoro"
  },
  step3: {
    title: "Programma",
    startDate: "Data di inizio",
    endDate: "Data di fine",
    wagePlaceholder: "Importo",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Definire quando e per quanto tempo si svolgeranno i lavori.",
    recurringSchedule: "Programma ricorrente",
    scheduleName: "Nome programma (facoltativo)",
    scheduleNamePlaceholder: "ad es. Turno settimanale mattutino",
    shiftDays: "Giorni a turni",
    dates: "Date",
    startTime: "Ora di inizio",
    endTime: "Ora di fine",
    unpaidBreak: "Pausa totale non retribuita",
    preferSamePros: "Preferire gli stessi professionisti quando possibile",
    whenUnavailable: "Quando i professionisti preferiti non sono disponibili",
    whenUnavailableDifferent: "Assegna diversi professionisti",
    whenUnavailableUnfilled: "Lascia il turno vuoto",
    employeesNeeded: "C'è bisogno di dipendenti",
    employeesPlaceholder: "Numero di lavoratori",
    wageAmount: "Importo salariale",
    tipPercent: "Suggerimento (facoltativo)% della base",
    tipPercentPlaceholder: "ad es. 10, 15, 20",
    tipFixed: "Importo fisso della mancia (facoltativo).",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Pause previste:",
    expectedBreaksNone: "Nessuno",
    breakNoBreak: "Nessuna pausa",
    dateAndTimes: "Data e ora",
    addDates: "Aggiungi date",
    wageHourly: "Ogni ora",
    wageDaily: "Giornaliero"
  },
  step4: {
    requiredSkills: "Competenze richieste",
    selectLanguage: "Seleziona la lingua",
    jobDuties: "Mansioni lavorative",
    additionalInstructions: "Istruzioni aggiuntive",
    experienceOptions: {
      1: {
        label: "3 mesi",
        value: "3m"
      },
      2: {
        label: "6 mesi",
        value: "6m"
      },
      3: {
        label: "1 anno",
        value: "1 anno"
      },
      4: {
        label: "2 anni",
        value: "2 anni"
      },
      5: {
        label: "3 anni",
        value: "3 anni"
      },
      7: {
        label: "5 anni",
        value: "5 anni"
      },
      8: {
        label: "Personalizzato",
        value: "personalizzato"
      },
      0: {
        value: "nessuno",
        label: "Nessuna esperienza"
      },
      6: {
        value: "4 anni",
        label: "4 anni"
      }
    },
    expertiseColumn: "Livello di competenza",
    title: "Requisiti, competenze e lingua",
    subtitle: "Specificare quali competenze, esperienza e lingue sono richieste per questo lavoro.",
    requiredSkillsHint: "Suggerito per il ruolo lavorativo che hai scelto nel passaggio 1. Puoi aggiungere le tue competenze.",
    selectRoleFirst: "Seleziona un ruolo lavorativo nel passaggio 1 per vedere le competenze disponibili per questo ruolo.",
    skillsLoadWarning: "Impossibile caricare le competenze dal server. Riprova o aggiungi manualmente le competenze di seguito.",
    chooseSkills: "Scegli abilità (selezione multipla)",
    skillsSelected: "{count} abilità selezionate",
    searchSkills: "Capacità di ricerca...",
    noSkillsMatch: "Nessuna competenza corrisponde alla tua ricerca.",
    addOwnSkill: "Aggiungi la tua abilità",
    skillNamePlaceholder: "Digita il nome dell'abilità...",
    languages: "Lingue",
    languagesHint: "I lavoratori delle lingue devono parlare in questo lavoro.",
    jobDutiesPlaceholder: "Elencare compiti e responsabilità specifici...",
    additionalInstructionsPlaceholder: "Eventuali istruzioni aggiuntive per i lavoratori...",
    expertiseOptions: {
      0: {
        value: "stesso titolo professionale",
        label: "Ho lavorato in precedenza con lo stesso titolo lavorativo"
      },
      1: {
        value: "ruolo simile",
        label: "Ha lavorato in un ruolo simile"
      },
      2: {
        value: "formalmente formato",
        label: "Formalmente addestrato"
      },
      3: {
        value: "qualche-esperienza",
        label: "Un po' di esperienza"
      },
      4: {
        value: "nessuna esperienza",
        label: "Nessuna esperienza/Disponibilità ad imparare"
      }
    },
    skillColumn: "Abilità",
    experienceColumn: "Esperienza",
    months: "mesi",
    years: "anni",
    certificationRequired: "(Certificazione richiesta)",
    loadingSkills: "Caricamento abilità..."
  },
  step5: {
    certificates: "Certificati",
    documents: "Documenti richiesti",
    drivingLicence: "Driving licence",
    title: "Certificati e documenti",
    subtitle: "Seleziona i certificati e i documenti richiesti per questo lavoro.",
    certificatesHint: "Prove o formazione che potrebbero essere necessarie ai lavoratori prima di iniziare.",
    noCertificates: "Nessun certificato",
    documentsHint: "Identità, permesso di lavoro e altri documenti.",
    noDocuments: "Nessun documento",
    drivingLicenceHint: "Solo se il lavoro richiede un veicolo.",
    noDrivingLicence: "Non è necessaria la patente di guida",
    education: "Istruzione",
    departments: "Dipartimenti",
    references: "Referenze necessarie",
    howManyReferences: "Quanti riferimenti",
    chooseCertificates: "Scegli i certificati (selezione multipla)",
    chooseDocuments: "Scegli documenti (selezione multipla)",
    chooseLicence: "Scegli il tipo di patente di guida (selezione multipla)",
    chooseEducation: "Scegli i livelli di istruzione",
    chooseDepartments: "Scegli i dipartimenti",
    selectedCount: "{count} selezionato",
    selectRoleHint: "Seleziona un ruolo lavorativo nel passaggio 1 per caricare i certificati.",
    certificateNamePlaceholder: "Nome del certificato",
    documentNamePlaceholder: "Nome del documento",
    departmentNamePlaceholder: "Nome del dipartimento",
    selectRoleDocsHint: "Seleziona un ruolo lavorativo nel passaggio 1 per visualizzare i documenti.",
    customRequired: "Obbligatorio",
    certificatesLoadFail: "Impossibile caricare i certificati. Verifica di aver effettuato l'accesso e che l'API sia disponibile.",
    noCertificatesForRole: "Nessun certificato restituito per questo ruolo lavorativo. Puoi aggiungere un certificato personalizzato di seguito.",
    documentsLoadFail: "Impossibile caricare i documenti. Verifica di aver effettuato l'accesso e che l'API sia disponibile.",
    noDocumentsForRole: "Nessun documento restituito per questo ruolo lavorativo."
  },
  step8: {
    sections: {
      location: "Posizione",
      jobDefinition: "Definizione del lavoro",
      schedule: "Programma e posizioni",
      requirements: "Requisiti",
      certificates: "Certificati e documenti",
      dress: "Requisiti di abbigliamento",
      staff: "Selezione del personale"
    },
    labels: {
      title: "Titolo",
      description: "Descrizione",
      location: "Posizione",
      address: "Address",
      type: "Digita",
      recurring: "Ricorrente",
      days: "Days",
      wage: "Salario",
      skills: "Abilità",
      contact: "Contatto",
      range: "Intervallo",
      dates: "Date",
      time: "Ora",
      break: "Pausa",
      employees: "C'è bisogno di dipendenti",
      languages: "Lingue",
      selected: "{count} selezionato",
      certRequired: "cert. richiesto"
    },
    title: "Rivedi e conferma",
    subtitle: "Rivedi tutti i dettagli prima di confermare l'annuncio di lavoro.",
    submit: "Conferma lavoro",
    submitting: "Creazione..."
  },
  validation: {
    step7: {
      staffSelectionType: "Seleziona un metodo di selezione del personale"
    },
    step1: {
      title: "Il titolo di lavoro è obbligatorio",
      selectedIndustryId: "Seleziona un settore",
      selectedRoleId: "Seleziona un ruolo lavorativo",
      description: "La descrizione del lavoro è obbligatoria",
      selectedContractTypeId: "Seleziona un tipo di contratto"
    },
    step2: {
      selectedAddressId: "Seleziona o aggiungi una posizione",
      workLocationName: "Il nome del luogo di lavoro è obbligatorio",
      workLocationStreet: "L'indirizzo è obbligatorio",
      selectedContactIds: "Seleziona almeno un contatto in loco"
    },
    step3: {
      recurringStartDate: "La data di inizio è obbligatoria",
      recurringEndDate: "La data di fine è obbligatoria",
      recurringEndBeforeStart: "La data di fine deve essere uguale o successiva alla data di inizio",
      shiftDays: "Seleziona almeno un giorno di turno",
      selectedDates: "Seleziona almeno una data",
      scheduleStartTime: "L'ora di inizio è obbligatoria",
      scheduleEndTime: "L'ora di fine è obbligatoria",
      scheduleEndBeforeStart: "L'ora di fine deve essere successiva all'ora di inizio",
      totalUnpaidBreak: "Seleziona una durata della pausa",
      employeesNeeded: "È richiesto il numero di dipendenti (min 1)",
      wageAmount: "L'importo dello stipendio è richiesto"
    },
    step4: {
      selectedLanguages: "Aggiungi almeno una lingua"
    },
    step6: {
      selectedDressType: "Seleziona un codice di abbigliamento"
    }
  },
  shell: {
    kicker: "Crea lavoro",
    title: "Crea lavoro",
    subtitle: "Procedura guidata passo passo",
    stepLabel: "Passaggio",
    exit: "Esci",
    helpTitle: "Come prenotare?",
    helpBody: "Scopri come creare una prenotazione con passaggi facili da seguire.",
    watchTutorial: "Guarda il tutorial",
    supportTitle: "Domande sulla prenotazione?",
    contactSupport: "Contatta l'assistenza",
    chatNow: "Chatta ora",
    or: "o"
  },
  step2: {
    title: "Posizione e contatti",
    subtitle: "Imposta il luogo di lavoro e le informazioni di contatto in loco.",
    selectWorkLocation: "Seleziona il luogo di lavoro",
    selectLocation: "Seleziona una posizione",
    selectedLocation: "Posizione selezionata",
    locationNotes: "Note sulla posizione/indicazioni",
    locationNotesPlaceholder: "Aggiungi indicazioni chiare o note importanti sulla posizione...",
    entrance: "Ingresso",
    useBackDoor: "Usa l'ingresso dalla porta sul retro",
    useFrontDoor: "Utilizza l'ingresso dalla porta principale",
    meals: "Pasti",
    freeBreakfast: "Colazione libera",
    freeLunch: "Pranzo libero",
    freeDinner: "Cena libera",
    onsiteContacts: "Contatti in sede",
    selectContacts: "Seleziona contatti...",
    selectedContacts: "selezionato",
    contactsSelected: "{count} contatto/i selezionato/i",
    onsiteContact: "Contatto in loco"
  },
  alerts: {
    submitSuccess: "Lavoro creato con successo!",
    submitFail: "Impossibile creare il lavoro. Per favore riprova."
  }
};
const PL: JobWizardCopy = {
  nav: {
    step3: "Harmonogram",
    step1: "Definicja stanowiska",
    step2: "Lokalizacja i kontakt",
    step4: "Wymagania, umiejętności i język",
    step5: "Certyfikaty i dokumenty",
    step6: "Wymagania dotyczące ubioru",
    step7: "Dobór personelu",
    step8: "Przejrzyj i potwierdź"
  },
  common: {
    back: "Back",
    next: "Następny",
    edit: "Edytuj",
    notSet: "Nie ustawiono",
    selectContract: "Wybierz rodzaj umowy",
    add: "Add",
    custom: "Niestandardowe",
    none: "Brak",
    loading: "Ładowanie...",
    fixErrorsTitle: "Przed kontynuowaniem napraw następujące elementy:",
    selectIndustry: "Wybierz branżę",
    selectIndustryFirst: "Najpierw wybierz branżę",
    selectRole: "Wybierz rolę",
    certificationNeeded: "Potrzebny certyfikat",
    required: "Wymagane"
  },
  step1: {
    jobTitle: "Stanowisko",
    jobRole: "Rola zawodowa",
    jobDescription: "Opis stanowiska",
    contractType: "Rodzaj umowy",
    titlePlaceholder: "np. Sprzedawca 80-100%",
    descriptionPlaceholder: "Opisz rolę, obowiązki i wymagania...",
    title: "Definicja stanowiska",
    subtitle: "Określ podstawowe informacje dotyczące Twojego ogłoszenia o pracę.",
    jobIndustry: "Branża pracy"
  },
  step3: {
    title: "Harmonogram",
    startDate: "Data rozpoczęcia",
    endDate: "Data zakończenia",
    wagePlaceholder: "Kwota",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Określ, kiedy i jak długo będzie wykonywana praca.",
    recurringSchedule: "Harmonogram powtarzający się",
    scheduleName: "Nazwa harmonogramu (opcjonalnie)",
    scheduleNamePlaceholder: "np. Cotygodniowa poranna zmiana",
    shiftDays: "Dni zmianowe",
    dates: "Daty",
    startTime: "Czas rozpoczęcia",
    endTime: "Czas zakończenia",
    unpaidBreak: "Całkowita bezpłatna przerwa",
    preferSamePros: "Jeśli to możliwe, preferuj tych samych specjalistów",
    whenUnavailable: "Kiedy preferowani profesjonaliści są niedostępni",
    whenUnavailableDifferent: "Przydziel różnych specjalistów",
    whenUnavailableUnfilled: "Pozostaw zmianę niewypełnioną",
    employeesNeeded: "Potrzebni pracownicy",
    employeesPlaceholder: "Liczba pracowników",
    wageAmount: "Wysokość wynagrodzenia",
    tipPercent: "Napiwek (opcjonalnie) % bazy",
    tipPercentPlaceholder: "np. 10, 15, 20",
    tipFixed: "Napiwek (opcjonalnie) stała kwota",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Przewidywane przerwy:",
    expectedBreaksNone: "Brak",
    breakNoBreak: "Bez przerwy",
    dateAndTimes: "Data i godzina",
    addDates: "Dodaj daty",
    wageHourly: "Co godzinę",
    wageDaily: "Codziennie"
  },
  step4: {
    requiredSkills: "Wymagane umiejętności",
    selectLanguage: "Wybierz język",
    jobDuties: "Obowiązki zawodowe",
    additionalInstructions: "Dodatkowe instrukcje",
    experienceOptions: {
      1: {
        label: "3 miesiące",
        value: "3m"
      },
      2: {
        label: "6 miesięcy",
        value: "6m"
      },
      3: {
        label: "1 rok",
        value: "1 rok"
      },
      4: {
        label: "2 lata",
        value: "2 lata"
      },
      5: {
        label: "3 lata",
        value: "3 lata"
      },
      7: {
        label: "5 lat",
        value: "5 lat"
      },
      8: {
        label: "Niestandardowe",
        value: "niestandardowe"
      },
      0: {
        value: "żaden",
        label: "Brak doświadczenia"
      },
      6: {
        value: "4 lata",
        label: "4 lata"
      }
    },
    expertiseColumn: "Poziom wiedzy",
    title: "Wymagania, umiejętności i język",
    subtitle: "Określ, jakie umiejętności, doświadczenie i języki są wymagane na tym stanowisku.",
    requiredSkillsHint: "Sugerowane dla stanowiska, które wybrałeś w kroku 1. Możesz dodać własne umiejętności.",
    selectRoleFirst: "Wybierz rolę w kroku 1, aby zobaczyć dostępne umiejętności dla tej roli.",
    skillsLoadWarning: "Nie można załadować umiejętności z serwera. Spróbuj ponownie lub dodaj umiejętności ręcznie poniżej.",
    chooseSkills: "Wybierz umiejętności (wybór wielokrotny)\nWybrano ⟦7⟧{count} umiejętności",
    skillsSelected: "Wybrano umiejętności: {count}",
    searchSkills: "Umiejętności wyszukiwania...",
    noSkillsMatch: "Brak umiejętności pasujących do Twojego wyszukiwania.",
    addOwnSkill: "Dodaj własne umiejętności",
    skillNamePlaceholder: "Wpisz nazwę umiejętności...",
    languages: "Języki",
    languagesHint: "Języki, którymi pracownicy muszą posługiwać się na tym stanowisku.",
    jobDutiesPlaceholder: "Wymień konkretne zadania i obowiązki...",
    additionalInstructionsPlaceholder: "Wszelkie dodatkowe instrukcje dla pracowników...",
    expertiseOptions: {
      0: {
        value: "to samo stanowisko",
        label: "Pracowałeś wcześniej na tym samym stanowisku"
      },
      1: {
        value: "podobna rola",
        label: "Pracowałem na podobnym stanowisku"
      },
      2: {
        value: "formalnie przeszkolony",
        label: "Formalnie przeszkolony"
      },
      3: {
        value: "trochę doświadczenia",
        label: "Trochę doświadczenia"
      },
      4: {
        value: "brak doświadczenia",
        label: "Brak doświadczenia / Chęć nauki"
      }
    },
    skillColumn: "Umiejętność",
    experienceColumn: "Doświadczenie",
    months: "miesięcy",
    years: "lat",
    certificationRequired: "(wymagany certyfikat)",
    loadingSkills: "Ładowanie umiejętności..."
  },
  step5: {
    certificates: "Certyfikaty",
    documents: "Wymagane dokumenty",
    drivingLicence: "Driving licence",
    title: "Certyfikaty i dokumenty",
    subtitle: "Wybierz wymagane certyfikaty i dokumenty dla tej pracy.",
    certificatesHint: "Przed rozpoczęciem pracy pracownicy mogą potrzebować sprawdzenia lub szkolenia.",
    noCertificates: "Brak certyfikatów",
    documentsHint: "Tożsamość, pozwolenie na pracę i inne dokumenty.",
    noDocuments: "Brak dokumentów",
    drivingLicenceHint: "Tylko jeśli praca wymaga pojazdu.",
    noDrivingLicence: "Nie jest wymagane prawo jazdy",
    education: "Edukacja",
    departments: "Wydziały",
    references: "Potrzebne referencje",
    howManyReferences: "Ile referencji",
    chooseCertificates: "Wybierz certyfikaty (wybór wielokrotny)",
    chooseDocuments: "Wybierz dokumenty (wybór wielokrotny)",
    chooseLicence: "Wybierz rodzaj prawa jazdy (wybór wielokrotny)",
    chooseEducation: "Wybierz poziomy wykształcenia",
    chooseDepartments: "Wybierz działy\nWybrano ⟦10⟧{count}",
    selectedCount: "Wybrano {count}",
    selectRoleHint: "Wybierz rolę w kroku 1, aby załadować certyfikaty.",
    certificateNamePlaceholder: "Nazwa certyfikatu",
    documentNamePlaceholder: "Nazwa dokumentu",
    departmentNamePlaceholder: "Nazwa działu",
    selectRoleDocsHint: "Wybierz stanowisko w kroku 1, aby zobaczyć dokumenty.",
    customRequired: "Wymagane",
    certificatesLoadFail: "Nie udało się załadować certyfikatów. Sprawdź, czy jesteś zalogowany i czy interfejs API jest dostępny.",
    noCertificatesForRole: "Nie zwrócono żadnych certyfikatów dla tego stanowiska. Poniżej możesz dodać niestandardowy certyfikat.",
    documentsLoadFail: "Nie udało się załadować dokumentów. Sprawdź, czy jesteś zalogowany i czy interfejs API jest dostępny.",
    noDocumentsForRole: "Nie zwrócono żadnych dokumentów dla tego stanowiska."
  },
  step8: {
    sections: {
      location: "Lokalizacja",
      jobDefinition: "Definicja stanowiska",
      schedule: "Harmonogram i stanowiska",
      requirements: "Wymagania",
      certificates: "Certyfikaty i dokumenty",
      dress: "Wymagania dotyczące ubioru",
      staff: "Dobór personelu"
    },
    labels: {
      title: "Tytuł",
      description: "Opis",
      location: "Lokalizacja",
      address: "Address",
      type: "Wpisz",
      recurring: "Powtarzające się",
      days: "Days",
      wage: "Wynagrodzenie",
      skills: "Umiejętności",
      contact: "Kontakt",
      range: "Zasięg",
      dates: "Daty",
      time: "Czas",
      break: "Przerwa",
      employees: "Potrzebni pracownicy",
      languages: "Języki\nWybrano ⟦11⟧{count}",
      selected: "Wybrano {count}",
      certRequired: "cert. wymagane"
    },
    title: "Sprawdź i potwierdź",
    subtitle: "Przejrzyj wszystkie szczegóły przed zatwierdzeniem ogłoszenia o pracę.",
    submit: "Potwierdź pracę",
    submitting: "Tworzenie..."
  },
  validation: {
    step7: {
      staffSelectionType: "Proszę wybrać metodę doboru personelu"
    },
    step1: {
      title: "Stanowisko jest wymagane",
      selectedIndustryId: "Proszę wybrać branżę",
      selectedRoleId: "Proszę wybrać stanowisko",
      description: "Wymagany jest opis stanowiska",
      selectedContractTypeId: "Proszę wybrać rodzaj umowy"
    },
    step2: {
      selectedAddressId: "Wybierz lub dodaj lokalizację",
      workLocationName: "Nazwa lokalizacji pracy jest wymagana",
      workLocationStreet: "Adres jest wymagany",
      selectedContactIds: "Proszę wybrać przynajmniej jeden kontakt na miejscu"
    },
    step3: {
      recurringStartDate: "Data rozpoczęcia jest wymagana",
      recurringEndDate: "Data zakończenia jest wymagana",
      recurringEndBeforeStart: "Data zakończenia musi przypadać w dniu rozpoczęcia lub później",
      shiftDays: "Wybierz przynajmniej jeden dzień zmianowy",
      selectedDates: "Proszę wybrać przynajmniej jedną datę",
      scheduleStartTime: "Wymagany jest czas rozpoczęcia",
      scheduleEndTime: "Wymagany jest czas zakończenia",
      scheduleEndBeforeStart: "Czas zakończenia musi być późniejszy niż czas rozpoczęcia",
      totalUnpaidBreak: "Proszę wybrać czas trwania przerwy",
      employeesNeeded: "Wymagana liczba pracowników (min 1)",
      wageAmount: "Wymagana jest wysokość wynagrodzenia"
    },
    step4: {
      selectedLanguages: "Proszę dodać przynajmniej jeden język"
    },
    step6: {
      selectedDressType: "Proszę wybrać strój"
    }
  },
  shell: {
    kicker: "Utwórz pracę",
    title: "Utwórz pracę",
    subtitle: "Kreator krok po kroku",
    stepLabel: "Krok",
    exit: "Wyjdź",
    helpTitle: "Jak dokonać rezerwacji?",
    helpBody: "Dowiedz się, jak utworzyć rezerwację, wykonując proste kroki.",
    watchTutorial: "Obejrzyj samouczek",
    supportTitle: "Masz pytania dotyczące rezerwacji?",
    contactSupport: "Skontaktuj się z pomocą techniczną",
    chatNow: "Porozmawiaj teraz",
    or: "or"
  },
  step2: {
    title: "Lokalizacja i kontakt",
    subtitle: "Ustaw lokalizację pracy i dane kontaktowe na miejscu.",
    selectWorkLocation: "Wybierz lokalizację pracy",
    selectLocation: "Wybierz lokalizację",
    selectedLocation: "Wybrana lokalizacja",
    locationNotes: "Notatki o lokalizacji / wskazówki",
    locationNotesPlaceholder: "Dodaj jasne wskazówki lub ważne uwagi dotyczące lokalizacji...",
    entrance: "Wejście",
    useBackDoor: "Użyj tylnego wejścia",
    useFrontDoor: "Korzystaj z wejścia frontowego",
    meals: "Posiłki",
    freeBreakfast: "Śniadanie gratis",
    freeLunch: "Darmowy lunch",
    freeDinner: "Darmowa kolacja",
    onsiteContacts: "Kontakty na miejscu",
    selectContacts: "Wybierz kontakty...",
    selectedContacts: "wybrano\nWybrano ⟦22⟧{count} kontaktów",
    contactsSelected: "Wybrano {count} kontaktów",
    onsiteContact: "Kontakt na miejscu"
  },
  alerts: {
    submitSuccess: "Praca została utworzona pomyślnie!",
    submitFail: "Nie udało się utworzyć pracy. Spróbuj ponownie."
  }
};
const UK: JobWizardCopy = {
  nav: {
    step3: "Розклад",
    step1: "Визначення роботи",
    step2: "Місцезнаходження та контакт",
    step4: "Вимоги, навички та мова",
    step5: "Сертифікати та документи",
    step6: "Вимоги до одягу",
    step7: "Підбір персоналу",
    step8: "Перегляньте та підтвердьте"
  },
  common: {
    back: "Back",
    next: "Далі",
    edit: "Редагувати",
    notSet: "Не встановлено",
    selectContract: "Виберіть тип контракту",
    add: "Add",
    custom: "Custom",
    none: "Жодного",
    loading: "Завантаження...",
    fixErrorsTitle: "Перш ніж продовжити, виправте наступне:",
    selectIndustry: "Виберіть галузь",
    selectIndustryFirst: "Спочатку виберіть галузь",
    selectRole: "Виберіть роль",
    certificationNeeded: "Потрібна сертифікація",
    required: "Обов’язково"
  },
  step1: {
    jobTitle: "Посада",
    jobRole: "Посадова роль",
    jobDescription: "Посадова інструкція",
    contractType: "Тип контракту",
    titlePlaceholder: "напр. Продавець 80-100%",
    descriptionPlaceholder: "Опишіть роль, обов'язки та вимоги...",
    title: "Визначення роботи",
    subtitle: "Визначте основну інформацію про вашу вакансію.",
    jobIndustry: "Індустрія роботи"
  },
  step3: {
    title: "Розклад",
    startDate: "Дата початку",
    endDate: "Дата закінчення",
    wagePlaceholder: "Сума",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Визначте, коли і як довго буде проходити робота.",
    recurringSchedule: "Повторюваний графік",
    scheduleName: "Назва розкладу (необов'язково)",
    scheduleNamePlaceholder: "напр. Тижнева ранкова зміна",
    shiftDays: "Дні зміни",
    dates: "Фініки",
    startTime: "Час початку",
    endTime: "Час закінчення",
    unpaidBreak: "Повна неоплачувана перерва",
    preferSamePros: "Надавайте перевагу тим самим професіоналам, коли це можливо",
    whenUnavailable: "Коли бажані профі недоступні",
    whenUnavailableDifferent: "Призначте різних професіоналів",
    whenUnavailableUnfilled: "Залишити зміну незаповненою",
    employeesNeeded: "Потрібні працівники",
    employeesPlaceholder: "Кількість робітників",
    wageAmount: "Розмір заробітної плати",
    tipPercent: "Чайові (необов'язково) % від бази",
    tipPercentPlaceholder: "напр. 10, 15, 20",
    tipFixed: "Чайові (необов’язково) фіксована сума",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Очікувані перерви:",
    expectedBreaksNone: "Жодного",
    breakNoBreak: "Без перерви",
    dateAndTimes: "Дата й час",
    addDates: "Додайте дати",
    wageHourly: "години",
    wageDaily: "Щодня"
  },
  step4: {
    requiredSkills: "Необхідні навички",
    selectLanguage: "Виберіть мову",
    jobDuties: "Посадові обов'язки",
    additionalInstructions: "Додаткові інструкції",
    experienceOptions: {
      1: {
        label: "3 місяці",
        value: "3м"
      },
      2: {
        label: "6 місяців",
        value: "6м"
      },
      3: {
        label: "1 рік",
        value: "1 рік"
      },
      4: {
        label: "2 роки",
        value: "2р"
      },
      5: {
        label: "3 роки",
        value: "3р"
      },
      7: {
        label: "5 років",
        value: "5р"
      },
      8: {
        label: "Custom",
        value: "користувацький"
      },
      0: {
        value: "жоден",
        label: "Без досвіду"
      },
      6: {
        value: "4р",
        label: "4 роки"
      }
    },
    expertiseColumn: "Рівень знань",
    title: "Вимоги, навички та мова",
    subtitle: "Вкажіть, які навички, досвід і мови потрібні для цієї роботи.",
    requiredSkillsHint: "Запропоновано для роботи, яку ви обрали на кроці 1. Ви можете додати власні навички.",
    selectRoleFirst: "Виберіть робочу посаду на кроці 1, щоб побачити доступні навички для цієї ролі.",
    skillsLoadWarning: "Не вдалося завантажити навички з сервера. Спробуйте ще раз або додайте навички вручну нижче.",
    chooseSkills: "Виберіть навички (множинний вибір)",
    skillsSelected: "{count} вибраних навичок(ів).",
    searchSkills: "Навички пошуку...",
    noSkillsMatch: "Жодна навичка не відповідає вашому запиту.",
    addOwnSkill: "Додайте власні навички",
    skillNamePlaceholder: "Введіть назву навички...",
    languages: "Мови",
    languagesHint: "На цій посаді працівники повинні володіти мовами.",
    jobDutiesPlaceholder: "Складіть конкретні завдання та обов’язки...",
    additionalInstructionsPlaceholder: "Будь-які додаткові інструкції для працівників...",
    expertiseOptions: {
      0: {
        value: "та сама робота",
        label: "Раніше працював на тій же посаді"
      },
      1: {
        value: "подібна роль",
        label: "Працював на схожій посаді"
      },
      2: {
        value: "формально підготовлений",
        label: "Офіційне навчання"
      },
      3: {
        value: "деякий-досвід",
        label: "Деякий досвід"
      },
      4: {
        value: "без досвіду",
        label: "Без досвіду / Бажаю вчитися"
      }
    },
    skillColumn: "Навик",
    experienceColumn: "Досвід",
    months: "місяців",
    years: "років",
    certificationRequired: "(потрібна сертифікація)",
    loadingSkills: "Завантаження навичок..."
  },
  step5: {
    certificates: "Сертифікати",
    documents: "Необхідні документи",
    drivingLicence: "Driving licence",
    title: "Сертифікати та документи",
    subtitle: "Оберіть необхідні сертифікати та документи для цієї роботи.",
    certificatesHint: "Перед початком робіт може знадобитися перевірка або навчання.",
    noCertificates: "Немає сертифікатів",
    documentsHint: "Посвідчення особи, дозвіл на роботу та інші документи.",
    noDocuments: "Без документів",
    drivingLicenceHint: "Тільки якщо для роботи потрібен транспортний засіб.",
    noDrivingLicence: "Не потрібні водійські права",
    education: "Освіта",
    departments: "Відділи",
    references: "Потрібні посилання",
    howManyReferences: "Скільки посилань",
    chooseCertificates: "Вибір сертифікатів (множинний вибір)",
    chooseDocuments: "Вибір документів (множинний вибір)",
    chooseLicence: "Вибір типів водійських прав (множинний вибір)",
    chooseEducation: "Виберіть рівні освіти",
    chooseDepartments: "Вибери відділи\nВибрано ⟦10⟧{count}",
    selectedCount: "Вибрано {count}",
    selectRoleHint: "Виберіть посадову роль на кроці 1, щоб завантажити сертифікати.",
    certificateNamePlaceholder: "Назва сертифіката",
    documentNamePlaceholder: "Назва документа",
    departmentNamePlaceholder: "Назва відділу",
    selectRoleDocsHint: "Виберіть посаду на кроці 1, щоб переглянути документи.",
    customRequired: "Обов’язково",
    certificatesLoadFail: "Не вдалося завантажити сертифікати. Переконайтеся, що ви ввійшли і API доступний.",
    noCertificatesForRole: "Жодних сертифікатів для цієї вакансії не повернуто. Ви можете додати спеціальний сертифікат нижче.",
    documentsLoadFail: "Не вдалося завантажити документи. Переконайтеся, що ви ввійшли і API доступний.",
    noDocumentsForRole: "Жодних документів для цієї вакансії не повернуто."
  },
  step8: {
    sections: {
      location: "Розташування",
      jobDefinition: "Визначення роботи",
      schedule: "Розклад і посади",
      requirements: "Вимоги",
      certificates: "Сертифікати та документи",
      dress: "Вимоги до одягу",
      staff: "Підбір персоналу"
    },
    labels: {
      title: "Назва",
      description: "опис",
      location: "Розташування",
      address: "Address",
      type: "Тип",
      recurring: "Повторювані",
      days: "Days",
      wage: "Заробітна плата",
      skills: "Навички",
      contact: "Контакт",
      range: "Діапазон",
      dates: "Дати",
      time: "Час",
      break: "Перерва",
      employees: "Потрібні працівники",
      languages: "Мови",
      selected: "{count} вибрано",
      certRequired: "сертифікат. потрібно"
    },
    title: "Переглянути та підтвердити",
    subtitle: "Перегляньте всі деталі, перш ніж підтверджувати оголошення про вакансію.",
    submit: "Підтвердити роботу",
    submitting: "Створення..."
  },
  validation: {
    step7: {
      staffSelectionType: "Будь ласка, виберіть метод відбору персоналу"
    },
    step1: {
      title: "Потрібна назва посади",
      selectedIndustryId: "Будь ласка, виберіть галузь",
      selectedRoleId: "Будь ласка, виберіть посаду",
      description: "Потрібна опис посади",
      selectedContractTypeId: "Будь ласка, виберіть тип контракту"
    },
    step2: {
      selectedAddressId: "Будь ласка, виберіть або додайте місце",
      workLocationName: "Потрібна назва місця роботи",
      workLocationStreet: "Потрібна адреса",
      selectedContactIds: "Будь ласка, виберіть принаймні один контакт на місці"
    },
    step3: {
      recurringStartDate: "Потрібна дата початку",
      recurringEndDate: "Потрібна дата завершення",
      recurringEndBeforeStart: "Дата завершення має відповідати даті початку або бути пізнішою",
      shiftDays: "Виберіть принаймні один день зміни",
      selectedDates: "Будь ласка, виберіть принаймні одну дату",
      scheduleStartTime: "Потрібен час початку",
      scheduleEndTime: "Потрібен час закінчення",
      scheduleEndBeforeStart: "Час закінчення має бути після часу початку",
      totalUnpaidBreak: "Будь ласка, виберіть тривалість перерви",
      employeesNeeded: "Потрібна кількість працівників (мін. 1)",
      wageAmount: "Потрібна сума заробітної плати"
    },
    step4: {
      selectedLanguages: "Будь ласка, додайте принаймні одну мову"
    },
    step6: {
      selectedDressType: "Будь ласка, виберіть дрес-код"
    }
  },
  shell: {
    kicker: "Створити роботу",
    title: "Створити роботу",
    subtitle: "Покроковий майстер",
    stepLabel: "Крок",
    exit: "Вихід",
    helpTitle: "Як забронювати?",
    helpBody: "Дізнайтеся, як створити бронювання за допомогою простих кроків.",
    watchTutorial: "Переглянути підручник",
    supportTitle: "Питання щодо бронювання?",
    contactSupport: "Зверніться до служби підтримки",
    chatNow: "Спілкуйтеся зараз",
    or: "або"
  },
  step2: {
    title: "Місце розташування та контакт",
    subtitle: "Установіть місце роботи та контактну інформацію на місці.",
    selectWorkLocation: "Виберіть місце роботи",
    selectLocation: "Виберіть місце",
    selectedLocation: "Вибране місце",
    locationNotes: "Примітки щодо розташування / напрямки",
    locationNotesPlaceholder: "Додайте чіткі вказівки чи важливі примітки щодо розташування...",
    entrance: "Вхід",
    useBackDoor: "Використовуйте задні двері",
    useFrontDoor: "Використовуйте передні двері",
    meals: "Харчування",
    freeBreakfast: "Безкоштовний сніданок",
    freeLunch: "Безкоштовний обід",
    freeDinner: "Безкоштовна вечеря",
    onsiteContacts: "Контакти на місці",
    selectContacts: "Виберіть контакти...",
    selectedContacts: "вибрано",
    contactsSelected: "{count} вибраних контактів",
    onsiteContact: "Контакт на місці"
  },
  alerts: {
    submitSuccess: "Вакансія успішно створена!",
    submitFail: "Не вдалося створити роботу. Спробуйте ще раз."
  }
};
const RO: JobWizardCopy = {
  nav: {
    step3: "Program",
    step1: "Definiția postului",
    step2: "Locație și contact",
    step4: "Cerințe, abilități și limbă",
    step5: "Certificate și documente",
    step6: "Cerințe vestimentare",
    step7: "Selectarea personalului",
    step8: "Examinați și confirmați"
  },
  common: {
    back: "Back",
    next: "În continuare",
    edit: "Editați",
    notSet: "Nu setat",
    selectContract: "Selectați tipul de contract",
    add: "Add",
    custom: "Personalizat",
    none: "Niciuna",
    loading: "Se încarcă...",
    fixErrorsTitle: "Remediați următoarele înainte de a continua:",
    selectIndustry: "Selectați o industrie",
    selectIndustryFirst: "Selectați mai întâi o industrie",
    selectRole: "Selectați un rol",
    certificationNeeded: "Certificare necesară",
    required: "Necesar"
  },
  step1: {
    jobTitle: "Titlul postului",
    jobRole: "Rolul postului",
    jobDescription: "Descrierea postului",
    contractType: "Tip de contract",
    titlePlaceholder: "de ex. Asociat de vânzări 80-100%",
    descriptionPlaceholder: "Descrieți rolul, responsabilitățile și cerințele...",
    title: "Definiția postului",
    subtitle: "Definiți informațiile de bază despre postarea dvs. de muncă.",
    jobIndustry: "Industria locurilor de muncă"
  },
  step3: {
    title: "Program",
    startDate: "Data de începere",
    endDate: "Data de încheiere",
    wagePlaceholder: "Suma",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Definiți când și cât timp va avea loc lucrarea.",
    recurringSchedule: "Program recurent",
    scheduleName: "Numele programului (opțional)",
    scheduleNamePlaceholder: "de ex. Schimb săptămânal de dimineață",
    shiftDays: "Zile de schimb",
    dates: "Datele",
    startTime: "Ora de începere",
    endTime: "Ora de sfârșit",
    unpaidBreak: "Pauza totală neplătită",
    preferSamePros: "Preferați aceiași profesioniști atunci când este posibil",
    whenUnavailable: "Când profesioniștii preferați nu sunt disponibili",
    whenUnavailableDifferent: "Atribuiți diferiți profesioniști",
    whenUnavailableUnfilled: "Lăsați tura neocupată",
    employeesNeeded: "Necesită angajați",
    employeesPlaceholder: "Numărul de lucrători",
    wageAmount: "Suma salariului",
    tipPercent: "Vârf (opțional) % din bază",
    tipPercentPlaceholder: "de ex. 10, 15, 20",
    tipFixed: "Bacsis (opțional) sumă fixă",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Pauze așteptate:",
    expectedBreaksNone: "Niciuna",
    breakNoBreak: "Fără pauză",
    dateAndTimes: "Data și orele",
    addDates: "Adăugați date",
    wageHourly: "La oră",
    wageDaily: "Zilnic"
  },
  step4: {
    requiredSkills: "Abilități necesare",
    selectLanguage: "Selectați limba",
    jobDuties: "Îndatoririle de serviciu",
    additionalInstructions: "Instrucțiuni suplimentare",
    experienceOptions: {
      1: {
        label: "3 luni",
        value: "3m"
      },
      2: {
        label: "6 luni",
        value: "6m"
      },
      3: {
        label: "1 an",
        value: "1 an"
      },
      4: {
        label: "2 ani",
        value: "2 ani"
      },
      5: {
        label: "3 ani",
        value: "3 ani"
      },
      7: {
        label: "5 ani",
        value: "5 ani"
      },
      8: {
        label: "Personalizat",
        value: "personalizat"
      },
      0: {
        value: "niciuna",
        label: "Fără experiență"
      },
      6: {
        value: "4 ani",
        label: "4 ani"
      }
    },
    expertiseColumn: "Nivel de expertiză",
    title: "Cerințe, abilități și limbă",
    subtitle: "Specificați ce aptitudini, experiență și limbi sunt necesare pentru acest loc de muncă.",
    requiredSkillsHint: "Sugerat pentru postul pe care l-ați ales la pasul 1. Puteți adăuga propriile abilități.",
    selectRoleFirst: "Selectați un rol la pasul 1 pentru a vedea abilitățile disponibile pentru acest rol.",
    skillsLoadWarning: "Abilitățile nu au putut fi încărcate de pe server. Încercați din nou sau adăugați manual abilități mai jos.",
    chooseSkills: "Alegeți abilități (selectare multiplă)",
    skillsSelected: "{count} abilitati selectate",
    searchSkills: "Abilități de căutare...",
    noSkillsMatch: "Nicio competență nu corespunde căutării tale.",
    addOwnSkill: "Adăugați-vă propria abilitate",
    skillNamePlaceholder: "Tastați numele aptitudinii...",
    languages: "Limbi",
    languagesHint: "Lucrătorii în limbi străine trebuie să vorbească la acest loc de muncă.",
    jobDutiesPlaceholder: "Enumera sarcinile și responsabilitățile specifice...",
    additionalInstructionsPlaceholder: "Orice instrucțiuni suplimentare pentru lucrători...",
    expertiseOptions: {
      0: {
        value: "același titlu de post",
        label: "A mai lucrat cu același titlu de post"
      },
      1: {
        value: "rol-similar",
        label: "A lucrat într-un rol similar"
      },
      2: {
        value: "format formal",
        label: "Pregat formal"
      },
      3: {
        value: "ceva-experienta",
        label: "Ceva experiență"
      },
      4: {
        value: "fără experiență",
        label: "Fără experiență / Doresc să învețe"
      }
    },
    skillColumn: "Abilitate",
    experienceColumn: "Experiență",
    months: "luni",
    years: "ani",
    certificationRequired: "(Este necesară certificarea)",
    loadingSkills: "Se încarcă abilitățile..."
  },
  step5: {
    certificates: "Certificate",
    documents: "Documente necesare",
    drivingLicence: "Driving licence",
    title: "Certificate și documente",
    subtitle: "Selectați certificatele și documentele necesare pentru acest loc de muncă.",
    certificatesHint: "Dovada sau instruirea lucrătorilor poate avea nevoie înainte de a începe.",
    noCertificates: "Fără certificate",
    documentsHint: "Identitatea, permisul de muncă și alte documente.",
    noDocuments: "Fără documente",
    drivingLicenceHint: "Numai dacă munca necesită un vehicul.",
    noDrivingLicence: "Nu este necesar permis de conducere",
    education: "Educație",
    departments: "Departamente",
    references: "Referințe necesare",
    howManyReferences: "Câte referințe",
    chooseCertificates: "Alegeți certificate (selectare multiplă)",
    chooseDocuments: "Alegeți documente (selectare multiplă)",
    chooseLicence: "Alegeți tipurile de permis de conducere (selectare multiplă)",
    chooseEducation: "Alegeți niveluri de educație",
    chooseDepartments: "Alegeți departamentele",
    selectedCount: "{count} selectat",
    selectRoleHint: "Selectați un rol de job la Pasul 1 pentru a încărca certificatele.",
    certificateNamePlaceholder: "Numele certificatului",
    documentNamePlaceholder: "Numele documentului",
    departmentNamePlaceholder: "Numele departamentului",
    selectRoleDocsHint: "Selectați un rol de post în Pasul 1 pentru a vedea documentele.",
    customRequired: "Necesar",
    certificatesLoadFail: "Nu s-au încărcat certificatele. Verificați dacă sunteți conectat și că API-ul este disponibil.",
    noCertificatesForRole: "Nu s-au returnat certificate pentru acest post. Puteți adăuga un certificat personalizat mai jos.",
    documentsLoadFail: "Nu s-au încărcat documentele. Verificați dacă sunteți conectat și că API-ul este disponibil.",
    noDocumentsForRole: "Nu s-au returnat documente pentru acest post."
  },
  step8: {
    sections: {
      location: "Locația",
      jobDefinition: "Definiția postului",
      schedule: "Program și poziții",
      requirements: "Cerințe",
      certificates: "Certificate și documente",
      dress: "Cerințe vestimentare",
      staff: "Selectarea personalului"
    },
    labels: {
      title: "Titlu",
      description: "Descriere",
      location: "Locația",
      address: "Address",
      type: "Type",
      recurring: "Recurente",
      days: "Days",
      wage: "Salariu",
      skills: "Abilități",
      contact: "Contact",
      range: "Interval",
      dates: "Datele",
      time: "Timp",
      break: "Pauză",
      employees: "Ai nevoie de angajați",
      languages: "Limbi",
      selected: "{count} selectat",
      certRequired: "cert. necesar"
    },
    title: "Examinați și confirmați",
    subtitle: "Verificați toate detaliile înainte de a vă confirma postarea de locuri de muncă.",
    submit: "Confirmați jobul",
    submitting: "Se creează..."
  },
  validation: {
    step7: {
      staffSelectionType: "Vă rugăm să selectați o metodă de selecție a personalului"
    },
    step1: {
      title: "Titul postului este obligatoriu",
      selectedIndustryId: "Vă rugăm să selectați o industrie",
      selectedRoleId: "Vă rugăm să selectați un rol",
      description: "Descrierea postului este necesară",
      selectedContractTypeId: "Vă rugăm să selectați un tip de contract"
    },
    step2: {
      selectedAddressId: "Vă rugăm să selectați sau să adăugați o locație",
      workLocationName: "Numele locației de lucru este obligatoriu",
      workLocationStreet: "Adresa străzii este necesară",
      selectedContactIds: "Vă rugăm să selectați cel puțin o persoană de contact la fața locului"
    },
    step3: {
      recurringStartDate: "Data de începere este obligatorie",
      recurringEndDate: "Data de încheiere este obligatorie",
      recurringEndBeforeStart: "Data de încheiere trebuie să fie la sau după data de începere",
      shiftDays: "Selectați cel puțin o zi de schimb",
      selectedDates: "Vă rugăm să selectați cel puțin o dată",
      scheduleStartTime: "Este necesară ora de pornire",
      scheduleEndTime: "Este necesară ora de încheiere",
      scheduleEndBeforeStart: "Ora de încheiere trebuie să fie după ora de începere",
      totalUnpaidBreak: "Vă rugăm să selectați o durată de pauză",
      employeesNeeded: "Numărul de angajați este necesar (min 1)",
      wageAmount: "Suma salariului este necesară"
    },
    step4: {
      selectedLanguages: "Vă rugăm să adăugați cel puțin o limbă"
    },
    step6: {
      selectedDressType: "Vă rugăm să selectați un cod vestimentar"
    }
  },
  shell: {
    kicker: "Creează job",
    title: "Creați job",
    subtitle: "Vrăjitor pas cu pas",
    stepLabel: "Pasul",
    exit: "Ieșire",
    helpTitle: "Cum se rezervă?",
    helpBody: "Aflați cum să creați o rezervare cu pași ușor de urmat.",
    watchTutorial: "Urmăriți tutorialul",
    supportTitle: "Întrebări despre rezervare?",
    contactSupport: "Contactați asistența",
    chatNow: "Conversați acum",
    or: "sau"
  },
  step2: {
    title: "Locație și contact",
    subtitle: "Setați locația de lucru și informațiile de contact la fața locului.",
    selectWorkLocation: "Selectați locația de lucru",
    selectLocation: "Selectați o locație",
    selectedLocation: "Locația selectată",
    locationNotes: "Note de locație / indicații",
    locationNotesPlaceholder: "Adăugați indicații clare sau note importante despre locație...",
    entrance: "Intrarea",
    useBackDoor: "Folosește ușa din spate",
    useFrontDoor: "Utilizați intrarea ușii din față",
    meals: "Mese",
    freeBreakfast: "Mic dejun gratuit",
    freeLunch: "Prânz gratuit",
    freeDinner: "Cina gratuită",
    onsiteContacts: "Contacte la fața locului",
    selectContacts: "Selectați contacte...",
    selectedContacts: "selectat",
    contactsSelected: "{count} persoane de contact selectate",
    onsiteContact: "Contact la fața locului"
  },
  alerts: {
    submitSuccess: "Job creat cu succes!",
    submitFail: "Nu s-a putut crea job. Vă rugăm să încercați din nou."
  }
};
const NL: JobWizardCopy = {
  nav: {
    step3: "Schema",
    step1: "Taakdefinitie",
    step2: "Locatie en contact",
    step4: "Vereisten, vaardigheden en taal",
    step5: "Certificaten & documenten",
    step6: "Kledingvereisten",
    step7: "Personeelsselectie",
    step8: "Controleer en bevestig"
  },
  common: {
    back: "Back",
    next: "Volgende",
    edit: "Bewerken",
    notSet: "Niet ingesteld",
    selectContract: "Selecteer contracttype",
    add: "Add",
    custom: "Aangepast",
    none: "Geen",
    loading: "Laden...",
    fixErrorsTitle: "Los het volgende op voordat u doorgaat:",
    selectIndustry: "Selecteer een branche",
    selectIndustryFirst: "Selecteer eerst een branche",
    selectRole: "Selecteer een rol",
    certificationNeeded: "Certificering vereist",
    required: "Vereist"
  },
  step1: {
    jobTitle: "Functietitel",
    jobRole: "Functie",
    jobDescription: "Taakomschrijving",
    contractType: "Contracttype",
    titlePlaceholder: "bijv. Verkoopmedewerker 80-100%",
    descriptionPlaceholder: "Beschrijf de rol, verantwoordelijkheden en vereisten...",
    title: "Taakdefinitie",
    subtitle: "Definieer de basisinformatie over uw vacature.",
    jobIndustry: "Beroepssector"
  },
  step3: {
    title: "Schema",
    startDate: "Startdatum",
    endDate: "Einddatum",
    wagePlaceholder: "Bedrag",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "Definieer wanneer en hoe lang het werk zal plaatsvinden.",
    recurringSchedule: "Terugkerend schema",
    scheduleName: "Naam van planning (optioneel)",
    scheduleNamePlaceholder: "bijv. Wekelijkse ochtenddienst",
    shiftDays: "Ploegendagen",
    dates: "Datums",
    startTime: "Starttijd",
    endTime: "Eindtijd",
    unpaidBreak: "Totale onbetaalde pauze",
    preferSamePros: "Geef indien mogelijk de voorkeur aan dezelfde professionals",
    whenUnavailable: "Wanneer voorkeursprofessionals niet beschikbaar zijn",
    whenUnavailableDifferent: "Wijs verschillende professionals toe",
    whenUnavailableUnfilled: "Laat de dienst ongevuld",
    employeesNeeded: "Werknemers nodig",
    employeesPlaceholder: "Aantal werknemers",
    wageAmount: "Loonbedrag",
    tipPercent: "Fooi (optioneel) % van basis",
    tipPercentPlaceholder: "bijv. 10, 15, 20",
    tipFixed: "Fooi (optioneel) vast bedrag",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Verwachte pauzes:",
    expectedBreaksNone: "Geen",
    breakNoBreak: "Geen pauze",
    dateAndTimes: "Datum en tijden",
    addDates: "Datums toevoegen",
    wageHourly: "Elk uur",
    wageDaily: "Dagelijks"
  },
  step4: {
    requiredSkills: "Vereiste vaardigheden",
    selectLanguage: "Selecteer taal",
    jobDuties: "Functies",
    additionalInstructions: "Aanvullende instructies",
    experienceOptions: {
      1: {
        label: "3 maanden",
        value: "3m"
      },
      2: {
        label: "6 maanden",
        value: "6m"
      },
      3: {
        label: "1 jaar",
        value: "1jr"
      },
      4: {
        label: "2 jaar",
        value: "2jr"
      },
      5: {
        label: "3 jaar",
        value: "3jr"
      },
      7: {
        label: "5 jaar",
        value: "5jr"
      },
      8: {
        label: "Aangepast",
        value: "aangepast"
      },
      0: {
        value: "geen",
        label: "Geen ervaring"
      },
      6: {
        value: "4jr",
        label: "4 jaar"
      }
    },
    expertiseColumn: "Expertiseniveau",
    title: "Vereisten, vaardigheden en taal",
    subtitle: "Specificeer welke vaardigheden, ervaring en talen vereist zijn voor deze baan.",
    requiredSkillsHint: "Voorgesteld voor de functie die je in stap 1 hebt gekozen. Je kunt je eigen vaardigheden toevoegen.",
    selectRoleFirst: "Selecteer een functie in stap 1 om de beschikbare vaardigheden voor deze rol te bekijken.",
    skillsLoadWarning: "Vaardigheden kunnen niet worden geladen vanaf de server. Probeer het opnieuw of voeg hieronder handmatig vaardigheden toe.",
    chooseSkills: "Kies vaardigheden (multi-select)",
    skillsSelected: "{count} vaardigheid(en) geselecteerd",
    searchSkills: "Zoekvaardigheden...",
    noSkillsMatch: "Er komen geen vaardigheden overeen met uw zoekopdracht.",
    addOwnSkill: "Voeg je eigen vaardigheid toe",
    skillNamePlaceholder: "Typ de naam van de vaardigheid...",
    languages: "Talen",
    languagesHint: "Taalwerkers moeten in deze functie spreken.",
    jobDutiesPlaceholder: "Maak een lijst van specifieke taken en verantwoordelijkheden...",
    additionalInstructionsPlaceholder: "Eventuele aanvullende instructies voor werknemers...",
    expertiseOptions: {
      0: {
        value: "dezelfde functietitel",
        label: "Heeft eerder gewerkt met dezelfde functietitel"
      },
      1: {
        value: "soortgelijke rol",
        label: "Heeft in een soortgelijke rol gewerkt"
      },
      2: {
        value: "formeel opgeleid",
        label: "Formeel opgeleid"
      },
      3: {
        value: "enige ervaring",
        label: "Enige ervaring"
      },
      4: {
        value: "geen ervaring",
        label: "Geen ervaring / Bereid om te leren"
      }
    },
    skillColumn: "Vaardigheid",
    experienceColumn: "Ervaring",
    months: "maanden",
    years: "jaar",
    certificationRequired: "(Certificering vereist)",
    loadingSkills: "Vaardigheden laden..."
  },
  step5: {
    certificates: "Certificaten",
    documents: "Vereiste documenten",
    drivingLicence: "Driving licence",
    title: "Certificaten & documenten",
    subtitle: "Selecteer de vereiste certificaten en documenten voor deze taak.",
    certificatesHint: "Bewijs of training die werknemers nodig hebben voordat ze beginnen.",
    noCertificates: "Geen certificaten",
    documentsHint: "Identiteit, werkvergunning en ander papierwerk.",
    noDocuments: "Geen documenten",
    drivingLicenceHint: "Alleen als de taak een voertuig vereist.",
    noDrivingLicence: "Geen rijbewijs nodig",
    education: "Onderwijs",
    departments: "Afdelingen",
    references: "Referenties nodig",
    howManyReferences: "Hoeveel referenties",
    chooseCertificates: "Certificaten kiezen (meervoudige selectie)",
    chooseDocuments: "Kies documenten (meervoudige selectie)",
    chooseLicence: "Kies rijbewijstypes (meerdere selectie)",
    chooseEducation: "Kies opleidingsniveaus",
    chooseDepartments: "Kies afdelingen",
    selectedCount: "{aantal} geselecteerd",
    selectRoleHint: "Selecteer een functie in stap 1 om certificaten te laden.",
    certificateNamePlaceholder: "Certificaatnaam",
    documentNamePlaceholder: "Documentnaam",
    departmentNamePlaceholder: "Afdelingsnaam",
    selectRoleDocsHint: "Selecteer een functie in stap 1 om documenten te bekijken.",
    customRequired: "Vereist",
    certificatesLoadFail: "Kan certificaten niet laden. Controleer of u bent aangemeld en of de API beschikbaar is.",
    noCertificatesForRole: "Er zijn geen certificaten geretourneerd voor deze functie. Hieronder kunt u een aangepast certificaat toevoegen.",
    documentsLoadFail: "Kan documenten niet laden. Controleer of u bent aangemeld en of de API beschikbaar is.",
    noDocumentsForRole: "Geen documenten geretourneerd voor deze functie."
  },
  step8: {
    sections: {
      location: "Locatie",
      jobDefinition: "Taakdefinitie",
      schedule: "Schema en posities",
      requirements: "Vereisten",
      certificates: "Certificaten en documenten",
      dress: "Kledingvereisten",
      staff: "Personeelsselectie"
    },
    labels: {
      title: "Titel",
      description: "Beschrijving",
      location: "Locatie",
      address: "Address",
      type: "Typ",
      recurring: "Terugkerend",
      days: "Days",
      wage: "Loon",
      skills: "Vaardigheden",
      contact: "Contact opnemen",
      range: "Bereik",
      dates: "Datums",
      time: "Tijd",
      break: "Pauze",
      employees: "Werknemers nodig",
      languages: "Talen",
      selected: "{aantal} geselecteerd",
      certRequired: "certificaat. vereist"
    },
    title: "Controleren en bevestigen",
    subtitle: "Bekijk alle details voordat u uw vacature bevestigt.",
    submit: "Bevestig taak",
    submitting: "Creëren..."
  },
  validation: {
    step7: {
      staffSelectionType: "Selecteer een personeelsselectiemethode"
    },
    step1: {
      title: "Functietitel is vereist",
      selectedIndustryId: "Selecteer een branche",
      selectedRoleId: "Selecteer een functie",
      description: "Functiebeschrijving is vereist",
      selectedContractTypeId: "Selecteer een contracttype"
    },
    step2: {
      selectedAddressId: "Selecteer of voeg een locatie toe",
      workLocationName: "Naam van werklocatie is vereist",
      workLocationStreet: "Straatadres is vereist",
      selectedContactIds: "Selecteer ten minste één contactpersoon ter plaatse"
    },
    step3: {
      recurringStartDate: "Startdatum is vereist",
      recurringEndDate: "Einddatum is vereist",
      recurringEndBeforeStart: "De einddatum moet op of na de startdatum liggen",
      shiftDays: "Selecteer minimaal één ploegendag",
      selectedDates: "Selecteer minimaal één datum",
      scheduleStartTime: "Starttijd is vereist",
      scheduleEndTime: "Eindtijd is vereist",
      scheduleEndBeforeStart: "De eindtijd moet na de starttijd liggen",
      totalUnpaidBreak: "Selecteer een pauzeduur",
      employeesNeeded: "Aantal medewerkers is vereist (min 1)",
      wageAmount: "Loonbedrag is vereist"
    },
    step4: {
      selectedLanguages: "Voeg ten minste één taal toe"
    },
    step6: {
      selectedDressType: "Selecteer een dresscode"
    }
  },
  shell: {
    kicker: "Taak maken",
    title: "Taak maken",
    subtitle: "Stapsgewijze wizard",
    stepLabel: "Stap",
    exit: "Afsluiten",
    helpTitle: "Hoe boeken?",
    helpBody: "Leer hoe u een boeking maakt met eenvoudig te volgen stappen.",
    watchTutorial: "Bekijk de tutorial",
    supportTitle: "Vragen over boeken?",
    contactSupport: "Neem contact op met ondersteuning",
    chatNow: "Chat nu",
    or: "of"
  },
  step2: {
    title: "Locatie en contact",
    subtitle: "Stel de werklocatie en contactgegevens ter plaatse in.",
    selectWorkLocation: "Selecteer werklocatie",
    selectLocation: "Selecteer een locatie",
    selectedLocation: "Geselecteerde locatie",
    locationNotes: "Locatienotities / routebeschrijving",
    locationNotesPlaceholder: "Voeg duidelijke aanwijzingen of belangrijke opmerkingen toe over de locatie...",
    entrance: "Ingang",
    useBackDoor: "Gebruik de achterdeur",
    useFrontDoor: "Gebruik de ingang via de voordeur",
    meals: "Maaltijden",
    freeBreakfast: "Gratis ontbijt",
    freeLunch: "Gratis lunch",
    freeDinner: "Gratis diner",
    onsiteContacts: "Contacten ter plaatse",
    selectContacts: "Selecteer contacten...",
    selectedContacts: "geselecteerd",
    contactsSelected: "{tel} contact(en) geselecteerd",
    onsiteContact: "Contact ter plaatse"
  },
  alerts: {
    submitSuccess: "Vacature succesvol aangemaakt!",
    submitFail: "Kan taak niet maken. Probeer het opnieuw."
  }
};
const TR: JobWizardCopy = {
  nav: {
    step3: "Program",
    step1: "İş tanımı",
    step2: "Konum ve iletişim",
    step4: "Gereksinimler, beceriler ve dil",
    step5: "Sertifikalar ve belgeler",
    step6: "Kıyafet gereksinimleri",
    step7: "Personel seçimi",
    step8: "İncele ve onayla"
  },
  common: {
    back: "Back",
    next: "Sonraki",
    edit: "Düzenle",
    notSet: "Ayarlanmadı",
    selectContract: "Sözleşme türünü seçin",
    add: "Add",
    custom: "Özel",
    none: "Yok",
    loading: "Yükleniyor...",
    fixErrorsTitle: "Devam etmeden önce lütfen aşağıdakileri düzeltin:",
    selectIndustry: "Bir sektör seçin",
    selectIndustryFirst: "Önce bir sektör seçin",
    selectRole: "Bir rol seçin",
    certificationNeeded: "Sertifika gerekli",
    required: "Gerekli"
  },
  step1: {
    jobTitle: "İş unvanı",
    jobRole: "İş rolü",
    jobDescription: "Görev tanımı",
    contractType: "Sözleşme türü",
    titlePlaceholder: "e.g. Satış Görevlisi %80-100",
    descriptionPlaceholder: "Görevi, sorumlulukları ve gereksinimleri açıklayın...",
    title: "İş tanımı",
    subtitle: "İş ilanınızla ilgili temel bilgileri tanımlayın.",
    jobIndustry: "İş sektörü"
  },
  step3: {
    title: "Program",
    startDate: "Başlangıç tarihi",
    endDate: "Bitiş tarihi",
    wagePlaceholder: "Tutar",
    days: {
      sun: "Sun",
      mon: "Mon",
      tue: "Tue",
      wed: "Wed",
      thu: "Thu",
      fri: "Fri",
      sat: "Sat"
    },
    subtitle: "İşin ne zaman ve ne kadar süreceğini tanımlayın.",
    recurringSchedule: "Yinelenen program",
    scheduleName: "Program adı (isteğe bağlı)",
    scheduleNamePlaceholder: "ör. Haftalık sabah vardiyası",
    shiftDays: "Vardiya günleri",
    dates: "Tarihler",
    startTime: "Başlangıç zamanı",
    endTime: "Bitiş zamanı",
    unpaidBreak: "Toplam ücretsiz mola",
    preferSamePros: "Mümkün olduğunda aynı profesyonelleri tercih edin",
    whenUnavailable: "Tercih edilen profesyoneller müsait olmadığında",
    whenUnavailableDifferent: "Farklı profesyoneller atayın",
    whenUnavailableUnfilled: "Vardiyayı boş bırakın",
    employeesNeeded: "Çalışanlara ihtiyaç var",
    employeesPlaceholder: "İşçi sayısı",
    wageAmount: "Ücret tutarı",
    tipPercent: "Bazın ipucu (isteğe bağlı) yüzdesi",
    tipPercentPlaceholder: "e.g. 10, 15, 20",
    tipFixed: "İpucu (isteğe bağlı) sabit tutar",
    tipFixedPlaceholder: "0",
    expectedBreaks: "Beklenen molalar:",
    expectedBreaksNone: "Yok",
    breakNoBreak: "Mola yok",
    dateAndTimes: "Tarih ve saatler",
    addDates: "Tarih ekle",
    wageHourly: "Saatlik",
    wageDaily: "Günlük"
  },
  step4: {
    requiredSkills: "Gerekli beceriler",
    selectLanguage: "Dil seçin",
    jobDuties: "İş görevleri",
    additionalInstructions: "Ek talimatlar",
    experienceOptions: {
      1: {
        label: "3 ay",
        value: "3 dk"
      },
      2: {
        label: "6 ay",
        value: "6 dk"
      },
      3: {
        label: "1 yıl",
        value: "1 yıl"
      },
      4: {
        label: "2 yıl",
        value: "2 yıl"
      },
      5: {
        label: "3 yıl",
        value: "3 yıl"
      },
      7: {
        label: "5 yıl",
        value: "5 yıl"
      },
      8: {
        label: "Özel",
        value: "özel"
      },
      0: {
        value: "yok",
        label: "Tecrübe yok"
      },
      6: {
        value: "4 yıl",
        label: "4 yıl"
      }
    },
    expertiseColumn: "Uzmanlık seviyesi",
    title: "Gereksinimler, beceriler ve dil",
    subtitle: "Bu iş için hangi becerilerin, deneyimlerin ve dillerin gerekli olduğunu belirtin.",
    requiredSkillsHint: "1. adımda seçtiğiniz iş rolü için önerilir. Kendi becerilerinizi ekleyebilirsiniz.",
    selectRoleFirst: "Bu rol için mevcut becerileri görmek için 1. Adımda bir iş rolü seçin.",
    skillsLoadWarning: "Skill'ler sunucudan yüklenemedi. Tekrar deneyin veya becerileri aşağıya manuel olarak ekleyin.",
    chooseSkills: "Becerileri seçin (çoklu seçim)",
    skillsSelected: "{count} beceri seçildi",
    searchSkills: "Arama becerileri...",
    noSkillsMatch: "Aramanızla eşleşen beceri yok.",
    addOwnSkill: "Kendi yeteneğinizi ekleyin",
    skillNamePlaceholder: "Beceri adını yazın...",
    languages: "Diller",
    languagesHint: "Dil çalışanları bu işte konuşmalıdır.",
    jobDutiesPlaceholder: "Belirli görevleri ve sorumlulukları listeleyin...",
    additionalInstructionsPlaceholder: "İşçiler için ek talimatlar...",
    expertiseOptions: {
      0: {
        value: "aynı iş unvanı",
        label: "Daha önce aynı iş unvanıyla çalışmış"
      },
      1: {
        value: "benzer rol",
        label: "Benzer görevde çalıştı"
      },
      2: {
        value: "resmi eğitim almış",
        label: "Resmi eğitim almış"
      },
      3: {
        value: "bazı deneyimler",
        label: "Bir miktar deneyim"
      },
      4: {
        value: "tecrübe yok",
        label: "Tecrübem yok / Öğrenmeye istekliyim"
      }
    },
    skillColumn: "Beceri",
    experienceColumn: "Tecrübe",
    months: "ay",
    years: "yıl",
    certificationRequired: "(Sertifika gerekli)",
    loadingSkills: "Beceriler yükleniyor..."
  },
  step5: {
    certificates: "Certificates",
    documents: "Gerekli belgeler",
    drivingLicence: "Ehliyet",
    title: "Sertifikalar ve belgeler",
    subtitle: "Bu iş için gerekli sertifika ve belgeleri seçin.",
    certificatesHint: "Çalışanların işe başlamadan önce ihtiyaç duyabileceği kanıt veya eğitim.",
    noCertificates: "Sertifika yok",
    documentsHint: "Kimlik, çalışma izni ve diğer evraklar.",
    noDocuments: "Belge yok",
    drivingLicenceHint: "Yalnızca işin araç gerektirmesi durumunda.",
    noDrivingLicence: "Sürücü ehliyetine gerek yok",
    education: "Eğitim",
    departments: "Bölümler",
    references: "Referans gerekli",
    howManyReferences: "Kaç referans",
    chooseCertificates: "Sertifikaları seçin (çoklu seçim)",
    chooseDocuments: "Belgeleri seçin (çoklu seçim)",
    chooseLicence: "Ehliyet türlerini seçin (çoklu seçim)",
    chooseEducation: "Eğitim düzeylerini seçin",
    chooseDepartments: "Departman seçin",
    selectedCount: "{count} seçildi",
    selectRoleHint: "Sertifikaları yüklemek için 1. Adımda bir iş rolü seçin.",
    certificateNamePlaceholder: "Sertifika adı",
    documentNamePlaceholder: "Belge adı",
    departmentNamePlaceholder: "Departman adı",
    selectRoleDocsHint: "Belgeleri görmek için 1. Adımda bir iş rolü seçin.",
    customRequired: "Gerekli",
    certificatesLoadFail: "Sertifikalar yüklenemedi. Oturum açtığınızdan ve API'nin kullanılabilir olduğundan emin olun.",
    noCertificatesForRole: "Bu iş rolü için herhangi bir sertifika döndürülmedi. Aşağıda özel bir sertifika ekleyebilirsiniz.",
    documentsLoadFail: "Belgeler yüklenemedi. Oturum açtığınızdan ve API'nin kullanılabilir olduğundan emin olun.",
    noDocumentsForRole: "Bu iş rolü için herhangi bir belge döndürülmedi."
  },
  step8: {
    sections: {
      location: "Konum",
      jobDefinition: "İş tanımı",
      schedule: "Program ve pozisyonlar",
      requirements: "Gereksinimler",
      certificates: "Sertifikalar ve belgeler",
      dress: "Kıyafet gereksinimleri",
      staff: "Personel seçimi"
    },
    labels: {
      title: "Başlık",
      description: "Açıklama",
      location: "Konum",
      address: "Address",
      type: "Tür",
      recurring: "Yinelenen",
      days: "Days",
      wage: "Ücret",
      skills: "Beceriler",
      contact: "İletişim",
      range: "Aralık",
      dates: "Tarihler",
      time: "Zaman",
      break: "Mola",
      employees: "Çalışanlara ihtiyaç var",
      languages: "Diller",
      selected: "{count} seçildi",
      certRequired: "sertifika. gerekli"
    },
    title: "İncele ve onayla",
    subtitle: "İş ilanınızı onaylamadan önce tüm detayları inceleyin.",
    submit: "İşi onayla",
    submitting: "Oluşturuluyor..."
  },
  validation: {
    step7: {
      staffSelectionType: "Lütfen bir personel seçme yöntemi seçin"
    },
    step1: {
      title: "İş unvanı gerekli",
      selectedIndustryId: "Lütfen bir sektör seçin",
      selectedRoleId: "Lütfen bir iş rolü seçin",
      description: "Görev tanımı gerekli",
      selectedContractTypeId: "Lütfen bir sözleşme türü seçin"
    },
    step2: {
      selectedAddressId: "Lütfen bir konum seçin veya ekleyin",
      workLocationName: "İş yeri adı gerekli",
      workLocationStreet: "Sokak adresi gerekli",
      selectedContactIds: "Lütfen sahadaki en az bir iletişim kişisini seçin"
    },
    step3: {
      recurringStartDate: "Başlangıç tarihi gerekli",
      recurringEndDate: "Bitiş tarihi gerekli",
      recurringEndBeforeStart: "Bitiş tarihi başlangıç tarihiyle aynı veya ondan sonra olmalıdır",
      shiftDays: "En az bir vardiya günü seçin",
      selectedDates: "Lütfen en az bir tarih seçin",
      scheduleStartTime: "Başlangıç zamanı gerekli",
      scheduleEndTime: "Bitiş zamanı gerekli",
      scheduleEndBeforeStart: "Bitiş zamanı başlangıç zamanından sonra olmalıdır",
      totalUnpaidBreak: "Lütfen bir mola süresi seçin",
      employeesNeeded: "Çalışan sayısı gereklidir (en az 1)",
      wageAmount: "Ücret tutarı gereklidir"
    },
    step4: {
      selectedLanguages: "Lütfen en az bir dil ekleyin"
    },
    step6: {
      selectedDressType: "Lütfen bir kıyafet kodu seçin"
    }
  },
  shell: {
    kicker: "İş oluştur",
    title: "İş Oluştur",
    subtitle: "Adım adım sihirbaz",
    stepLabel: "Adım",
    exit: "Çıkış",
    helpTitle: "Nasıl rezervasyon yapılır?",
    helpBody: "Takip edilmesi kolay adımlarla nasıl rezervasyon oluşturacağınızı öğrenin.",
    watchTutorial: "Eğiticiyi izleyin",
    supportTitle: "Rezervasyonla ilgili sorularınız mı var?",
    contactSupport: "Destekle iletişime geçin",
    chatNow: "Şimdi sohbet et",
    or: "veya"
  },
  step2: {
    title: "Konum ve iletişim",
    subtitle: "Çalışma yerini ve sahadaki iletişim bilgilerini ayarlayın.",
    selectWorkLocation: "Çalışma yerini seçin",
    selectLocation: "Bir konum seçin",
    selectedLocation: "Seçili konum",
    locationNotes: "Konum notları / yol tarifleri",
    locationNotesPlaceholder: "Konum hakkında net yol tarifleri veya önemli notlar ekleyin...",
    entrance: "Giriş",
    useBackDoor: "Arka kapı girişini kullanın",
    useFrontDoor: "Ön kapı girişini kullanın",
    meals: "Yemekler",
    freeBreakfast: "Ücretsiz kahvaltı",
    freeLunch: "Ücretsiz öğle yemeği",
    freeDinner: "Ücretsiz akşam yemeği",
    onsiteContacts: "Yerinde iletişim bilgileri",
    selectContacts: "Kişileri seçin...",
    selectedContacts: "seçildi",
    contactsSelected: "{count} kişi seçildi",
    onsiteContact: "Yerinde iletişim"
  },
  alerts: {
    submitSuccess: "İş başarıyla oluşturuldu!",
    submitFail: "İş oluşturulamadı. Lütfen tekrar deneyin."
  }
};

export const WIZARD_TEXTS: Record<AppLanguage, JobWizardCopy> = { en: EN, zh: ZH, hi: HI, es: ES, ar: AR, fr: FR, bn: BN, pt: PT, id: ID, ur: UR, ru: RU, de: DE, ja: JA, pcm: PCM, mr: MR, vi: VI, te: TE, sw: SW, ha: HA, it: IT, pl: PL, uk: UK, ro: RO, nl: NL, tr: TR };

export function useJobWizardCopy(): JobWizardCopy {
  const { language } = useLanguage();
  return WIZARD_TEXTS[language as AppLanguage] ?? WIZARD_TEXTS.en;
}

export function formatWizard(copy: string, vars: Record<string, string | number>): string {
  return Object.entries(vars).reduce(
    (text, [key, value]) => text.replace(`{${key}}`, String(value)),
    copy
  );
}