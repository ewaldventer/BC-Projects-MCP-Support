// ------------------------------------------------------------------------------------------------
// Copyright (c) Microsoft Corporation. All rights reserved.
// Licensed under the MIT License. See License.txt in the project root for license information.
// ------------------------------------------------------------------------------------------------

namespace Braintree.Projects.RestClient;

using System.RestClient;

codeunit 50101 "BTR Http Client Handler" implements "Http Client Handler"
{
    Access = Internal;
    InherentEntitlements = X;
    InherentPermissions = X;

    procedure Send(CurrHttpClientInstance: HttpClient; HttpRequestMessage: Codeunit "Http Request Message"; var HttpResponseMessage: Codeunit "Http Response Message") Success: Boolean;
    var
        responseMessage: HttpResponseMessage;
    begin
        Success := CurrHttpClientInstance.Send(HttpRequestMessage.GetHttpRequestMessage(), responseMessage);
        HttpResponseMessage := HttpResponseMessage.Create(responseMessage);
    end;
}