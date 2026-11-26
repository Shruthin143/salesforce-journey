import { LightningElement, api } from 'lwc';
import USER_IMAGE from '@salesforce/resourceUrl/user_image'

export default class PlaceHolder extends LightningElement {
  @api message
  placeholderUrl = USER_IMAGE;
}