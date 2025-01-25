import { LightningElement } from 'lwc';
import {
    FlowNavigationFinishEvent
} from 'lightning/flowSupport';
export default class CloseModalLWC extends LightningElement {
    connectedCallback() {
        console.log('this connectedCallback ');
        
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