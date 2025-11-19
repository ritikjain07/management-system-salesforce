/**
 * AccountManager - Handles CRUD operations for Account records
 * @author Salesforce Developer
 * @date 2025
 */
public with sharing class AccountManager {
    
    /**
     * Creates a new Account record
     * @param accountName The name of the account
     * @param industry The industry of the account
     * @return Id of the created account
     */
    public static Id createAccount(String accountName, String industry) {
        if (String.isBlank(accountName)) {
            throw new IllegalArgumentException('Account name cannot be blank');
        }
        
        Account acc = new Account(
            Name = accountName,
            Industry = industry
        );
        
        try {
            insert acc;
            return acc.Id;
        } catch (DmlException e) {
            System.debug('Error creating account: ' + e.getMessage());
            throw e;
        }
    }
    
    /**
     * Retrieves accounts by industry
     * @param industry The industry to filter by
     * @return List of accounts in the specified industry
     */
    public static List<Account> getAccountsByIndustry(String industry) {
        if (String.isBlank(industry)) {
            return new List<Account>();
        }
        
        return [
            SELECT Id, Name, Industry, Phone, Website, AnnualRevenue
            FROM Account
            WHERE Industry = :industry
            ORDER BY Name
            LIMIT 100
        ];
    }
    
    /**
     * Updates the phone number for an account
     * @param accountId The Id of the account to update
     * @param phoneNumber The new phone number
     */
    public static void updateAccountPhone(Id accountId, String phoneNumber) {
        if (accountId == null) {
            throw new IllegalArgumentException('Account Id cannot be null');
        }
        
        Account acc = new Account(
            Id = accountId,
            Phone = phoneNumber
        );
        
        try {
            update acc;
        } catch (DmlException e) {
            System.debug('Error updating account: ' + e.getMessage());
            throw e;
        }
    }
    
    /**
     * Deletes an account by Id
     * @param accountId The Id of the account to delete
     */
    public static void deleteAccount(Id accountId) {
        if (accountId == null) {
            throw new IllegalArgumentException('Account Id cannot be null');
        }
        
        Account acc = new Account(Id = accountId);
        
        try {
            delete acc;
        } catch (DmlException e) {
            System.debug('Error deleting account: ' + e.getMessage());
            throw e;
        }
    }
    
    /**
     * Gets the total number of accounts
     * @return Integer count of accounts
     */
    public static Integer getTotalAccountCount() {
        return [SELECT COUNT() FROM Account];
    }
}
