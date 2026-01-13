namespace Braintree.Projects.Agents.Resource;

using Microsoft.Service.Resources;

page 50112 "BTR Resource Skill API"
{
    AboutText = 'Provides full CRUD operations for resource competencies and skills. Enables creation and management of skill assignments to resources for capability-based resource planning and allocation.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    DelayedInsert = true;
    EntityName = 'competency';
    EntitySetName = 'competencies';
    ODataKeyFields = SystemId;
    PageType = API;
    PopulateAllFields = true;
    SourceTable = "Resource Skill";
    SourceTableView = where("Type" = const(Resource));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Editable = false;
                }
                field(type; Rec."Type")
                {
                    Editable = false;
                }
                field(resourceNo; Rec."No.") { }
                field(skillCode; Rec."Skill Code") { }
            }
        }
    }
}
