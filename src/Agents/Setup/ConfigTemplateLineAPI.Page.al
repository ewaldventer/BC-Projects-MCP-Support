namespace Braintree.Projects.Agents.Setup;

using System.IO;

/// <summary>
/// API page for exposing Configuration Template Lines via REST API.
/// Provides read-only access to the lines within configuration templates.
/// </summary>
/// <remarks>
/// This API enables external systems to:
/// - List configuration template lines for a specific template
/// - Retrieve line details including field mappings, default values, and validation rules
/// - Access metadata about fields and their relationships
/// 
/// Key capabilities:
/// - Filters by Data Template Code to retrieve lines for specific templates
/// - Exposes field-level metadata (Field ID, Field Name, Table ID, etc.)
/// - Includes default values and reference information for each line
/// - Provides mandatory field indicators and relation check settings
/// 
/// The page is read-only and does not support create, update, or delete operations.
/// </remarks>
page 50108 "BTR Config Template Line API"
{
    AboutText = 'Provides read-only access to configuration template line details. Exposes field-level metadata, default values, validation rules, and relationships for understanding template structure and content.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    DelayedInsert = true;
    EntityName = 'configTemplateLine';
    EntitySetName = 'configTemplateLines';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Config. Template Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(dataTemplateCode; Rec."Data Template Code") { }
                field(lineNo; Rec."Line No.") { }
                field(type; Rec."Type") { }
                field(fieldID; Rec."Field ID") { }
                field(fieldName; Rec."Field Name") { }
                field(tableID; Rec."Table ID") { }
                field(tableName; Rec."Table Name") { }
                field(templateCode; Rec."Template Code") { }
                field(templateDescription; Rec."Template Description") { }
                field(mandatory; Rec.Mandatory) { }
                field(reference; Rec.Reference) { }
                field(defaultValue; Rec."Default Value") { }
                field("tableCaption"; Rec."Table Caption") { }
                field("fieldCaption"; Rec."Field Caption") { }
                field(skipRelationCheck; Rec."Skip Relation Check") { }
                field(languageID; Rec."Language ID") { }
            }
        }
    }
}
