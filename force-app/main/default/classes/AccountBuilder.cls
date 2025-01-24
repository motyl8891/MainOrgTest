/**
 * Created by slawomirgolabek on 24/01/2025.
 */

public with sharing class AccountBuilder {
    private Account account;

    public AccountBuilder() {
        this.account = new Account();
    }

    public AccountBuilder setName(String name) {
        this.account.Name = name;
        return this;
    }

    public Account build() {
        return this.account;
    }
}