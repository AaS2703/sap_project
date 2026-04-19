using RiskService as service from '../../srv/risk-service';
annotate service.CreditBlocks with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'customerName',
                Value : customerName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'customerID',
                Value : customerID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'totalRiskValue',
                Value : totalRiskValue,
            },
            {
                $Type : 'UI.DataField',
                Label : 'riskScore',
                Value : riskScore,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status',
                Value : status,
            },
            {
                $Type : 'UI.DataField',
                Label : 'priority',
                Value : priority,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'customerName',
            Value : customerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'customerID',
            Value : customerID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'totalRiskValue',
            Value : totalRiskValue,
        },
        {
            $Type : 'UI.DataField',
            Label : 'riskScore',
            Value : riskScore,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status',
            Value : status,
        },
    ],
);

