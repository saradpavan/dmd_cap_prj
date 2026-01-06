// sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
//     'use strict';

//     var CustomPageDefinitions = {
//         actions: {},
//         assertions: {}
//     };

//     return new ListReport(
//         {
//             appId: 'project1',
//             componentId: 'WavesList',
//             contextPath: '/Waves'
//         },
//         CustomPageDefinitions
//     );
// });


sap.ui.define([
    "sap/fe/test/ListReport"
], function (ListReport) {
    "use strict";

    return new ListReport(
        {
            appId: "project1",
            componentId: "WavesList",
            contextPath: "/Waves"
        },
        {
            actions: {
                iNavigateToFirstObjectPage: function () {
                    return this.iNavigateToObjectPage(0);
                }
            },
            assertions: {}
        }
    );
});
