import { LightningElement, api } from "lwc";
import {loadStyle} from 'lightning/platformResourceLoader'
import input from '@salesforce/resourceUrl/input'

export default class InputIcon extends LightningElement {
	@api recordId;
	@api objectApiName;

	connectedCallback(){
		loadStyle(this, input).then(() => console.log('styles loaded successfully')).catch(err => console.log('err is '+err))
	}
}