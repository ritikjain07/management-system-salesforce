/**
 * Handler class for ContactTrigger
 */
public with sharing class ContactTriggerHandler {
    
    /**
     * Updates the NumberOfEmployees field on Account with contact count
     * @param accountIds Set of Account Ids to update
     */
    public static void updateAccountContactCount(Set<Id> accountIds) {
        if (accountIds == null || accountIds.isEmpty()) {
            return;
        }
        
        // Query contacts grouped by AccountId
        Map<Id, Integer> accountContactCountMap = new Map<Id, Integer>();
        
        for (AggregateResult ar : [
            SELECT AccountId, COUNT(Id) contactCount
            FROM Contact
            WHERE AccountId IN :accountIds
            GROUP BY AccountId
        ]) {
            Id accId = (Id)ar.get('AccountId');
            Integer count = (Integer)ar.get('contactCount');
            accountContactCountMap.put(accId, count);
        }
        
        // Update accounts
        List<Account> accountsToUpdate = new List<Account>();
        for (Id accId : accountIds) {
            Integer contactCount = accountContactCountMap.containsKey(accId) ? 
                accountContactCountMap.get(accId) : 0;
            
            accountsToUpdate.add(new Account(
                Id = accId,
                NumberOfEmployees = contactCount
            ));
        }
        
        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
}
