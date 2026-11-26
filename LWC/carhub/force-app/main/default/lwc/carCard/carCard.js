import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
//Car__c schema
import NAME_FIELD from '@salesforce/schema/Car__c.Name'
import PICTURE_URL_FIELD from '@salesforce/schema/Car__c.Picture_URL__c'
import CATEGORY_FIELD from '@salesforce/schema/Car__c.Category__c'
import MSRP_FIELD from '@salesforce/schema/Car__c.MSRP__c'
import MAKE_FIELD from '@salesforce/schema/Car__c.Make__c'
import FUEL_FIELD from '@salesforce/schema/Car__c.Fuel_Type__c'
import SEATS_FIELD from '@salesforce/schema/Car__c.seats__c'
import CONTROL_FIELD from '@salesforce/schema/Car__c.Control__c'

//lms
import {subscribe, MessageContext, unsubscribe} from 'lightning/messageService'
import CAR_SELECTED_MESSAGE from '@salesforce/messageChannel/CarSelected__c'
//this function is used to extract field value
import {getFieldValue} from 'lightning/uiRecordApi'

export default class CarCard extends NavigationMixin(LightningElement)  {
    
    //Load Context for LMS
    @wire(MessageContext)
    messageContext

    //exposing fields to make them available in the template
    categoryField = CATEGORY_FIELD
    makeField = MAKE_FIELD 
    msrpField = MSRP_FIELD
    fuelField = FUEL_FIELD
    seatsField = SEATS_FIELD
    controlField = CONTROL_FIELD
    // testPic = PICTURE_URL_FIELD;
    // testName = NAME_FIELD;

    //subscription reference for carSelected
    carSelectionSubscription
    //Id of Car__c to display data
    // recordId = 'a05gL00000QrVEtQAN'
    recordId

    // car fields displayed with specific format
    carName
    carPictureUrl

    connectedCallback(){
        this.subscribeHandler();
    }
    handleRecordLoaded(event){
        console.log(event.detail);
        const {records} = event.detail
        const recordData = records[this.recordId]
        this.carName = getFieldValue(recordData, NAME_FIELD)
        this.carPictureUrl = getFieldValue(recordData, PICTURE_URL_FIELD)
    }



    subscribeHandler(){
        this.carSelectionSubscription = subscribe(this.messageContext, CAR_SELECTED_MESSAGE, (message) => {
            console.log('logging from subscriber '+message)
            console.log(message)
            this.handleCarSelected(message.carId)
        })
    }

    handleCarSelected(carId){
        this.recordId = carId;
        console.log('from handleCar')
        console.log(carId)
    }

    disconnectedCallback(){
        unsubscribe(this.carSelectionSubscription);
        this.carSelectionSubscription = null;
    }

    navigateToRecord(){
        console.log('Record Id '+this.recordId)
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: this.recordId,
                objectApiName: 'Car__c',
                actionName: 'view'
            }
        });
    }
}