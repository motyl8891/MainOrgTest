<aura:application controller="TrailheadLessons" implements="flexipage:availableForAllPageTypes">
   	<ltng:require styles="{!$Resource.SLDS + '/assets/styles/salesforce-lightning-design-system.min.css'}"/>
    <aura:attribute name="camp" type="Camping_Item__c" required="false"/>
    <aura:handler name="init" value="{!this}" action="{!c.doGetData}"/>
    <div class="slds">
        <c:campingHeader />
       <c:campingList />
        <div class="slds-col slds-col_padded slds-p-top_large">
            <fieldset class="slds-box slds-theme_default slds-container_small">
                <legend id="newexpenseform" class="slds-text-heading_small slds-p-vertical_medium">
                	Add Camping
                </legend>
                <form class="slds-form_stacked">
                    <c:campingListItem item="{!v.camp}" />
                </form>
            </fieldset>
        </div>
    </div>
</aura:application>