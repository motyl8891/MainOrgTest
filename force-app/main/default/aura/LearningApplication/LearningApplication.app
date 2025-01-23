<aura:application >
    <aura:attribute name="msg" type="String" default="Apex" />
    <ltng:require styles="{!$Resource.SLDS + '/assets/styles/salesforce-lightning-design-system.min.css'}"/>
    <aura:handler event="c:dataTransferEvent" action="{!c.searched}"/>
    <aura:handler event="aura:waiting" action="{!c.showSpinner}"/>
    <aura:handler event="aura:doneWaiting" action="{!c.hideSpinner}"/>
    <div class="slds">    
       <!-- <div class="searchHeader">
            <div class="menuBar">
                <c:Menu />
            </div>
            <div class="SalesforceLogo" id="salesforceLogo">
                <img title="My image" src="/img/seasonLogos/2016_summer_2.png" alt="Aura logo"/>
            </div>
            <div class="SearchBox">
                <c:Search />
            </div>
        </div> -->
        <div class="slds-page-header" aura:id="svg_content">
            <![CDATA[
                        <svg aria-hidden="true" class="slds-icon slds-icon-standard-opportunity">
                            <use xlink:href="/assets/icons/standard-sprite/svg/symbols.svg#opportunity"></use>
                        </svg>
       		]]>
            <div class="slds-media__body"> List of {!v.msg} Content </div>
        </div>
        
        <div class="slds-panel">
            <div class="menuBar menuBar--down">
                deedef
            </div>
            <center><ui:spinner aura:id="spinner"/></center>
            <c:dataTable aura:id="dataTable" />
        </div>
    </div>
</aura:application>