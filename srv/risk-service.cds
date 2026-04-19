using { sap.btp.creditrisk as my } from '../db/schema';

service RiskService {
    // This enables the "Create/Edit/Save" buttons automatically in Fiori
    @odata.draft.enabled
    entity CreditBlocks as projection on my.CreditBlocks;

    // Read-only access to invoices within the app
    @readonly
    entity OverdueInvoices as projection on my.OverdueInvoices;
}