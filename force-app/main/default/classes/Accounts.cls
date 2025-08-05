/* This is test class */
public class Accounts {
    @testVisible
    private AccountsDao dao = new AccountsDao();  

    public void saveAccounts(List<Account> accounts) {
        dao.updateAccounts(accounts);
    }
}