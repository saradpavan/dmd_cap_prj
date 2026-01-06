using DatamigrationService as service from '../../srv/service';

annotate service.Waves with @(
    UI.LineItem : [
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.LineItem #tableView : [
            {
      Position: 10,
      Value   : name,
      Label   : 'Wave'
    },
    {
      Position: 20,
      Value   : status,

      Criticality: StatusCriticality

    },
    {
      Position   : 30,
      Value      : rag,
      Criticality: ragCriticality
    },
    {
      Position     : 40,
      Value        : completionPercent,
      Label        : 'Progress',
      Criticality  : progressCriticality
    },
    {
      Position: 50,
      Value   : totalRollouts,
      Label   : 'Total Rollouts'
    },
    {
      Position: 60,
      Value   : inProgressRollouts,
      Label   : 'In Progress'
    }
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
    UI.SelectionFields : [
        name,
        status,
        rag,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'rollout-list',
            ID : 'rolloutlist',
            Target : 'rollouts/@UI.LineItem#rolloutlist',
        },
    ],
    UI.DataPoint #startDate : {
        $Type : 'UI.DataPointType',
        Value : startDate,
        Title : 'startDate',
    },
    UI.DataPoint #endDate : {
        $Type : 'UI.DataPointType',
        Value : endDate,
        Title : 'endDate',
    },
    UI.DataPoint #actualStartDate : {
        $Type : 'UI.DataPointType',
        Value : actualStartDate,
        Title : 'actualStartDate',
    },
    UI.DataPoint #actualEndDate : {
        $Type : 'UI.DataPointType',
        Value : actualEndDate,
        Title : 'actualEndDate',
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'startDate',
            Target : '@UI.DataPoint#startDate',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'endDate',
            Target : '@UI.DataPoint#endDate',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'actualStartDate',
            Target : '@UI.DataPoint#actualStartDate',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'actualEndDate',
            Target : '@UI.DataPoint#actualEndDate',
        },
    ],
    UI.DataPoint #progress : {
        $Type : 'UI.DataPointType',
        Value : StatusCriticality,
        Title : 'StatusCriticality',
        TargetValue : 100,
        Visualization : #Progress,
    },
);

annotate service.Waves with {
    rag @Common.Label : 'rag'
};

annotate service.Waves with {
    status @Common.Label : 'status'
};

annotate service.Waves with {
    name @Common.Label : 'name'
};

annotate service.Rollouts with @(
    UI.LineItem #tableView : [
        {
      Value: name,
      Label: 'Rollout Name'
    },
    {
      Value      : status,
      Label      : 'Status',
      Criticality: StatusCriticality
    },
    {
      Value: startDate,
      Label: 'Planned Date'
    },
    {
      Value: actualStartDate,
      Label: 'Actual Date'
    },
    {
      Value: reason,
      Label: 'Reason'
    },
    {
      Value: totalMocks,
      Label: 'Total Mocks'
    },
    {
      Value: currentMock,
      Label: 'Current Mocks'
    },
    {
      Value: lastModifiedAt,
      Label: 'Last Modified At'
    }
    ],

    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View Rollouts',
    },
        UI.SelectionFields : [
        status,
        currentMock,
        wave_name,
        rag,
    ],
    UI.LineItem #rolloutlist : [
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'rollout name',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : 'status',
            Criticality : StatusCriticality,
        },
        {
            $Type : 'UI.DataField',
            Value : wave.rollouts.startDate,
            Label : 'planned Date',
        },
        {
            $Type : 'UI.DataField',
            Value : wave.rollouts.actualStartDate,
            Label : 'actual Date',
        },
        {
            $Type : 'UI.DataField',
            Value : wave.rollouts.reason,
            Label : 'reason',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'mock-list',
            ID : 'mocklist',
            Target : 'mocks/@UI.LineItem#mocklist',
        },
    ],
);

annotate service.Mocks with @(
    UI.LineItem #mocklist : [
        {
            $Type : 'UI.DataField',
            Value : ID,
            Label : 'S NO',
        },
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'MOCK',
        },
        {
            $Type : 'UI.DataField',
            Value : Status,
            Label : 'Status',
            Criticality : StatusCriticality,
        },
        {
            $Type : 'UI.DataField',
            Value : startDate,
            Label : 'Start Date',
        },
        {
            $Type : 'UI.DataField',
            Value : endDate,
            Label : 'End Date',
        },
        {
            $Type : 'UI.DataField',
            Value : completionPercent,
            Label : 'completionPercent',
            Criticality : rollout.wave.progressCriticality,
            CriticalityRepresentation : #WithIcon,
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'streams',
            ID : 'streams',
            Target : 'streams/@UI.LineItem#streams',
        },
    ],
);

annotate service.Streams with @(
    UI.LineItem #streams : [
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'Stream name',
        },
        {
            $Type : 'UI.DataField',
            Value : startDate,
            Label : 'startDate',
        },
        {
            $Type : 'UI.DataField',
            Value : owner,
            Label : 'owner',
        },
        {
            $Type : 'UI.DataField',
            Value : totalObjects,
            Label : 'total Objects',
        },
        {
            $Type : 'UI.DataField',
            Value : success,
            Label : 'success',
        },
        {
            $Type : 'UI.DataField',
            Value : failed,
            Label : 'failed',
        },
        {
            $Type : 'UI.DataField',
            Value : inProgress,
            Label : 'in Progress',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'objects',
            ID : 'objects',
            Target : 'objects/@UI.LineItem#objects',
        },
    ],
);

annotate service.Objects with @(
    UI.LineItem #objects : [
    ]
);

