namespace sap.btp.creditrisk;
using { managed, cuid } from '@sap/cds/common';

// MASTER TABLE: The Credit Block Case
entity CreditBlocks : managed, cuid {
    customerName   : String(100);
    customerID     : String(10);
    totalRiskValue : Decimal(15, 2);
    riskScore      : Integer; // 1 to 100
    status         : String(20) default 'Blocked'; // Blocked, Released, Rejected
    priority       : String(10); // High, Medium, Low
    
    // Relationship: One Blocked Order has Many Overdue Invoices
    items          : Composition of many OverdueInvoices on items.parent = $self;
}

// DETAIL TABLE: The unpaid invoices causing the block
entity OverdueInvoices : managed, cuid {
    parent        : Association to CreditBlocks;
    invoiceNumber : String(20);
    daysOverdue   : Integer;
    amount        : Decimal(15, 2);
    currency      : String(3) default 'USD';
}