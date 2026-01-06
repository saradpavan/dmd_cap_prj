const cds = require('@sap/cds');

module.exports = class DatamigrationService extends cds.ApplicationService { init() {

    const {
        Waves,
        Rollouts,
        Countries,
        Streams,
        Objects,
        RolloutCountries,
        Mocks,
        MockStreams,
        MockStreamObjects
    } = this.entities;

    this.on('READ', 'StatusValues', (req) => {
        return [
            { code: 'COMPLETED'},
            { code: 'IN_PROGRESS'},
            { code: 'ON_HOLD'},
            { code: 'YET_TO_START'}
        ]
    })

    // 🚫 Block all non-READ operations (extra safety)
    const rejectWrite = req =>
        req.reject(405, 'Write operations are not allowed');

    this.on(['CREATE', 'UPDATE', 'DELETE'], rejectWrite);
    // Delegate requests to the underlying generic service
    return super.init()
}}