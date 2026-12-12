export const TEXTS = {
  en: {
    hero: {
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file",
      loading: "Loading…"
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    },
    upload: {
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      cancel: "Cancel",
      submit: "Upload (mock)",
      categories: {
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        certificates: "Certificates",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypes: {
        identity: {
          items: ["drivingLicence", "studentId", "governmentId", "ssnDocument", "nationalId", "birthCertificate", "other"],
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: ["utilityBill", "bankStatement", "leaseContract", "other"],
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: ["greenCard", "workPermit", "itin", "taxDocument", "other"],
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: ["trainingCertificate", "educationDiploma", "safetyCertificate", "other"],
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: ["selfie", "facePhoto", "profilePhoto", "other"],
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: ["criminalRecord", "referenceLetter", "other"],
          hint: "Only if required by the job or organization."
        }
      },
      subtypesLabels: {
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter",
        other: "Other"
      }
    }
  },
  zh: {
    hero: {
      loading: "加载中...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "取消",
      categories: {
        certificates: "证书",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "其他",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  hi: {
    hero: {
      loading: "लोड हो रहा है...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "रद्द करना",
      categories: {
        certificates: "प्रमाणपत्र",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "अन्य",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  es: {
    hero: {
      loading: "Cargando…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Cancelar",
      categories: {
        certificates: "Certificados",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Otro",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  ar: {
    hero: {
      loading: "جارٍ التحميل…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "يلغي",
      categories: {
        certificates: "الشهادات",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "أخرى",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  fr: {
    hero: {
      loading: "Chargement…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Annuler",
      categories: {
        certificates: "Certificats",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Autre",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  bn: {
    hero: {
      loading: "লোড হচ্ছে...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "বাতিল করুন",
      categories: {
        certificates: "সার্টিফিকেট",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "অন্যান্য",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  pt: {
    hero: {
      loading: "Carregando…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Cancelar",
      categories: {
        certificates: "Certificados",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Outro",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  id: {
    hero: {
      loading: "Memuat…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Membatalkan",
      categories: {
        certificates: "Sertifikat",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Lainnya",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  ur: {
    hero: {
      loading: "لوڈ ہو رہا ہے…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "منسوخ کریں۔",
      categories: {
        certificates: "سرٹیفکیٹس",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "دیگر",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  ru: {
    hero: {
      loading: "Загрузка…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Отмена",
      categories: {
        certificates: "Сертификаты",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Другое",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  de: {
    hero: {
      title: "Dateimanager",
      summary: "{folders} Ordner, {files} Dateien",
      upload: "+ Datei hochladen",
      loading: "Lädt…"
    },
    folders: {
      title: "Ordner",
      personal: "Persönlich",
      photos: "Fotos",
      work: "Arbeit",
      count: "{count} Dateien"
    },
    files: {
      title: "Dateien",
      tooltip: "Typ: {type}\nWorker: {worker}\nStatus: {status}\nErstellt: {created}\nAblauf: {expires}",
      empty: "Keine Dokumente vorhanden."
    },
    defaults: {
      document: "Dokument",
      unknown: "Unbekannt",
      none: "—"
    },
    upload: {
      heroTitle: "Dokument hochladen",
      heroSubtitle: "Identität, Arbeitserlaubnis und weitere Dokumente hinzufügen.",
      backToList: "Zur Dokumentübersicht",
      sectionTitle: "Dokumentdetails",
      dropTitle: "Dateien hierher ziehen",
      dropSubtitle: "oder klicken, um vom Gerät auszuwählen",
      browseButton: "Dateien auswählen",
      selectedFiles: "Ausgewählte Dateien",
      categoryLabel: "Dokumentkategorie",
      subtypeLabel: "Dokumenttyp",
      subtypePlaceholder: "Typ auswählen",
      customLabel: "Name für \"Sonstiges\"",
      customPlaceholder: "Wenn Sie Sonstiges gewählt haben, Dokument kurz beschreiben",
      customHint: "Wird verwendet, wenn kein vordefinierter Typ passt.",
      cancel: "Abbrechen",
      submit: "Hochladen (Mock)",
      categories: {
        identityVerification: "Identitätsprüfung",
        proofOfAddress: "Adressnachweis",
        workEligibility: "Arbeitserlaubnis",
        certificates: "Zertifikate",
        photo: "Foto / Bild",
        backgroundCheck: "Background-Check"
      },
      subtypes: {
        identity: {
          items: ["drivingLicence", "studentId", "governmentId", "ssnDocument", "nationalId", "birthCertificate", "other"],
          hint: "In der Regel Vorder- und Rückseite des gewählten Ausweisdokuments."
        },
        address: {
          items: ["utilityBill", "bankStatement", "leaseContract", "other"],
          hint: "Dokumente sollten idealerweise nicht älter als 60–90 Tage sein."
        },
        workEligibility: {
          items: ["greenCard", "workPermit", "itin", "taxDocument", "other"],
          hint: "Nachweis Ihres Arbeitsrechts (länderabhängig)."
        },
        certificate: {
          items: ["trainingCertificate", "educationDiploma", "safetyCertificate", "other"],
          hint: "Jobbezogene Zertifikate und Schulungsnachweise."
        },
        photo: {
          items: ["selfie", "facePhoto", "profilePhoto", "other"],
          hint: "Klares Foto Ihres Gesichts passend zum Ausweis."
        },
        background: {
          items: ["criminalRecord", "referenceLetter", "other"],
          hint: "Nur falls vom Job oder der Organisation verlangt."
        }
      },
      subtypesLabels: {
        drivingLicence: "Führerausweis",
        studentId: "Studentenausweis",
        governmentId: "Amtlicher Ausweis",
        ssnDocument: "Sozialversicherungsdokument",
        nationalId: "Personalausweis",
        birthCertificate: "Geburtsurkunde",
        utilityBill: "Strom-/Nebenkostenrechnung",
        bankStatement: "Kontoauszug",
        leaseContract: "Mietvertrag",
        greenCard: "Aufenthalts-/Bewilligungskarte",
        workPermit: "Arbeitsbewilligung",
        itin: "Steuer-ID / ITIN",
        taxDocument: "Steuerdokument",
        trainingCertificate: "Schulungszertifikat",
        educationDiploma: "Diplom / Abschluss",
        safetyCertificate: "Sicherheits-/Compliance-Zertifikat",
        selfie: "Selfie",
        facePhoto: "Gesichtsfoto",
        profilePhoto: "Profilfoto",
        criminalRecord: "Strafregisterauszug",
        referenceLetter: "Referenzschreiben",
        other: "Sonstiges"
      }
    }
  },
  ja: {
    hero: {
      loading: "読み込み中…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "キャンセル",
      categories: {
        certificates: "証明書",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "その他",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  pcm: {
    hero: {
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file",
      loading: "Loading…"
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    },
    upload: {
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      cancel: "Cancel",
      submit: "Upload (mock)",
      categories: {
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        certificates: "Certificates",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      },
      subtypesLabels: {
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter",
        other: "Other"
      }
    }
  },
  mr: {
    hero: {
      loading: "लोड करत आहे...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "रद्द करा",
      categories: {
        certificates: "प्रमाणपत्रे",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "इतर",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  vi: {
    hero: {
      loading: "Đang tải…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Hủy bỏ",
      categories: {
        certificates: "Chứng chỉ",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Khác",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  te: {
    hero: {
      loading: "లోడ్ అవుతోంది...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "రద్దు చేయి",
      categories: {
        certificates: "సర్టిఫికెట్లు",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "ఇతర",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  sw: {
    hero: {
      loading: "Inapakia...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Ghairi",
      categories: {
        certificates: "Vyeti",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Nyingine",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  ha: {
    hero: {
      loading: "Ana lodawa…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Soke",
      categories: {
        certificates: "Takaddun shaida",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Sauran",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  it: {
    hero: {
      loading: "Caricamento…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Annulla",
      categories: {
        certificates: "Certificati",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Other",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  pl: {
    hero: {
      loading: "Ładowanie…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Anuluj",
      categories: {
        certificates: "Certyfikaty",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Other",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  uk: {
    hero: {
      loading: "Завантаження…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Скасувати",
      categories: {
        certificates: "Сертифікати",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Other",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  ro: {
    hero: {
      loading: "Se încarcă…",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Anulează",
      categories: {
        certificates: "Certificate",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Other",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  nl: {
    hero: {
      loading: "Laden...",
      title: "File Manager",
      summary: "{folders} folders, {files} files",
      upload: "+ Upload file"
    },
    upload: {
      cancel: "Annuleer",
      categories: {
        certificates: "Certificaten",
        identityVerification: "Identity verification",
        proofOfAddress: "Proof of address",
        workEligibility: "Work eligibility",
        photo: "Photo / picture",
        backgroundCheck: "Background check"
      },
      subtypesLabels: {
        other: "Other",
        drivingLicence: "Driving licence",
        studentId: "Student ID",
        governmentId: "Government ID",
        ssnDocument: "SSN document",
        nationalId: "National ID",
        birthCertificate: "Birth certificate",
        utilityBill: "Utility bill",
        bankStatement: "Bank statement",
        leaseContract: "Lease / rental agreement",
        greenCard: "Green card / residence card",
        workPermit: "Work permit",
        itin: "ITIN / tax ID",
        taxDocument: "Tax document",
        trainingCertificate: "Training certificate",
        educationDiploma: "Diploma / degree",
        safetyCertificate: "Safety / compliance certificate",
        selfie: "Selfie",
        facePhoto: "Face photo",
        profilePhoto: "Profile photo",
        criminalRecord: "Criminal record / background check",
        referenceLetter: "Reference letter"
      },
      heroTitle: "Upload document",
      heroSubtitle: "Add identity, work eligibility and other documents for review.",
      backToList: "Back to documents",
      sectionTitle: "Document details",
      dropTitle: "Drag & drop files here",
      dropSubtitle: "or click to browse from your device",
      browseButton: "Browse files",
      selectedFiles: "Selected files",
      categoryLabel: "Document category",
      subtypeLabel: "Document type",
      subtypePlaceholder: "Select type",
      customLabel: "Other document name",
      customPlaceholder: "If you selected Other, describe this document",
      customHint: "Used when the document doesn't fit any predefined type.",
      submit: "Upload (mock)",
      subtypes: {
        identity: {
          items: {
            0: "drivingLicence",
            1: "studentId",
            2: "governmentId",
            3: "ssnDocument",
            4: "nationalId",
            5: "birthCertificate",
            6: "other"
          },
          hint: "Typically upload front and back of the selected ID document."
        },
        address: {
          items: {
            0: "utilityBill",
            1: "bankStatement",
            2: "leaseContract",
            3: "other"
          },
          hint: "Documents should be from the last 60–90 days where possible."
        },
        workEligibility: {
          items: {
            0: "greenCard",
            1: "workPermit",
            2: "itin",
            3: "taxDocument",
            4: "other"
          },
          hint: "Upload whichever proves your right to work (country specific)."
        },
        certificate: {
          items: {
            0: "trainingCertificate",
            1: "educationDiploma",
            2: "safetyCertificate",
            3: "other"
          },
          hint: "Job related certificates and training proofs."
        },
        photo: {
          items: {
            0: "selfie",
            1: "facePhoto",
            2: "profilePhoto",
            3: "other"
          },
          hint: "Clear photo of your face matching your ID."
        },
        background: {
          items: {
            0: "criminalRecord",
            1: "referenceLetter",
            2: "other"
          },
          hint: "Only if required by the job or organization."
        }
      }
    },
    folders: {
      title: "Folders",
      personal: "Personal",
      photos: "Photos",
      work: "Work",
      count: "{count} files"
    },
    files: {
      title: "Files",
      tooltip: "Type: {type}\nWorker: {worker}\nStatus: {status}\nCreated: {created}\nExpires: {expires}",
      empty: "No documents available."
    },
    defaults: {
      document: "Document",
      unknown: "Unknown",
      none: "—"
    }
  },
  tr: {
    hero: {
      title: "Dosya yöneticisi",
      summary: "{folders} klasör, {files} dosya",
      upload: "+ Dosya yükle",
      loading: "Yükleniyor…"
    },
    folders: {
      title: "Klasörler",
      personal: "Kişisel",
      photos: "Fotoğraflar",
      work: "İş",
      count: "{count} dosya"
    },
    files: {
      title: "Dosyalar",
      tooltip: "Tür: {type}\nÇalışan: {worker}\nDurum: {status}\nOluşturma: {created}\nBitiş: {expires}",
      empty: "Belge bulunmuyor."
    },
    defaults: {
      document: "Belge",
      unknown: "Bilinmiyor",
      none: "—"
    },
    upload: {
      heroTitle: "Belge yükle",
      heroSubtitle: "Kimlik, çalışma izni ve diğer belgeleri ekleyin.",
      backToList: "Belge listesine dön",
      sectionTitle: "Belge detayları",
      dropTitle: "Dosyaları buraya sürükleyip bırakın",
      dropSubtitle: "veya cihazınızdan seçmek için tıklayın",
      browseButton: "Dosya seç",
      selectedFiles: "Seçilen dosyalar",
      categoryLabel: "Belge kategorisi",
      subtypeLabel: "Belge türü",
      subtypePlaceholder: "Tür seçin",
      customLabel: "Diğer belge adı",
      customPlaceholder: "Diğer seçtiyseniz belgeyi kısaca açıklayın",
      customHint: "Hiçbir hazır türe uymayan belgeler için kullanılır.",
      cancel: "İptal",
      submit: "Yükle (mock)",
      categories: {
        identityVerification: "Kimlik doğrulama",
        proofOfAddress: "Adres kanıtı",
        workEligibility: "Çalışma uygunluğu",
        certificates: "Sertifikalar",
        photo: "Fotoğraf / resim",
        backgroundCheck: "Geçmiş kontrolü"
      },
      subtypes: {
        identity: {
          items: ["drivingLicence", "studentId", "governmentId", "ssnDocument", "nationalId", "birthCertificate", "other"],
          hint: "Genellikle seçilen kimlik belgesinin ön ve arka yüzü yüklenir."
        },
        address: {
          items: ["utilityBill", "bankStatement", "leaseContract", "other"],
          hint: "Tercihen son 60–90 gün içerisinde düzenlenmiş belgeler olmalıdır."
        },
        workEligibility: {
          items: ["greenCard", "workPermit", "itin", "taxDocument", "other"],
          hint: "Çalışma hakkınızı gösteren belge (ülkeye göre değişir)."
        },
        certificate: {
          items: ["trainingCertificate", "educationDiploma", "safetyCertificate", "other"],
          hint: "İşe yönelik sertifikalar ve eğitim belgeleri."
        },
        photo: {
          items: ["selfie", "facePhoto", "profilePhoto", "other"],
          hint: "Kimlik belgenizle eşleşen net yüz fotoğrafı."
        },
        background: {
          items: ["criminalRecord", "referenceLetter", "other"],
          hint: "Sadece iş veya organizasyon tarafından istenirse."
        }
      },
      subtypesLabels: {
        drivingLicence: "Ehliyet",
        studentId: "Öğrenci kartı",
        governmentId: "Resmi kimlik",
        ssnDocument: "Sosyal güvenlik belgesi",
        nationalId: "Kimlik kartı",
        birthCertificate: "Doğum belgesi",
        utilityBill: "Fatura (elektrik, su vb.)",
        bankStatement: "Hesap ekstresi",
        leaseContract: "Kira sözleşmesi",
        greenCard: "Oturum / çalışma kartı",
        workPermit: "Çalışma izni",
        itin: "Vergi numarası / ITIN",
        taxDocument: "Vergi belgesi",
        trainingCertificate: "Eğitim sertifikası",
        educationDiploma: "Diploma",
        safetyCertificate: "Güvenlik / uyum sertifikası",
        selfie: "Selfie",
        facePhoto: "Yüz fotoğrafı",
        profilePhoto: "Profil fotoğrafı",
        criminalRecord: "Adli sicil kaydı",
        referenceLetter: "Referans mektubu",
        other: "Diğer"
      }
    }
  }
};
