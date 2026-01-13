namespace Braintree.Projects.Agents.Resource;

using Microsoft.HumanResources.Absence;

page 50110 "BTR Employee Absence API"
{
    AboutText = 'Provides read-only access to employee absence records. Enables retrieval of absence periods, cause codes, and duration information for resource capacity and availability analysis.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Editable = false;
    EntityName = 'employeeAbsence';
    EntitySetName = 'employeeAbsences';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Employee Absence";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(employeeNo; Rec."Employee No.") { }
                field(fromDate; Rec."From Date") { }
                field(toDate; Rec."To Date") { }
                field(causeOfAbsenceCode; Rec."Cause of Absence Code") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
                field(unitOfMeasureCode; Rec."Unit of Measure Code") { }
                field(comment; Rec.Comment) { }
                field(systemCreatedAt; Rec.SystemCreatedAt) { }
                field(systemCreatedBy; Rec.SystemCreatedBy) { }
            }
        }
    }
}
