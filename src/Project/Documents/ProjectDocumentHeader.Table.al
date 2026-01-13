namespace Braintree.Projects.Project.Documents;

using Microsoft.Foundation.Reporting;
using Microsoft.Projects.Project.Job;
using Microsoft.Utilities;
using System.IO;
using System.Utilities;

table 50102 "BTR Project Document Header"
{
    Caption = 'Project Document Header';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Document No.';
            DataClassification = SystemMetadata;
            Editable = false;
            ToolTip = 'The unique document identifier.';
        }
        field(2; "Document Name"; Text[250])
        {
            Caption = 'Document Name';
            DataClassification = CustomerContent;
            ToolTip = 'Name of the document.';
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            ToolTip = 'Description of the document.';
        }
        field(10; "Document Type"; Option)
        {
            Caption = 'Document Type';
            DataClassification = CustomerContent;
            OptionCaption = 'Word,Excel,Text,XML';
            OptionMembers = Word,Excel,Text,XML;
            ToolTip = 'Type of the document.';
        }
        field(50; "Project No."; Code[20])
        {
            Caption = 'Project No.';
            DataClassification = CustomerContent;
            TableRelation = Job;
            ToolTip = 'The project number associated with the document.';
        }
        field(100; "Uploaded TimeStamp"; DateTime)
        {
            Caption = 'Uploaded TimeStamp';
            DataClassification = SystemMetadata;
            ToolTip = 'The date and time when the document was uploaded.';
        }
    }

    keys
    {
        key(Key1; "Document No.")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        documentContentLine: Record "BTR Project Document Line";
        excelSheet: Record "BTR Excel Sheet";
        excelSheetCell: Record "BTR Excel Sheet Cell";
    begin
        documentContentLine.SetRange("Document No.", Rec."Document No.");
        documentContentLine.DeleteAll();

        excelSheet.SetRange("Document No.", Rec."Document No.");
        excelSheet.DeleteAll();

        excelSheetCell.SetRange("Document No.", Rec."Document No.");
        excelSheetCell.DeleteAll();
    end;

    procedure Upload()
    var
        FileManagement: Codeunit "File Management";
        nvInStream: InStream;
        fileExtension, fromFileName : Text;
        fromFilterTxt: Label 'Microsoft Word Files (*.docx)|*.docx|Microsoft Excel Files (*.xlsx)|*.xlsx|Text Files (*.txt, *.csv)|*.txt;*.csv|XML Files (*.xml)|*.xml|All Files (*.*)|*.*', Locked = true;
    begin
        UploadIntoStream('Import File', '', fromFilterTxt, fromFileName, nvInStream);

        Rec.Init();
        Rec."Document No." := 0;
        Rec."Document Name" := CopyStr(FileManagement.GetSafeFileName(fromFileName), 1, MaxStrLen(Rec."Document Name"));
        Rec."Uploaded TimeStamp" := CurrentDateTime();
        Rec.Insert();

        fileExtension := FileManagement.GetExtension(fromFileName).ToLower();
        case fileExtension of
            'docx':
                begin
                    Rec."Document Type" := Rec."Document Type"::Word;
                    ProcessWordDocumentFromStream(nvInStream);
                end;
            'xlsx':
                begin
                    Rec."Document Type" := Rec."Document Type"::Excel;
                    Rec.Modify();
                    ProcessExcelSheetsFromStream(nvInStream);
                end;
            'txt', 'csv', 'xml':
                begin
                    Rec."Document Type" := fileExtension = 'xml' ? Rec."Document Type"::XML : Rec."Document Type"::Text;
                    ProcessTextDocumentFromStream(nvInStream);
                end;
            else
                Error(UnsupportedFileTypeErr);
        end;
    end;

    procedure ProcessWordDocumentFromStream(FileStream: InStream)
    var
        documentReportMgt: Codeunit "Document Report Mgt.";
        tempBlob: Codeunit "Temp Blob";
        nvInStream: InStream;
        nvOutStream: OutStream;
    begin
        tempBlob.CreateOutStream(nvOutStream);
        CopyStream(nvOutStream, FileStream);
        documentReportMgt.ConvertWordToHtml(tempBlob);

        tempBlob.CreateInStream(nvInStream);
        ProcessTextDocumentFromStream(nvInStream);
    end;

    procedure ProcessExcelSheetsFromStream(FileStream: InStream)
    var
        excelSheet: Record "BTR Excel Sheet";
        excelSheetCell: Record "BTR Excel Sheet Cell";
        tempSheetNameBuffer: Record "Name/Value Buffer" temporary;
        nvInStream: InStream;
        nvOutStream: OutStream;
    begin
        if not TempExcelBuffer.GetSheetsNameListFromStream(FileStream, tempSheetNameBuffer) then
            exit;

        if tempSheetNameBuffer.FindSet() then
            repeat
                TempExcelBuffer.OpenBookStream(FileStream, tempSheetNameBuffer.Value);
                TempExcelBuffer.ReadSheet();

                excelSheet.Init();
                excelSheet."Document No." := Rec."Document No.";
                excelSheet."Sheet Name" := CopyStr(tempSheetNameBuffer.Value, 1, MaxStrLen(excelSheet."Sheet Name"));
                excelSheet.Insert();

                if TempExcelBuffer.FindSet() then
                    repeat

                        excelSheetCell.Init();
                        excelSheetCell.TransferFields(TempExcelBuffer);
                        excelSheetCell."Document No." := Rec."Document No.";
                        excelSheetCell."Sheet Name" := CopyStr(tempSheetNameBuffer.Value, 1, MaxStrLen(excelSheetCell."Sheet Name"));
                        excelSheetCell.Insert();

                        TempExcelBuffer.CalcFields("Cell Value as Blob");
                        if TempExcelBuffer."Cell Value as Blob".HasValue() then begin
                            TempExcelBuffer."Cell Value as Blob".CreateInStream(nvInStream);
                            excelSheetCell."Cell Value as Blob".CreateOutStream(nvOutStream);
                            CopyStream(nvOutStream, nvInStream);
                            excelSheetCell.Modify();
                        end;

                    until TempExcelBuffer.Next() = 0;

            until tempSheetNameBuffer.Next() = 0;
    end;

    procedure ProcessTextDocumentFromStream(FileStream: InStream)
    var
        documentContentLine: Record "BTR Project Document Line";
        nvInStream: InStream;
        data: Text;
        lineNo: Integer;
    begin
        documentContentLine.SetRange("Document No.", Rec."Document No.");
        documentContentLine.DeleteAll();

        while not nvInStream.EOS() do begin
            nvInStream.ReadText(data, MaxStrLen(documentContentLine.Data));
            lineNo += 1;

            documentContentLine.Init();
            documentContentLine."Document No." := Rec."Document No.";
            documentContentLine."Line No." := lineNo;
            documentContentLine.Data := CopyStr(data, 1, MaxStrLen(documentContentLine.Data));
            documentContentLine.Insert();
        end;
    end;

    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UnsupportedFileTypeErr: Label 'The selected file type is not supported.';
}