({
	checkField : function(component, fieldName) {
		var requestedField = component.find(fieldName);
        var fieldValue = requestedField.get("v.value");
        if ($A.util.isEmpty(fieldValue)){            
            requestedField.set("v.errors", [{message: fieldName + " can't be blank."}]);
            return false;
        }
        else {            
            requestedField.set("v.errors", null);
            return true;
        }
	}
})