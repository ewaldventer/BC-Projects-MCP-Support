namespace Braintree.Projects.Calendar;

using Braintree.Projects.RestClient;
using System.RestClient;

codeunit 50120 "OpenHolidays API Client BTR"
{
    /// <summary>
    /// Gets a list of public holidays for a specified country and year.
    /// </summary>
    procedure GetPublicHolidays(_LanguageCode: Code[3]; CountryCode: Code[20]; Year: Integer) Holidays: JsonArray
    begin
        Holidays := GetPublicHolidays(_LanguageCode, CountryCode, Year, '');
    end;

    /// <summary>
    /// Gets a list of public holidays for a specified country, year, and optional subdivision.
    /// </summary>
    procedure GetPublicHolidays(_LanguageCode: Code[3]; _CountryCode: Code[20]; _Year: Integer; _SubdivisionCode: Code[20]) _Holidays: JsonArray
    var
        ApiResource: Text;
    begin
        Initialize();

        ApiResource := BuildApiResource(_LanguageCode, _CountryCode, _Year, _SubdivisionCode);
        _Holidays := GetHolidays(ApiResource).AsArray();
    end;

    /// <summary>
    /// Gets a list of all supported countries.
    /// </summary>
    procedure GetCountries(_LanguageCode: Code[3]) _Countries: JsonArray
    var
        countriesUriTxt: Label 'Countries?languageIsoCode=%1', Locked = true;
    begin
        Initialize();
        if _LanguageCode = '' then
            _LanguageCode := 'EN';
        _Countries := RestClient.GetAsJson(StrSubstNo(countriesUriTxt, _LanguageCode)).AsArray()
    end;

    /// <summary>
    /// Gets a list of all supported countries.
    /// </summary>
    procedure GetLanguages() _Languages: JsonArray
    begin
        Initialize();
        _Languages := RestClient.GetAsJson('Languages?languageIsoCode=EN').AsArray()
    end;

    local procedure GetHolidays(ApiResource: Text) _Result: JsonToken
    begin
        _Result := RestClient.GetAsJson(ApiResource);
    end;

    local procedure BuildApiResource(_LanguageCode: Code[3]; _CountryCode: Code[20]; _Year: Integer; _SubdivisionCode: Code[20]): Text
    var
        publicHolidaysUriTxt: Label 'PublicHolidays?languageIsoCode=%1&countryIsoCode=%2', Locked = true;
        validFromTxt: Label '&validFrom=%1-01-01', Locked = true;
        validToTxt: Label '&validTo=%1-12-31', Locked = true;
        Resource: Text;
    begin
        Resource := StrSubstNo(publicHolidaysUriTxt, _LanguageCode, _CountryCode);
        Resource += StrSubstNo(validFromTxt, _Year);
        Resource += StrSubstNo(validToTxt, _Year);

        if _SubdivisionCode <> '' then
            Resource += '&subdivisionIsoCode=' + _SubdivisionCode;

        exit(Resource);
    end;

    local procedure Initialize()
    begin
        if Initialized then
            exit;

        RestClient.Initialize(HttpClientHandler);
        RestClient.SetBaseAddress(BaseUrlTok);

        Initialized := true;
    end;

    var
        RestClient: Codeunit "Rest Client";
        HttpClientHandler: Codeunit "BTR Http Client Handler";
        BaseUrlTok: Label 'https://openholidaysapi.org', Locked = true;
        Initialized: Boolean;

}
