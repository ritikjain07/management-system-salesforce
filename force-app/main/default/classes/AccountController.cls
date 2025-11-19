/**
 * Controller for Account Lightning Web Component
 */
public with sharing class AccountController {
    
    /**
     * Gets a list of accounts for display
     * @return List of accounts with selected fields
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        try {
            return [
                SELECT Id, Name, Industry, Phone, AnnualRevenue, Website
                FROM Account
                ORDER BY Name
                LIMIT 50
            ];
        } catch (Exception e) {
            throw new AuraHandledException('Error retrieving accounts: ' + e.getMessage());
        }
    }
    
    /**
     * Gets a single account by Id
     * @param accountId The Id of the account
     * @return Account record
     */
    @AuraEnabled(cacheable=true)
    public static Account getAccountById(Id accountId) {
        try {
            return [
                SELECT Id, Name, Industry, Phone, AnnualRevenue, Website, 
                       BillingCity, BillingState, BillingCountry
                FROM Account
                WHERE Id = :accountId
                LIMIT 1
            ];
        } catch (Exception e) {
            throw new AuraHandledException('Error retrieving account: ' + e.getMessage());
        }
    }
}
