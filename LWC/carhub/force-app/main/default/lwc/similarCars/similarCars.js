import { LightningElement, api, wire } from 'lwc';

import getSimilarCars from '@salesforce/apex/CarController.getSimilarCars';

import { getRecord } from 'lightning/uiRecordApi';
import MAKE_FIELD from '@salesforce/schema/Car__c.Make__c';
import {NavigationMixin} from 'lightning/navigation'

export default class SimilarCars extends NavigationMixin(LightningElement) {

    @api recordId;
    @api objectApiName

    carMakeType
    similarCars
    @wire(getRecord, {
        recordId: '$recordId',
        fields: [MAKE_FIELD]
    })
    carFun({ data, error }) {
        if (data) {
            this.carMakeType = data.fields.Make__c.value
        } else if (error) {
            console.error(error);
        }
    }

    fetchSimilarCars() {
        getSimilarCars({
            carId: this.recordId,
            makeType: [this.carMakeType]
        })
        .then( res => {
          this.similarCars = res
        })
        .catch(err => console.log(err))
    }

    handleViewDetailsClick(event){
        this[NavigationMixin.Navigate]({
          type:'standard__recordPage',
          attributes:{
            recordId: event.target.dataset.id,
            objectApiName: this.objectApiName,
            actionName: 'view'
          }
        })
    }
}