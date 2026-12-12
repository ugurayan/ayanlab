package com.ayanlab.pms.backend.service.impl;

import com.ayanlab.pms.backend.entity.accounting.BankAccount;
import com.ayanlab.pms.backend.repository.IpmsBankAccountRepository;
import com.ayanlab.pms.backend.service.IBankAccountService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class BankAccountService extends AbstractIpmsOrgService<BankAccount, IpmsBankAccountRepository> implements IBankAccountService {

    public BankAccountService(IpmsBankAccountRepository repository) {
        super(repository);
    }

    @Override
    protected String entityLabel() {
        return "BankAccount";
    }
}
