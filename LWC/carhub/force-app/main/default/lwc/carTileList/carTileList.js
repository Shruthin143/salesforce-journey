import { LightningElement, wire } from 'lwc';
import {subscribe,publish, MessageContext, unsubscribe} from 'lightning/messageService'
import CARS_FILTERED_MESSAGE from '@salesforce/messageChannel/CarsFiltered__c'

import CAR_SELECTED_MESSAGE from '@salesforce/messageChannel/CarSelected__c'
import getCars from '@salesforce/apex/CarController.getCars'

export default class CarTileList extends LightningElement {
  cars=[]
  carFilterSubscription
  error
  filters={}
//   filters = {
//     searchKey: 'cre',
//     maxPrice: 999999,
//     categories: ['SUV'],
//     makeTypes: ['Hyundai']
// };
  @wire(getCars,{filters: '$filters'})
  carsHandler({data, error}){
    if(data){
      this.cars = data
      console.log("Printing cars");
      console.log(this.cars)
    }else if(error){
      this.error = error
      console.log(error);
    }
  }

  //Load Context for LMS
  @wire(MessageContext)
  messageContext

  connectedCallback(){
    this.subscribeHandler();
  }

  subscribeHandler(){
    this.carFilterSubscription = subscribe(this.messageContext, CARS_FILTERED_MESSAGE, (message) => this.handleFilterChanges(message))
  }

  handleFilterChanges(message){
      this.filters = {...message.filters}
  }
  handleCarSelected(event){
    console.log(event.detail);
    publish(this.messageContext, CAR_SELECTED_MESSAGE, {
        carId:event.detail
      })
  }

  disconnectedCallback(){
    unsubscribe(this.carFilterSubscription);
    this.carFilterSubscription = null;
  }

}