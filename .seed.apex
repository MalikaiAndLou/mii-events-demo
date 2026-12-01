delete [SELECT Id FROM Event__c WHERE Name = 'Probe Event'];

Event__c a = new Event__c(Name='Riverside Tech Summit', Event_Date__c=Date.newInstance(2027,3,14), Location__c='Riverside Convention Center', Status__c='Draft', Coordinator__c='005jV000003vve9QAA');
Event__c b = new Event__c(Name='Harbor Charity Gala', Event_Date__c=Date.newInstance(2027,4,2), Location__c='Harbor Hotel Ballroom', Status__c='Confirmed', Coordinator__c='005jV000003if0vQAA');
Event__c c = new Event__c(Name='Northgate Supplier Briefing', Event_Date__c=Date.newInstance(2027,5,20), Location__c='Northgate Office', Status__c='Confirmed', Coordinator__c='005jV000003vve9QAA');
insert new List<Event__c>{a, b, c};

insert new List<Event_Expense__c>{
    new Event_Expense__c(Event__c=a.Id, Amount__c=1200, Category__c='Venue', Status__c='Pending'),
    new Event_Expense__c(Event__c=a.Id, Amount__c=340, Category__c='Meals', Status__c='Submitted'),
    new Event_Expense__c(Event__c=b.Id, Amount__c=2600, Category__c='Lodging', Status__c='Submitted'),
    new Event_Expense__c(Event__c=b.Id, Amount__c=480, Category__c='Meals', Status__c='Approved'),
    new Event_Expense__c(Event__c=c.Id, Amount__c=890, Category__c='Travel', Status__c='Submitted'),
    new Event_Expense__c(Event__c=c.Id, Amount__c=215, Category__c='Supplies', Status__c='Pending')
};
