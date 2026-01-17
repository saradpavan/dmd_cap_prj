sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"sap/capire/dmdsp2/project2/test/integration/pages/WavesMain"
], function (JourneyRunner, WavesMain) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('sap/capire/dmdsp2/project2') + '/test/flp.html#app-preview',
        pages: {
			onTheWavesMain: WavesMain
        },
        async: true
    });

    return runner;
});

