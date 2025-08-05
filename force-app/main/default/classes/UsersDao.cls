public class UsersDao {

    public List<Database.SaveResult> insertNewUsers(List<User> users, Boolean sendImmediateNotification){
        Database.DMLOptions dlo = new Database.DMLOptions();
        dlo.EmailHeader.triggerUserEmail = sendImmediateNotification;
        
        List<Database.SaveResult> results = database.insert(users, dlo);
        return results;
    }
}