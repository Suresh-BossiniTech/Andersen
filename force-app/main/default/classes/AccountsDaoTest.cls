@isTest
public with sharing class AccountsDaoTest {
    @isTest
    static void updateAccounts(){
        List<Account> accountsToUpdate = new List<Account>();        
        AccountsDao accDao = new AccountsDao();  
        String message;
        Test.startTest();
        try{
            accDao.updateAccounts(accountsToUpdate);
        } catch (Exception e) {
            message = e.getMessage();
        }
        Test.stopTest();
        System.assertEquals(true, String.isEmpty(message));
    }
}