using { sap.capire.dmd as db } from '../db/schema';

service DatamigrationService {

  entity Waves as projection on db.Waves {
    ID,
    name,
    startDate,
    endDate,
    actualStartDate,
    actualEndDate,
      status,
    case
      when status = 'COMPLETED'     then 3
      when status = 'IN_PROGRESS'  then 2
      when status = 'ON_HOLD'       then 1
      when status = 'YET_TO_START' then 5
      else 0
    end              as StatusCriticality : Integer,
    rag,

    /* RAG → Criticality */
    case
      when rag = 'G' then 3
      when rag = 'A' then 2
      when rag = 'R' then 1
      else 0
    end as ragCriticality : Integer,
    completionPercent,
    /* Percent → Criticality */
    case
      when completionPercent >= 70 then 3 // Green
      when completionPercent >= 40 then 2   // Amber
      else 1                          // Red
    end as progressCriticality : Integer,

    totalRollouts,
    inProgressRollouts,

    rollouts : redirected to Rollouts
  };

  entity Rollouts as projection on db.Rollouts {
    ID,
    name,
   //  @UI.Hidden
 //wave_id, // added by sp
    status,
    case
      when status = 'COMPLETED'     then 3
      when status = 'IN_PROGRESS'  then 2
      when status = 'ON_HOLD'       then 1
      when status = 'YET_TO_START' then 5
      else 0
    end              as StatusCriticality : Integer,
    startDate,
    actualStartDate,
    reason,
    totalMocks,
    currentMock,
    lastModifiedAt,
    wave : redirected to Waves, // added by sp
    mocks : redirected to Mocks, // added by sp
    wave.name as wave_name
  };

  @readonly
  entity Countries         as projection on db.Countries;



  // @readonly
  // entity RolloutCountries  as projection on db.RolloutCountries;

  @readonly
  entity Mocks             as projection on db.Mocks{
    ID,
    name,
   // rollout_id, // added by
    @Common.Text: StatusText
    @Common.TextArrangement: #TextOnly
    status as Status,

    // Direct Text Mapping
    case
        when status = 'COMPLETED'    then 'Completed'
        when status = 'IN_PROGRESS'  then 'In Progress'
        when status = 'ON_HOLD'      then 'On Hold'
        when status = 'YET_TO_START' then 'Yet to Start'
        else status
    end as StatusText : String,

    // Criticality: 1=Red, 2=Yellow, 3=Green, 5=Blue
    case
        when status = 'COMPLETED'    then 3
        when status = 'IN_PROGRESS'  then 2
        when status = 'ON_HOLD'      then 1
        when status = 'YET_TO_START' then 5
        else 0
    end as StatusCriticality : Integer,

    startDate,
    endDate,
    completionPercent,
    rollout : redirected to Rollouts,   // added by sp
    streams : redirected to Streams
  };

  @readonly
  entity Streams as projection on db.Streams {
    key ID,

    mock_id,

    name,
    @UI.Hidden
    description
    startDate,
    endDate,
    status,
    case
      when status = 'COMPLETED'    then 3
      when status = 'YET_TO_START' then 0
      when status = 'IN_PROGRESS'  then 2
      when status = 'ON_HOLD'       then 1
      else 0
    end             as StatusCriticality : Integer,
    lastModifiedAt  as time,
    lastModifiedBy  as owner,
    notes           as remarks,

    totalObjects,
    success,
    failed,
    yetToStart,
    inProgress,
    completed,
    mock,
  
    objects : redirected to Objects // added by sp

  };

    @readonly
    entity Objects           as projection on db.Objects{
      key ID,
      stream_id, // added by sp
      name,
      description,
      dataType,
      extractionMethod,
      transformationMethod,
      loadingMethod,
      totalRecords,
      recordsLoaded,
      remarks,
      stream,
      startDate,
      endDate

    };

    entity Users as projection on db.Users{
      key ID,
    username,
    password,    
    email,        
    roles,     
    active
    };

  action login(username: String, password: String) returns Boolean;


}