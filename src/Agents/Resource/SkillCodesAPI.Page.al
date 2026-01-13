namespace Braintree.Projects.Agents.Resource;

using Microsoft.Service.Setup;

page 50113 "BTR Skill Codes API"
{
    AboutText = 'Provides full CRUD operations for skill code management. Enables creation, modification, and retrieval of skill definitions used for resource capability tracking and project resource matching.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'btrSkillCodesAPI';
    DelayedInsert = true;
    EntityName = 'skillCode';
    EntitySetName = 'skillCodes';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Skill Code";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field("code"; Rec."Code") { }
                field(description; Rec.Description) { }
            }
        }
    }
}
