Event__c h = [SELECT Id FROM Event__c WHERE Name = 'Harbor Charity Gala'];
h.Location__c = 'Harbor Hotel Ballroom';
update h;
