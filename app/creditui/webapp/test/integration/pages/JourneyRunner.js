sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"creditui/test/integration/pages/CreditBlocksList",
	"creditui/test/integration/pages/CreditBlocksObjectPage"
], function (JourneyRunner, CreditBlocksList, CreditBlocksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('creditui') + '/test/flp.html#app-preview',
        pages: {
			onTheCreditBlocksList: CreditBlocksList,
			onTheCreditBlocksObjectPage: CreditBlocksObjectPage
        },
        async: true
    });

    return runner;
});

