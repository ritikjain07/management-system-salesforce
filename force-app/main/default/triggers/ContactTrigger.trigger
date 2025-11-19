/**
 * Trigger on Contact object to handle various DML operations
 */
trigger ContactTrigger on Contact (before insert, before update, after insert, after update) {
    
    if (Trigger.isBefore) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            // Normalize email addresses to lowercase
            for (Contact con : Trigger.new) {
                if (String.isNotBlank(con.Email)) {
                    con.Email = con.Email.toLowerCase().trim();
                }
                
                // Set default values
                if (String.isBlank(con.LeadSource)) {
                    con.LeadSource = 'Web';
                }
            }
        }
    }
    
    if (Trigger.isAfter) {
        if (Trigger.isInsert || Trigger.isUpdate) {
            // Update account with contact count
            Set<Id> accountIds = new Set<Id>();
            
            for (Contact con : Trigger.new) {
                if (con.AccountId != null) {
                    accountIds.add(con.AccountId);
                }
            }
            
            if (!accountIds.isEmpty()) {
                ContactTriggerHandler.updateAccountContactCount(accountIds);
            }
        }
    }
}
