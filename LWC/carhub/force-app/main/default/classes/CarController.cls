public with sharing class CarController {

    //Wrapper class for filtering
    public class Filters{
        @AuraEnabled
        public string searchKey{get;set;}
        @AuraEnabled
        public Decimal maxPrice{get;set;}
        @AuraEnabled
        public string[] categories{get;set;}
        @AuraEnabled
        public string[] makeTypes{get;set;}
    }
    @AuraEnabled(cacheable=true)
    public static List<Car__c> getCars(Filters filters){
        string key, whereClause='';
        Decimal maxPrice;
        String[] categories, makeType, criteria = new List<String>{};

        if(filters !=null){
            maxPrice = filters.maxPrice;
            categories = filters.categories;
            makeType = filters.makeTypes;
            if(!String.isEmpty(filters.searchKey)){
                key = '%'+filters.searchKey +'%';
                criteria.add('Name Like: key');
            }
            if(filters.maxPrice >= 0){
                criteria.add('MSRP__c < = :maxPrice');
            }
            if(filters.categories != null){
                criteria.add('Category__c IN :categories');
            }
            if(filters.makeTypes != null){
                criteria.add('Make__c IN :makeType');
            }
            if(criteria.size() > 0){
                whereClause = 'WHERE '+ String.join(criteria, ' AND ');
            }
        }

        String query = 'select id, Name, MSRP__c, Description__c, category__c, Picture_URL__c FROM Car__c '+whereClause +' WITH USER_MODE'+ ' ORDER BY Name';

        return Database.query(query);
    }

    @AuraEnabled(cacheable=true)
    public static Car__C[] getSimilarCars(Id carId, string[] makeType){
        return [select id,Name, MSRP__c, Description__c, Category__c, Picture_URL__c, Make__c 
                FROM Car__c 
                WHERE Make__c IN :makeType
                AND Id != :carId
                ];
    }
}