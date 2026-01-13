namespace Braintree.Projects.Agents.Setup;

using Braintree.Projects.Agents.Project;
using Braintree.Projects.Agents.Resource;
using Microsoft.Projects.Project.Job;
using Microsoft.Projects.Project.Planning;
using Microsoft.Projects.Resources.Resource;
using Microsoft.Service.Resources;
using Microsoft.Service.Setup;
using System.IO;

/// <summary>
/// API page for exposing Configuration Templates via REST API.
/// Provides read-only access to enabled configuration templates and supports creating instances from templates.
/// </summary>
/// <remarks>
/// This API enables external systems to:
/// - List available configuration templates
/// - Retrieve template details and metadata
/// - Create new records from configuration templates
/// 
/// Only enabled templates are exposed through this API.
/// </remarks>
page 50115 "BTR Configuration Template API"
{
    AboutText = 'Provides read-only access to configuration templates for rapid data entry and record creation. Enables creation of new records from templates with the CreateInstance action, reducing setup time and ensuring consistency.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    DelayedInsert = true;
    EntityCaption = 'Configuration Template';
    EntityName = 'configTemplate';
    EntitySetName = 'configTemplates';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Config. Template Header";
    SourceTableView = where(Enabled = const(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field("code"; Rec."Code") { }
                field(description; Rec.Description) { }
                field("tableCaption"; Rec."Table Caption") { }
                field(tableID; Rec."Table ID") { }
                field(tableName; Rec."Table Name") { }
                field(enabled; Rec.Enabled) { }
            }
        }
    }

    [ServiceEnabled]
    procedure CreateInstance(var actionContext: WebServiceActionContext)
    var
        configTemplateMgt: Codeunit "Config. Template Management";
        recRef: RecordRef;
        fldRef: FieldRef;
    begin
        if Rec."Table ID" <> 0 then begin
            recRef.Open(Rec."Table ID");
            configTemplateMgt.UpdateRecord(Rec, recRef);

            actionContext.SetObjectType(ObjectType::Page);
            case Rec."Table ID" of
                Database::Resource:
                    actionContext.SetObjectId(Page::"BTR Resources API");
                Database::"Resource Skill":
                    actionContext.SetObjectId(Page::"BTR Resource Skill API");
                Database::"Skill Code":
                    actionContext.SetObjectId(Page::"BTR Skill Codes API");
                Database::Job:
                    actionContext.SetObjectId(Page::"BTR Projects API");
                Database::"Job Task":
                    actionContext.SetObjectId(Page::"BTR Project Tasks API");
                Database::"Job Planning Line":
                    actionContext.SetObjectId(Page::"BTR Project Planning Lines API");
                else
                    OnAfterCreateRecordFromTemplate(Rec, recRef, actionContext);
            end;

            fldRef := recRef.Field(RecRef.SystemIdNo());
            actionContext.AddEntityKey(recRef.SystemIdNo(), fldRef.Value);
            actionContext.SetResultCode(WebServiceActionResultCode::Created);
        end else
            actionContext.SetResultCode(WebServiceActionResultCode::None);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateRecordFromTemplate(var _ConfigTemplateHeader: Record "Config. Template Header"; var _RecRef: RecordRef; var _ActionContext: WebServiceActionContext)
    begin
    end;
}
