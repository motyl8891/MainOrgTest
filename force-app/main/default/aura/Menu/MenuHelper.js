({
	doSearch : function(component) {
        var searchTerm;
        try {
	        searchTerm = component.get("v.term");
			// $A.get("e.c:dataTransferEvent").setParams({term: searchTerm}).fire();
        } catch(e) {
            alert('Exception : '  + e);
        }
	},
    doToggle : function(component) {
        //var toggleText = component.find("menuContent");
        var i;
        var toggleText = document.getElementsByClassName("menu-Item-Link");
        var toggleImage = document.getElementsByClassName("menu-Item-image");
        console.log(toggleImage);
        for (i = toggleText.length - 1; i >= 0; i--) {
            $A.util.toggleClass(toggleText[i], "hide");
        };
//        for (var i = toggleImage.length - 1; i >= 0; i--) {
//            $A.util.toggleClass(toggleImage[i], "show");
//        };
    }
})