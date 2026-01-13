namespace Braintree.Projects.Agents.Documents;

using Braintree.Projects.Project.Documents;

page 50123 "BTR Project Document Line API"
{
    AboutText = 'Provides read-only access to supporting document content lines. Enables retrieval of text data and detailed content associated with project documentation.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    EntityName = 'projectDocumentLine';
    EntitySetName = 'projectDocumentLines';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "BTR Project Document Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { }
                field(lineNo; Rec."Line No.") { }
                field("text"; Rec.Data) { }
            }
        }
    }
}
