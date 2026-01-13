namespace Braintree.Projects.Agents;

using Microsoft.Inventory.Item;

page 50105 "BTR Items API"
{
    AboutText = 'Provides full CRUD operations for inventory and service items. Enables creation, modification, and deletion of items with details including item type, unit of measure, cost, and pricing information.';
    APIVersion = 'v2.0';
    APIPublisher = 'braintree';
    APIGroup = 'projects';
    EntityCaption = 'Item';
    EntityName = 'item';
    EntitySetName = 'items';
    PageType = API;
    SourceTable = Item;
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(number; Rec."No.") { }
                field(description; Rec.Description) { }
                field(type; Rec.Type) { }
                field(baseUnitOfMeasure; Rec."Base Unit of Measure") { }
                field(unitCost; Rec."Unit Cost") { }
                field(unitPrice; Rec."Unit Price") { }
                field(blocked; Rec.Blocked) { }
            }
        }
    }
}
