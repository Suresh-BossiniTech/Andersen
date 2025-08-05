@isTest
public class AccountsTest {
    @isTest
    static void itShouldSaveAccounts(){
		Stub daoStub = new Stub(AccountsDao.class);
        daoStub.setReturnValue('updateAccounts', null);
        Accounts accounts = new Accounts();
 		accounts.dao = (AccountsDao)daoStub.instance;
        Test.startTest();
		accounts.saveAccounts(new List<Account>());        
		Test.stopTest();
        daoStub.assertInvoked('updateAccounts');
    }

}