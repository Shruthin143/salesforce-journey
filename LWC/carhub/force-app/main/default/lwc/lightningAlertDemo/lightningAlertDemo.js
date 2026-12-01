import { LightningElement } from 'lwc';
import LightningAlert from 'lightning/alert'
import LightningConfirm from 'lightning/confirm'
import LightningPrompt from 'lightning/prompt'

export default class LightningAlertDemo extends LightningElement {
  async showAlert(){
   await LightningAlert.open({
      message: 'This is a sample alert message!',
      theme: 'warning',
      label: 'Alert'
    });
  }

  async showConfirm(){
    const result = await LightningConfirm.open({
      message: 'Do you want to continue?',
      theme: 'success',
      label: 'Confirmation'
    });
    // You can handle the result here if needed
    if(result){
      location.reload();
    }
  }

async showPrompt(){
  const result = await LightningPrompt.open({
    message: "Please enter your number",
    theme: "info",
    label: "Prompt"
  })
  if(result){
    console.log(result)
  }
}

refHandler(){
  const elem = this.refs.nameInput;
  console.log(elem.value);
}

}