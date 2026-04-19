const cds = require('@sap/cds')

module.exports = cds.service.impl(async function() {
    this.after('READ', 'CreditBlocks', (each) => {
        // High Risk logic
        if (each.riskScore >= 80) {
            each.priority = 'High';
            each.criticality = 1; // 1 = Red color in Fiori
        } else if (each.riskScore >= 50) {
            each.priority = 'Medium';
            each.criticality = 2; // 2 = Orange/Yellow color
        } else {
            each.priority = 'Low';
            each.criticality = 3; // 3 = Green color
        }
    })
})