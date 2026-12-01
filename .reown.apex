List<Event__c> es = [SELECT Id, Coordinator__c FROM Event__c];
for (Event__c e : es) { if (e.Coordinator__c != null) e.OwnerId = e.Coordinator__c; }
update es;
