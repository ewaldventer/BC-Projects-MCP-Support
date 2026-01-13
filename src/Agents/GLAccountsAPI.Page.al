namespace Braintree.Projects.Agents;

using Microsoft.Finance.GeneralLedger.Account;

page 50106 "BTR G/L Accounts API"
{
    AboutText = 'Provides read-only access to General Ledger accounts. Enables external systems to retrieve account master data including account type, income/balance classification, and posting status.';
    APIVersion = 'v2.0';
    APIPublisher = 'braintree';
    APIGroup = 'projects';
    EntityCaption = 'G/L Account';
    EntityName = 'glAccount';
    EntitySetName = 'glAccounts';
    PageType = API;
    SourceTable = "G/L Account";
    Editable = false;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(id; Rec.SystemId) { }
                field(number; Rec."No.") { }
                field(name; Rec.Name) { }
                field(accountType; Rec."Account Type") { }
                field(incomeBalance; Rec."Income/Balance") { }
                field(directPosting; Rec."Direct Posting") { }
                field(blocked; Rec.Blocked) { }
            }
        }
    }
}
