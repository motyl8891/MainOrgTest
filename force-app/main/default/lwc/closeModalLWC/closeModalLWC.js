import { LightningElement } from 'lwc';
import { CloseActionScreenEvent } from 'lightning/actions';
import {
    FlowAttributeChangeEvent,
    FlowNavigationNextEvent,
    FlowNavigationFinishEvent
} from 'lightning/flowSupport';
export default class CloseModalLWC extends LightningElement {
    closeQuickAction() {
        console.log('dsds');
        this.dispatchEvent(new CloseActionScreenEvent());
        
    }
    connectedCallback() {
        console.log('this conectedCallback ');
        
    } 
    renderedCallback() {
        try{
            const navigateFinishEvent = new FlowNavigationFinishEvent();
            this.dispatchEvent(navigateFinishEvent);
        } catch(error) {
            console.error(error);
        }
    }

    handleGoNext() {
        // check if NEXT is allowed on this screen
        // navigate to the next screen
        const navigateFinishEvent = new FlowNavigationFinishEvent();
        this.dispatchEvent(navigateFinishEvent);
    }

}