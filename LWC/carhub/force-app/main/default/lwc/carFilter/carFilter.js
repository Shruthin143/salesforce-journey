import { LightningElement, wire } from 'lwc';

import { getPicklistValues, getObjectInfo } from 'lightning/uiObjectInfoApi';
import CAR_OBJECT from '@salesforce/schema/Car__c';

import CATEGORY_FIELD from '@salesforce/schema/Car__c.Category__c';
import MAKE_FIELD from '@salesforce/schema/Car__c.make__c';
//constants
const CATEGORY_ERROR = 'Error loading categories'
const MAKETYPE_ERROR = 'Error loading categories'
//Lightning Message Service and a message channel
import {publish, MessageContext} from 'lightning/messageService'
import CARS_FILTERED_MESSAGE from '@salesforce/messageChannel/carsFiltered__c'
export default class CarFilter extends LightningElement {

  filters={
    searchKey: '',
    maxPrice: 999999
  }
  categoryError = CATEGORY_ERROR;
  makeTypeError = MAKETYPE_ERROR;
  categories
  categoriesError
  makeTypes
  makeTypesError
  timer

  //Load Context for LMS
  @wire(MessageContext)
  messageContext

  /******fetching Category picilist */
  @wire(getObjectInfo, {objectApiName:CAR_OBJECT})
  carObjectInfo

  @wire(getPicklistValues,{
    recordTypeId: '$carObjectInfo.data.defaultRecordTypeId',
    fieldApiName: CATEGORY_FIELD
  })
  categoriesfun({data, error}){
    if(data){
      this.categories = data.values;
      console.log("Printing categories")
      console.log(this.categories)
    }else if(error){
      this.categoriesError = error
      console.log('Error fetching cat values')
    }
  }

  /******fetching make picklist */
  @wire(getPicklistValues,{
    recordTypeId: '$carObjectInfo.data.defaultRecordTypeId',
    fieldApiName: MAKE_FIELD
  })
  makeTypeFun({data, error}){
    if(data){
      this.makeTypes = data.values;
      console.log(data);
    }else if(error){
      this.makeTypeError = error;
      console.log(error);
    }
  }

  handleSearchKeyChange(event){
    this.filters = {...this.filters, "searchKey":event.target.value };
    this.sendDataToCarList();
  }

  handleMaxPriceChange(event){
    this.filters = {...this.filters, "maxPrice":event.target.value };
    this.sendDataToCarList();

  }

  handleCheckbox(event){
    if(!this.filters.categories){
      const categories = this.categories.map(item => item.value);
      const makeTypes = this.makeTypes.map(item => item.value);
      this.filters = {...this.filters, categories, makeTypes}
    }
    const{name, value} = event.target
    // console.log("printing name and value")
    // console.log("name "+name);
    // console.log("value "+ value);
    if(event.target.checked){
      if(!this.filters[name].includes(value)){
        this.filters[name] = [...this.filters[name], value]
      }
    }else{
      this.filters[name] = this.filters[name].filter(item => item !==value)
    }
    this.sendDataToCarList();
  }

  sendDataToCarList(){
    window.clearTimeout(this.timer)
    this.timer = window.setTimeout(() => {
      publish(this.messageContext, CARS_FILTERED_MESSAGE, {
        filters:this.filters
      })
    }, 400)
  }


}