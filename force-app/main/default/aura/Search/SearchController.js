({	
    doInit : function(component, event, helper) {
    },
    
    showSearchResult : function(component, event, helper) {
        component.set("v.toDisplay", component.get("v.data"));
    },
    
    hideSearchResult : function(component, event, helper) {
        component.set("v.toDisplay", null);
    },
    
    setSearchResultEvent : function(component, event, helper) {
        var objectHandler = event.getSource();
        console.log(objectHandler.getLocalId());
        console.log(objectHandler.get("v.value"));
    },
    
    handlerAction : function(component, event, helper) {
        var searchData = event.getParam("searchData");
        component.set("v.data", searchData);
    },
    
    search : function(component, event, helper) {
        
        var i;
        var j;
        var query = component.find("inputQuery").get("v.value").replace('\\', '\\\\'),
            val = '^(?=.*\\b',// + $A.util.trim(query).split(/\s+/).join('\\b)(?=.*\\b') + ').*$'
            reg = RegExp(val, 'i'),
            searchData = component.get("v.data"),
            searchResults = [],
            searchResultsId = [],
            keys = [],
            text,
            currentSearchDataId,
            currentSearchData;
        
        for(i=0; i < searchData.length; ++i) {
            currentSearchData = searchData[i];
            keys = Object.keys(currentSearchData);
            for (j = 0; j < keys.length; ++j) {
                
                text = currentSearchData[keys[j]]+"".replace(/\s+/g, ' ');
                if(reg.test(text)) {
                    
                    searchResults.push(currentSearchData);
                    searchResultsId.push(currentSearchData["Id"]);
                    break;
                }
            }
        }
        console.log(searchResults);
        component.set("v.toDisplay",searchResults);
        
        if(event.getParams().keyCode == 13 && query!="") {
            console.log(searchResultsId);
            $A.get("e.c:SearchDataLoadEvent").setParams({
                resultId: searchResultsId,
                searchData: searchData})
            .fire();
        } 
    },
})