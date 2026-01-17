using DatamigrationService as service from '../../srv/service';

annotate service.Waves with @(
  UI.Chart: {
    ChartType: #Column,
    Measures: [ completionPercent ],
    Dimensions: [ status ]
  }
);
