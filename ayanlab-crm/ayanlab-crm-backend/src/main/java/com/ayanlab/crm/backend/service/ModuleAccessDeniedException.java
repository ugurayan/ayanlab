package com.ayanlab.crm.backend.service;

/** Thrown when the caller's access profile does not include the module a request touches. */
public class ModuleAccessDeniedException extends RuntimeException {
    private final String module;

    public ModuleAccessDeniedException(String module) {
        super("Your access profile does not include the " + module + " module");
        this.module = module;
    }

    public String module() {
        return module;
    }
}
