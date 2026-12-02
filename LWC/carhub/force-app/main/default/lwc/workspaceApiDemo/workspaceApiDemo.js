import { LightningElement, wire, api } from 'lwc';
import {IsConsoleNavigation, openTab, openSubtab, EnclosingTabId} from 'lightning/platformWorkspaceApi'


export default class WorkspaceApiDemo extends LightningElement {
  @wire(IsConsoleNavigation)
  isConsoleNavigation

  @wire(EnclosingTabId)
  parentTabId

  openTabRecordId(){
      openTab({
        recordId:'001gL00001P35SYQAZ',
        label:'Troop',
        focus:true
      }).catch(err => console.log('Error '+err))
  }

  openSubtabRecordId(){
    openSubtab(this.parentTabId,
      {
       recordId:'001gL00001P35SYQAZ',
        label:'Troop',
        focus:true
      }).catch(err => console.log('Error '+err))
  }
}