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
      Label   : '{i18n>Wave}'
    },
    {
      Position: 20,
      Value   : status,

      Criticality: StatusCriticality,
        Label : '{i18n>Status}',

    },
    {
      Position     : 40,
      Value        : completionPercent,
      Label        : '{i18n>Progress}',
      Criticality  : progressCriticality
    },
    {
      Position: 50,
      Value   : totalRollouts,
      Label   : '{i18n>TotalRollouts}'
    },
    {
      Position: 60,
      Value   : inProgressRollouts,
      Label   : '{i18n>InProgress}'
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
    UI.PresentationVariant #vh_Waves_name : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : name,
                Descending : false,
            },
        ],
    },
    UI.PresentationVariant #vh_Waves_status : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : status,
                Descending : false,
            },
        ],
    },
);

annotate service.Waves with {
    rag @(
        Common.Label : '{i18n>Rag}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Waves',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : rag,
                    ValueListProperty : 'rag',
                },
            ],
            Label : '{i18n>Raglabel}',
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Waves with {
    status @(
        Common.Label : '{i18n>Status}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Waves',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : status,
                    ValueListProperty : 'status',
                },
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'name',
                    LocalDataProperty : name,
                },
            ],
            Label : 'status',
        },
        Common.ValueListWithFixedValues : true,
        )
};

annotate service.Waves with {
    name @(
        Common.Label : '{i18n>Name1}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Waves',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : name,
                    ValueListProperty : 'name',
                },
            ],
            Label : '{i18n>Namelabel}',
            PresentationVariantQualifier : 'vh_Waves_name',
        },
        Common.ValueListWithFixedValues : true,
    )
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
    UI.SelectionFields #filterBarMacro : [
        
    ],
    UI.LineItem #tableMacro : [
        {
            $Type : 'UI.DataField',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Value : startDate,
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Criticality : StatusCriticality,
            CriticalityRepresentation : #WithIcon,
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
    UI.SelectionFields #filterBarMacro : [
        
    ],
    UI.LineItem #tableMacro : [
        {
            $Type : 'UI.DataField',
            Value : name,
        },
        {
            $Type : 'UI.DataField',
            Value : Status,
            Criticality : StatusCriticality,
            CriticalityRepresentation : #WithoutIcon,
        },
        {
            $Type : 'UI.DataField',
            Value : completionPercent,
            Criticality : completionPercent,
            CriticalityRepresentation : #WithIcon,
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
    UI.LineItem #tableMacro : [
        {
            $Type : 'UI.DataField',
            Value : objects.stream.name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : objects.stream.inProgress,
            Label : 'inProgress',
        },
        {
            $Type : 'UI.DataField',
            Value : objects.stream.completed,
            Label : 'completed',
        },
        {
            $Type : 'UI.DataField',
            Value : objects.stream.totalObjects,
            Label : 'totalObjects',
        },
    ],
    UI.LineItem #tableMacro1 : [
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : 'status',
        },
        {
            $Type : 'UI.DataField',
            Value : inProgress,
            Label : 'inProgress',
        },
        {
            $Type : 'UI.DataField',
            Value : completed,
            Label : 'completed',
        },
        {
            $Type : 'UI.DataField',
            Value : totalObjects,
            Label : 'totalObjects',
        },
    ],
    UI.LineItem #tableMacro2 : [
        {
            $Type : 'UI.DataField',
            Value : name,
            Label : 'name',
        },
        {
            $Type : 'UI.DataField',
            Value : status,
            Label : 'status',
            Criticality : StatusCriticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Value : inProgress,
            Label : 'inProgress',
        },
        {
            $Type : 'UI.DataField',
            Value : completed,
            Label : 'completed',
        },
        {
            $Type : 'UI.DataField',
            Value : totalObjects,
            Label : 'totalObjects',
        },
    ],
);

annotate service.Objects with @(
    UI.LineItem #objects : [
    ]
);

annotate service.Rollouts with {
    status @(
        Common.Label : '{i18n>Status}',
        Common.ExternalID : status,
        )
};

annotate service.Rollouts with {
    name @Common.ExternalID : name
};

