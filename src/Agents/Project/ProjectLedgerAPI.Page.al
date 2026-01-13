namespace Braintree.Projects.Agents.Project;

using Microsoft.Projects.Project.Ledger;

page 50109 "BTR Project Ledger API"
{
    AboutText = 'Provides read-only access to project ledger entries capturing resource usage, item consumption, and G/L account postings. Enables analysis of project costs, revenues, and budget tracking with comprehensive financial data.';
    APIGroup = 'projects';
    APIPublisher = 'braintree';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Editable = false;
    EntityName = 'projectLedgerEntry';
    EntitySetName = 'projectLedgerEntries';
    ODataKeyFields = SystemId;
    PageType = API;
    SourceTable = "Job Ledger Entry";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId) { }
                field(projectNo; Rec."Job No.") { }
                field(postingDate; Rec."Posting Date") { }
                field(documentNo; Rec."Document No.") { }
                field(type; Rec."Type") { }
                field(no; Rec."No.") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
                field(directUnitCostLCY; Rec."Direct Unit Cost (LCY)") { }
                field(unitCostLCY; Rec."Unit Cost (LCY)") { }
                field(totalCostLCY; Rec."Total Cost (LCY)") { }
                field(unitPriceLCY; Rec."Unit Price (LCY)") { }
                field(totalPriceLCY; Rec."Total Price (LCY)") { }
                field(resourceGroupNo; Rec."Resource Group No.") { }
                field(unitOfMeasureCode; Rec."Unit of Measure Code") { }
                field(locationCode; Rec."Location Code") { }
                field(globalDimension1Code; Rec."Global Dimension 1 Code") { }
                field(globalDimension2Code; Rec."Global Dimension 2 Code") { }
                field(workTypeCode; Rec."Work Type Code") { }
                field(sourceCode; Rec."Source Code") { }
                field(amtToPostToGL; Rec."Amt. to Post to G/L") { }
                field(amtPostedToGL; Rec."Amt. Posted to G/L") { }
                field(entryType; Rec."Entry Type") { }
                field(reasonCode; Rec."Reason Code") { }
                field(documentDate; Rec."Document Date") { }
                field(externalDocumentNo; Rec."External Document No.") { }
                field(projectTaskNo; Rec."Job Task No.") { }
                field(lineAmountLCY; Rec."Line Amount (LCY)") { }
                field(unitCost; Rec."Unit Cost") { }
                field(totalCost; Rec."Total Cost") { }
                field(unitPrice; Rec."Unit Price") { }
                field(totalPrice; Rec."Total Price") { }
                field(lineAmount; Rec."Line Amount") { }
                field(lineDiscountAmount; Rec."Line Discount Amount") { }
                field(lineDiscountAmountLCY; Rec."Line Discount Amount (LCY)") { }
                field(currencyCode; Rec."Currency Code") { }
                field(currencyFactor; Rec."Currency Factor") { }
                field(description2; Rec."Description 2") { }
                field(serialNo; Rec."Serial No.") { }
                field(lotNo; Rec."Lot No.") { }
                field(lineDiscount; Rec."Line Discount %") { }
                field(lineType; Rec."Line Type") { }
                field(originalUnitCostLCY; Rec."Original Unit Cost (LCY)") { }
                field(originalTotalCostLCY; Rec."Original Total Cost (LCY)") { }
                field(originalUnitCost; Rec."Original Unit Cost") { }
                field(originalTotalCost; Rec."Original Total Cost") { }
                field(originalTotalCostACY; Rec."Original Total Cost (ACY)") { }
                field(adjusted; Rec.Adjusted) { }
                field(dateTimeAdjusted; Rec."DateTime Adjusted") { }
                field(variantCode; Rec."Variant Code") { }
                field(binCode; Rec."Bin Code") { }
                field(packageNo; Rec."Package No.") { }
            }
        }
    }
}
