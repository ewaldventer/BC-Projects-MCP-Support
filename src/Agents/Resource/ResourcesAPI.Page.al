namespace Braintree.Projects.Agents.Resource;

using Microsoft.HumanResources.Employee;
using Microsoft.Projects.Resources.Resource;

page 50104 "BTR Resources API"
{
    AboutText = 'Provides full CRUD operations for resource management. Enables creation, modification, and retrieval of resources including people and machines with cost and pricing information. Links resources to employee records when available.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    DelayedInsert = true;
    EntityCaption = 'Resource';
    EntityName = 'resource';
    EntitySetName = 'resources';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = Resource;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(number; Rec."No.") { }
                field(name; Rec.Name) { }
                field(type; Rec.Type) { }
                field(baseUnitOfMeasure; Rec."Base Unit of Measure") { }
                field(unitCost; Rec."Unit Cost") { }
                field(unitPrice; Rec."Unit Price") { }
                field(blocked; Rec.Blocked) { }
                field(isPlaceholder; Rec."BTR Is Placeholder") { }
                field(employeeNo; Employee."No.") { }
                field(employeeId; Employee.SystemId) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Employee.SetRange("Resource No.", Rec."No.");
        if not Employee.FindFirst() then
            Clear(Employee);
    end;

    var
        Employee: Record Employee;
}
