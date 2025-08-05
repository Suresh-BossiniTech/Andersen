@isTest
public class UsersTest {

    @isTest
    private static void itShouldCallTheDao(){
        Stub daoStub = new Stub(UsersDao.class);
        List<Database.SaveResult> results = new List<Database.SaveResult>();
        
        daoStub.setReturnValue('insertNewUsers', results);
        
        Users users = new Users();
        users.dao = (UsersDao)daoStub.instance;
        
        test.startTest();
        
        users.createNewUsers(new List<User>(), false);
        
        test.stopTest();
        
        daoStub.assertInvoked('insertNewUsers');
    }
}