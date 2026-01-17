using { Currency, managed,cuid , sap } from '@sap/cds/common';
namespace sap.capire.dmd;

/* =======================
   ENUMS
   ======================= */

type WaveStatus : String enum {
  // YET_TO_START = 'YET_TO_START';
  // IN_PROGRESS = 'IN_PROGRESS';
  // COMPLETED = 'COMPLETED';
  // ON_HOLD = 'ON_HOLD';

    YET_TO_START;
    IN_PROGRESS;
    COMPLETED;
    ON_HOLD;
}

type RagStatus : String enum {
  R;
  A;
  G;
}

type DataType : String enum {
  MASTER;
  TRANSACTION;
}

type ExtractionMethod : String enum {
  FULL;
  DELTA;
  INCREMENTAL;
}

type TransformationMethod : String enum {
  NONE;
  STANDARD;
  CUSTOM;
}

type LoadingMethod : String enum {
  INSERT;
  UPSERT;
  MERGE;
}

type LoadStatus : String enum {
  YET_TO_START;
  IN_PROGRESS;
  SUCCESS;
  FAILED;
}

type mock_name : String enum {
    MOCK1;
    MOCK2;
    MOCK3;
    Dress_Rehearsal;
    Cut_over;
}

type UserRole  : String enum {
    ADMIN;
    USER;
    GUEST;
}

// type mock_status_  : String enum{
//     PLANNED;
//     IN_PROGRESS;    
//     COMPLETED;
//     CANCELLED;
// }

/* =======================
   MASTER DATA
   ======================= */

entity Waves @(cds.persistence.name: 'Waves') : cuid ,managed{
  key ID            : Integer  @cds.autoIncrement;
  name              : String(30) @mandatory @assert.unique;
  startDate         : Date;
  endDate           : Date;
  actualStartDate   : Date;
  actualEndDate     : Date;
  status            : WaveStatus @mandatory;
  rag               : RagStatus;
  completionPercent : Integer @assert.range: [0,100];
  totalRollouts: Integer;
  inProgressRollouts: Integer;

  rollouts          : Composition of many Rollouts
                        on rollouts.wave = $self;

  createdAt         : Timestamp;
  createdBy         : String;
  lastModifiedAt    : Timestamp;
  lastModifiedBy    : String;
}


// entity Waves : managed {
//     key ID           : Integer   @cds.autoIncrement;
//     name             : String(30) @assert.unique;
//     startDate : Date;
//     endDate   : Date;
//     actualStartDate  : Date;
//     actualEndDate    : Date;
//     status           : WaveStatus;
//     rag     : RagStatus;
//     completionPercent : Integer @assert.range: [0,100];
//     created_by       : String(12);
//     last_modified_by : String(12);
// }

entity Rollouts @(cds.persistence.name: 'Rollouts') : managed{
  key ID            : Integer @cds.autoIncrement;
  //wave_id              : Integer; // added by sp.
  name              : String(30) @mandatory @assert.unique;
 // country_id           : Integer @assert.unique; // added by sp
  status            : WaveStatus @mandatory;
  rag               : RagStatus;
  completionPercent : Integer  @assert.range: [0,100];
  startDate         : Date;
  endDate           : Date;
  actualStartDate   : Date;
  actualEndDate     : Date;
  goLivePlannedDate : Date;
  goLiveActualDate  : Date;
  reason            : String;
  openBlockers      : String;
  createdAt         : Timestamp  @default: 'now()';
  createdBy         : String;
  lastModifiedAt    : Timestamp;
  lastModifiedBy    : String;
  totalMocks        : Integer;
  currentMock       : String;

  wave              : Association to Waves ;//on wave.ID = wave_id ;

  mocks             : Composition of many Mocks
                        on mocks.rollout = $self;

  country              : association to Countries ;//on country.ID = country_id; // added by sp.

  // rolloutCountries  : Composition of many RolloutCountries
  //                       on rolloutCountries.rollout = $self;
}


// entity Rollouts {
//     key ID               : Integer   @cds.autoIncrement;
//     wave_id              : Integer;
//     name                 : String(30) @assert.unique;
//     country_id           : Integer;
//     status               : WaveStatus;
//     rag                  : RagStatus;
//     completion_percent   : Integer    @assert.range: [0,100];
//     planned_start_date   : Date;
//     planned_end_date     : Date;
//     actual_start_date    : Date;
//     actual_end_date      : Date;
//     golive_planned_date  : Date;
//     golive_actual_date   : Date;
//     reason               : String; // text in SQL maps to String without length in CDS
//     open_blockers        : String;
//     created_at           : Timestamp  @default: 'now()';
//     created_by           : String(12);
//     last_modified_at     : Timestamp;
//     last_modified_by     : String(12);

//     // Associations / Foreign Keys
//     wave                 : association to Waves on wave.ID = wave_id;
//     country              : association to Countries on country.ID = country_id;
// }

entity Countries @(cds.persistence.name: 'Countries') : managed {
  key ID        : Integer;
  name          : String(30) @mandatory;
  countryCode  : String(2);
}

// entity Countries {
//     key ID          : Integer   @cds.autoIncrement;
//     name            : String(30);
//     country_code    : String(2);
// }


/* =======================
   TRANSACTIONAL DATA
   ======================= */

// entity RolloutCountries : managed {
//   key rollout       : Association to Rollouts @mandatory;
//   key country       : Association to Countries @mandatory;

//   countryName       : String(30);
//   status            : WaveStatus @mandatory;
//   rag               : RagStatus;
//   startDate         : Date;
//   endDate           : Date;
//   actualStartDate   : Date;
//   actualEndDate     : Date;
// }

entity Mocks @(cds.persistence.name: 'Mocks') : managed {
  key ID            : Integer  @cds.autoIncrement;
 // rollout_id            : Integer;  // added by sp.
  name              : String(20);
  owner             : String(12);
  startDate         : Date;
  endDate           : Date;
  actualStartDate   : Date;
  actualEndDate     : Date;
  status            : WaveStatus;
  rag               : RagStatus;
  completionPercent : Integer  @assert.range: [0,100];

  rollout           : Association to Rollouts @mandatory; // on rollout.ID = rollout_id @mandatory;

  streams           : Composition of many Streams
                        on streams.mock = $self;
}


// entity Mocks {
//     key ID               : Integer   @cds.autoIncrement;
//     rollout_id            : Integer;
//     name                  : mock_name;
//     owner                 : String(12);
//     start_date            : Date;
//     end_date              : Date;
//     actual_start_date     : Date;
//     actual_end_date       : Date;
//     status                : LoadStatus;
//     rag                   : RagStatus;
//     completion_percent    : Integer    @assert.range: [0,100];
//     created_at            : Timestamp  @default: 'now()';
//     created_by            : String(12);
//     last_modified_at      : Timestamp;
//     last_modified_by      : String(12);

//     // Associations / Foreign Keys
//     rollout               : association to Rollouts on rollout.ID = rollout_id;
// }



entity Streams @(cds.persistence.name: 'Streams') : managed {
  key ID           : Integer  @cds.autoIncrement;
  mock_id : Integer;
  name             : String(30);
  description      : String;
  notes            : String;
  startDate        : Date;
  endDate          : Date;
  actualStartDate  : Date;
  actualEndDate    : Date;
  status           : WaveStatus;
  rag              : RagStatus;
  createdAt         : Timestamp;
  createdBy         : String;
  lastModifiedAt    : Timestamp;
  lastModifiedBy    : String;
  totalObjects      : Integer;
  success           : Integer;
  failed            : Integer;
  yetToStart        : Integer;
  inProgress        : Integer;
  completed         : Integer;

  mock              : Association to Mocks on mock.ID = mock_id  @mandatory;
  objects           : Composition of many Objects
                        on objects.stream = $self;
  
}



// entity Streams {
//     key ID          : Integer   @cds.autoIncrement;
//     name            : String(50);
//     description     : String;   // text → String without length
// }


entity Objects @(cds.persistence.name: 'Objects') : managed {
  key ID          : Integer;
  stream_id : Integer; // added by sp
  name            : String(20);
  description     : String;
  stream        : Association to Streams on stream.ID = stream_id @mandatory;

  dataType              : DataType;
  extractionMethod      : ExtractionMethod;
  transformationMethod  : TransformationMethod;
  loadingMethod         : LoadingMethod;

  totalRecords          : Integer;
  recordsLoaded         : Integer;
  remarks               : String;

  startDate             : Date;
  endDate               : Date;
  actualStartDate       : Date;
  actualEndDate         : Date;

  status                : LoadStatus;
  rag                   : RagStatus;
}




entity Users  @(cds.persistence.name: 'Users'): managed {
    key ID       : Integer @cds.autoIncrement;
    username     : String(50) @mandatory @assert.unique;
    password     : String(255) @mandatory;
    email        : String(100);
    roles        : UserRole;
    active       : Boolean;
}


entity StatusValues @(cds.persistence.name: 'StatusValues')  {
  key code: String;
  text: String;
}

entity StatusVH @(cds.persistence.name: 'StatusVH') {
  key Status : WaveStatus;
}