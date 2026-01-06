/*
  Common Annotations shared by all apps
*/

using { sap.capire.dmd_sp_2 as my } from '../db/schema';
using { sap.common } from '@sap/cds/common';

////////////////////////////////////////////////////////////////////////////
//
//  Waves – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Waves with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [
      ID,
      name,
      status,
      rag
    ],
    LineItem: [
      { Value: ID, Label: 'Wave ID' },
      { Value: name, Label: 'Wave Name' },
      { Value: status },
      { Value: rag },
      { Value: completionPercent, Label: 'Completion %' }
    ]
  }
) {
  ID @Common: {
    SemanticObject: 'Waves',
    Text: name,
    TextArrangement: #TextOnly
  };
};

////////////////////////////////////////////////////////////////////////////
//
//  Waves – Elements
//
////////////////////////////////////////////////////////////////////////////

annotate my.Waves with {
  ID                @title: 'Wave ID';
  name              @title: 'Wave Name';
  status            @title: 'Status';
  rag               @title: 'RAG';
  completionPercent @title: 'Completion %';
  startDate         @title: 'Start Date';
  endDate           @title: 'End Date';
  actualStartDate   @title: 'Actual Start Date';
  actualEndDate     @title: 'Actual End Date';
}

////////////////////////////////////////////////////////////////////////////
//
//  Rollouts – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Rollouts with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [
      ID,
      name,
      status,
      rag
    ],
    LineItem: [
      { Value: ID, Label: 'Rollout ID' },
      { Value: name },
      { Value: wave.name, Label: 'Wave' },
      { Value: status },
      { Value: rag },
      { Value: completionPercent }
    ]
  }
) {
  ID @Common: {
    SemanticObject: 'Rollouts',
    Text: name,
    TextArrangement: #TextOnly
  };
};

////////////////////////////////////////////////////////////////////////////
//
//  Rollouts – Elements
//
////////////////////////////////////////////////////////////////////////////

annotate my.Rollouts with {
  ID                @title: 'Rollout ID';
  name              @title: 'Rollout Name';
  status            @title: 'Status';
  rag               @title: 'RAG';
  completionPercent @title: 'Completion %';
  startDate         @title: 'Start Date';
  endDate           @title: 'End Date';
  goLivePlannedDate @title: 'Go-Live Planned';
  goLiveActualDate  @title: 'Go-Live Actual';
  wave              @title: 'Wave';
}

////////////////////////////////////////////////////////////////////////////
//
//  Mocks – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Mocks with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [
      ID,
      name,
      owner,
      status
    ],
    LineItem: [
      { Value: ID, Label: 'Mock ID' },
      { Value: name },
      { Value: owner },
      { Value: status },
      { Value: rag },
      { Value: completionPercent }
    ]
  }
) {
  ID @Common: {
    SemanticObject: 'Mocks',
    Text: name,
    TextArrangement: #TextOnly
  };
};

////////////////////////////////////////////////////////////////////////////
//
//  Mocks – Elements
//
////////////////////////////////////////////////////////////////////////////

annotate my.Mocks with {
  ID                @title: 'Mock ID';
  name              @title: 'Mock Name';
  owner             @title: 'Owner';
  status            @title: 'Status';
  rag               @title: 'RAG';
  completionPercent @title: 'Completion %';
  startDate         @title: 'Start Date';
  endDate           @title: 'End Date';
  actualStartDate   @title: 'Actual Start Date';
  actualEndDate     @title: 'Actual End Date';
}

////////////////////////////////////////////////////////////////////////////
//
//  Mock Streams – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.MockStreams with @(
  Common.SemanticKey: [mockStreamID],
  UI: {
    Identification: [{ Value: mockStreamID }],
    SelectionFields: [
      mockStreamID,
      status,
      rag
    ],
    LineItem: [
      { Value: mockStreamID, Label: 'Mock Stream ID' },
      { Value: mock.name, Label: 'Mock' },
      { Value: stream.name, Label: 'Stream' },
      { Value: status },
      { Value: rag }
    ]
  }
);

////////////////////////////////////////////////////////////////////////////
//
//  Mock Stream Objects – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.MockStreamObjects with @(
  UI: {
    Identification: [{ Value: object.name }],
    SelectionFields: [
      dataType,
      status,
      rag
    ],
    LineItem: [
      { Value: object.name, Label: 'Object' },
      { Value: dataType },
      { Value: extractionMethod },
      { Value: transformationMethod },
      { Value: loadingMethod },
      { Value: status },
      { Value: rag }
    ]
  }
);

////////////////////////////////////////////////////////////////////////////
//
//  Countries – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Countries with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [ name ],
    LineItem: [
      { Value: name },
      { Value: countryCode }
    ]
  }
);

////////////////////////////////////////////////////////////////////////////
//
//  Streams – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Streams with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [ name ],
    LineItem: [
      { Value: name },
      { Value: description }
    ]
  }
);

////////////////////////////////////////////////////////////////////////////
//
//  Objects – List
//
////////////////////////////////////////////////////////////////////////////

annotate my.Objects with @(
  Common.SemanticKey: [ID],
  UI: {
    Identification: [{ Value: name }],
    SelectionFields: [ name ],
    LineItem: [
      { Value: name },
      { Value: description }
    ]
  }
);

////////////////////////////////////////////////////////////////////////////
//
//  Common Labels
//
////////////////////////////////////////////////////////////////////////////

annotate my.MockStreamObjects with {
  dataType             @Common.Label: 'Data Type';
  extractionMethod     @Common.Label: 'Extraction Method';
  transformationMethod @Common.Label: 'Transformation Method';
  loadingMethod        @Common.Label: 'Loading Method';
}