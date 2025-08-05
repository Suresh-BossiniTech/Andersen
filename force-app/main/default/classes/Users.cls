public class Users {

    @testVisible
    private UsersDao dao;
    
    public Users(){
        this.dao = new UsersDao();
    }
    
    public List<Database.SaveResult> createNewUsers(List<User> users, Boolean sendImmediateNotification){
    	return this.dao.insertNewUsers(users, sendImmediateNotification);
    }
}