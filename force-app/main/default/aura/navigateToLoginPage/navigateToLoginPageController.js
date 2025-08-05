({
    invoke: function (component, event, helper) {
        const url = $A.get("$Label.c.Login_URL");
    window.open(url, "_self"); 
    }
})