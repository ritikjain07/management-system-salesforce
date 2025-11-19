/**
 * Test class for AccountManager
 */
@isTest
private class AccountManagerTest {
    
    @testSetup
    static void setupTestData() {
        // Create test accounts
        List<Account> testAccounts = new List<Account>();
        testAccounts.add(new Account(Name = 'Test Account 1', Industry = 'Technology'));
        testAccounts.add(new Account(Name = 'Test Account 2', Industry = 'Healthcare'));
        testAccounts.add(new Account(Name = 'Test Account 3', Industry = 'Technology'));
        insert testAccounts;
    }
    
    @isTest
    static void testCreateAccount() {
        Test.startTest();
        Id accountId = AccountManager.createAccount('New Test Account', 'Finance');
        Test.stopTest();
        
        Account createdAccount = [SELECT Id, Name, Industry FROM Account WHERE Id = :accountId];
        System.assertEquals('New Test Account', createdAccount.Name);
        System.assertEquals('Finance', createdAccount.Industry);
    }
    
    @isTest
    static void testCreateAccountWithBlankName() {
        Test.startTest();
        try {
            AccountManager.createAccount('', 'Finance');
            System.assert(false, 'Expected exception not thrown');
        } catch (IllegalArgumentException e) {
            System.assert(true, 'Expected exception thrown');
        }
        Test.stopTest();
    }
    
    @isTest
    static void testGetAccountsByIndustry() {
        Test.startTest();
        List<Account> techAccounts = AccountManager.getAccountsByIndustry('Technology');
        Test.stopTest();
        
        System.assertEquals(2, techAccounts.size());
        for (Account acc : techAccounts) {
            System.assertEquals('Technology', acc.Industry);
        }
    }
    
    @isTest
    static void testGetAccountsByIndustryWithBlankIndustry() {
        Test.startTest();
        List<Account> accounts = AccountManager.getAccountsByIndustry('');
        Test.stopTest();
        
        System.assertEquals(0, accounts.size());
    }
    
    @isTest
    static void testUpdateAccountPhone() {
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        
        Test.startTest();
        AccountManager.updateAccountPhone(testAccount.Id, '555-1234');
        Test.stopTest();
        
        Account updatedAccount = [SELECT Phone FROM Account WHERE Id = :testAccount.Id];
        System.assertEquals('555-1234', updatedAccount.Phone);
    }
    
    @isTest
    static void testUpdateAccountPhoneWithNullId() {
        Test.startTest();
        try {
            AccountManager.updateAccountPhone(null, '555-1234');
            System.assert(false, 'Expected exception not thrown');
        } catch (IllegalArgumentException e) {
            System.assert(true, 'Expected exception thrown');
        }
        Test.stopTest();
    }
    
    @isTest
    static void testDeleteAccount() {
        Account testAccount = [SELECT Id FROM Account LIMIT 1];
        Id accountId = testAccount.Id;
        
        Test.startTest();
        AccountManager.deleteAccount(accountId);
        Test.stopTest();
        
        List<Account> deletedAccounts = [SELECT Id FROM Account WHERE Id = :accountId];
        System.assertEquals(0, deletedAccounts.size());
    }
    
    @isTest
    static void testGetTotalAccountCount() {
        Test.startTest();
        Integer count = AccountManager.getTotalAccountCount();
        Test.stopTest();
        
        System.assertEquals(3, count);
    }
}
