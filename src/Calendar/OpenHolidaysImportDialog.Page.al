namespace Braintree.Projects.Calendar;

using Microsoft.Foundation.Calendar;
using Microsoft.Foundation.Company;
using Microsoft.Utilities;

page 50120 "BTR Holidays Import Dialog"
{
    PageType = StandardDialog;
    Caption = 'Import Public Holidays';
    // SourceTable = "Base Calendar";
    SourceTable = "Base Calendar Change";

    layout
    {
        area(Content)
        {
            group(GeneralGroup)
            {
                Caption = 'Import Settings';

                // field(BaseCalendarCode; Rec.Code)
                field(BaseCalendarCode; Rec."Base Calendar Code")
                {
                    ApplicationArea = All;
                    Caption = 'Base Calendar Code';
                    Editable = false;
                    ToolTip = 'Specifies the base calendar code';
                }
                field(LanguageCode; LanguageCode)
                {
                    ApplicationArea = All;
                    Caption = 'Language Code';
                    Lookup = true;
                    ToolTip = 'Specifies the language code to use for holidays';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupLanguages();
                    end;
                }
                field(CountryCode; CountryCode)
                {
                    ApplicationArea = All;
                    Caption = 'Country Code';
                    Lookup = true;
                    ToolTip = 'Specifies the country code for holidays';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        LookupCountries();
                    end;
                }

                field(Year; Year)
                {
                    ApplicationArea = All;
                    Caption = 'Year';
                    ToolTip = 'Specifies the year for the holidays';
                    MinValue = 2000;
                }
                field(ReplaceMode; ReplaceMode)
                {
                    ApplicationArea = All;
                    Caption = 'Replace holidays if they already exist';
                    ToolTip = 'Specifies how to handle duplicate holidays';
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        companyInfo: Record "Company Information";
    begin
        companyInfo.Get();
        CountryCode := companyInfo."Country/Region Code";
        LanguageCode := 'EN';
        Year := Today().Year;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::OK then
            ImportPublicHolidays();
        exit(true);
    end;

    local procedure LookupCountries()
    var
        tempNameValueBuffer: Record "Name/Value Buffer" temporary;
        countries: JsonArray;
        country: JsonToken;
        countryIsoCode: Text[250];
        countryName: Text[250];
    begin
        countries := OpenHolidaysAPIClient.GetCountries(LanguageCode);

        foreach country in countries do begin
            countryIsoCode := CopyStr(country.AsObject().GetText('isoCode', true), 1, 250);
            countryName := CopyStr(country.AsObject().GetArray('name', true).GetObject(0).GetText('text', true), 1, 250);
            tempNameValueBuffer.AddNewEntry(countryName, countryIsoCode);
        end;

        if Page.RunModal(Page::"Name/Value Lookup", tempNameValueBuffer) <> Action::LookupOK then
            exit;

        CountryCode := CopyStr(tempNameValueBuffer.Value, 1, 10);
    end;

    local procedure LookupLanguages()
    var
        tempNameValueBuffer: Record "Name/Value Buffer" temporary;
        languages: JsonArray;
        language: JsonToken;
        languageIsoCode: Text[250];
        languageName: Text[250];
    begin
        languages := OpenHolidaysAPIClient.GetLanguages();

        foreach language in languages do begin
            languageIsoCode := CopyStr(language.AsObject().GetText('isoCode', true), 1, 250);
            languageName := CopyStr(language.AsObject().GetArray('name', true).GetObject(0).GetText('text', true), 1, 250);
            tempNameValueBuffer.AddNewEntry(languageName, languageIsoCode);
        end;

        if Page.RunModal(Page::"Name/Value Lookup", tempNameValueBuffer) <> Action::LookupOK then
            exit;

        LanguageCode := CopyStr(tempNameValueBuffer.Value, 1, 3);
    end;

    /// <summary>
    /// Imports public holidays from OpenHolidays API and loads them into a temporary Base Calendar Change buffer.
    /// </summary>
    procedure ImportPublicHolidays()
    var
        // baseCalendarChange: Record "Base Calendar Change";
        holidays: JsonArray;
        holiday: JsonToken;
    begin
        // Rec.TestField(Code);
        Rec.TestField("Base Calendar Code");

        holidays := OpenHolidaysAPIClient.GetPublicHolidays(LanguageCode, CountryCode, Year);

        foreach holiday in holidays do
            ProcessHolidayObject(holiday.AsObject());

        // baseCalendarChange.SetRange("Base Calendar Code", Rec.Code);
        // Page.Run(Page::"Base Calendar Changes", baseCalendarChange);
    end;

    local procedure ProcessHolidayObject(_Holiday: JsonObject)
    var
        baseCalendarChange: Record "Base Calendar Change";
        holidayStartDate, holidayEndDate, holidayDate : Date;
        holidayName: Text[250];
    begin
        holidayStartDate := _Holiday.GetDate('startDate', true);
        holidayEndDate := _Holiday.GetDate('endDate', true);
        holidayName := CopyStr(_Holiday.GetArray('name', true).GetObject(0).GetText('text', true), 1, 250);

        if holidayName = '' then
            holidayName := 'Unknown Public Holiday';

        for holidayDate := holidayStartDate to holidayEndDate do begin

            baseCalendarChange.Init();
            // baseCalendarChange."Base Calendar Code" := Rec.Code;
            baseCalendarChange."Base Calendar Code" := Rec."Base Calendar Code";
            baseCalendarChange.Validate(Date, holidayDate);
            baseCalendarChange.Description := CopyStr(holidayName, 1, MaxStrLen(baseCalendarChange.Description));
            baseCalendarChange.Nonworking := true;
            if (not baseCalendarChange.Insert()) and ReplaceMode then
                baseCalendarChange.Modify();
        end;

    end;

    var
        OpenHolidaysAPIClient: Codeunit "OpenHolidays API Client BTR";
        ReplaceMode: Boolean;
        CountryCode: Code[10];
        LanguageCode: Code[3];
        Year: Integer;

}
