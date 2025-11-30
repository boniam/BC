// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532066 "CRB API V2"
// {
//     // //new now


//     trigger OnRun()
//     begin
//         // MESSAGE('done1');
//         // IdentityVerification('550000055');
//         // MESSAGE('done2');
//         // DelinquencyStatus('5277755',50000);
//         // MESSAGE('done3');
//         // MetroMobileScore('550000055');
//         // MESSAGE('done4');
//         //PDFReport('13772543',4,50000);
//         // MESSAGE('done5');
//         //JSONReport('27842314',5,50000);
//         // MESSAGE('done6');
//         // IdentityScrub('550000055');
//         // MESSAGE('done7');
//         // CreditInfo('550000055',1,50000);
//         // MESSAGE('done8');
//         // EnhancedCreditInfo('550000055',1,50000,'');
//         // MESSAGE('done9');
//         // EnhancedCredInfoMobile('550000055',1,50000);
//         // MESSAGE('done10');
//         // FullEnhancedCreditInfo('550000055',1,50000);
//         // MESSAGE('done11');
//         // MinifiedCreditInfo('550000055',1,50000);
//         // MESSAGE('done12');
//         // FullJsonReport('550000055',1,50000);
//         // MESSAGE('done13');
//         // CreditAccountsSummaryReport('550000055',1,50000);
//         // MESSAGE('done14');
//         // AccountsInfo('550000055',1,50000);
//     end;

//     var
//         [RunOnClient]
//         MetropolAPIHelper: dotnet ApiHelper;
//         [RunOnClient]
//         MetropolAPIResponse: dotnet ApiResponse;
//         privKey: label 'xaAhDMerKyvLTqSsVBtorieYZwnKAxbajMY';
//         pubKey: label 'qKcUXuGhXUNiQghJEjxFgKVueYFCbEBprJNTnkXMSqgdTRtBTqcQLXZtJQmwWnXxX';
//         [RunOnClient]
//         StringBuilder: dotnet StringBuilder;
//         [RunOnClient]
//         StringWriter: dotnet StringWriter;
//         [RunOnClient]
//         JsonTextWriter: dotnet JsonTextWriter;
//         [RunOnClient]
//         CustomJson: dotnet JsonTextWriterWrapper;
//         CRBData: Record "CRB Data";
//         FilePath: Text;
//         FileManagement: Codeunit "File Management";
//         TempBlob: Record TempBlob;
//         FileVar: File;


//     procedure IdentityVerification(ID_String: Code[30])
//     var
//         Url: Text;
//     begin
//         //parameters
//         //report type=> integer
//         //identity number => string
//         //identity type 001=> nationa ID, 002=> Passport, 003=> Service ID, 004 => Alien Registration, 005=> company/bizna reg no

//         // function parameters
//         //id_string,//identity type
//         //streamline identity type to be registered on member card
//         Url := 'https://api.metropol.co.ke:5555/v2_1/identity/verify';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 1);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CustomJson.WriteEndObject();
//         //MESSAGE(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         //MESSAGE(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         //MESSAGE(FORMAT(MetropolAPIResponse.Data));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         if not CRBData.Get(ID_String) then begin
//             CRBData.Init;
//             CRBData.Branch := ID_String;
//             //CRBData."Share Capital":='1';
//             CRBData.Insert;
//         end;
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure DelinquencyStatus(ID_String: Code[20]; LoanAmount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:22225/v2_1/delinguency/status';
//         ;
//         InitConnection;
//         delinquency / status
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 2);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', LoanAmount);
//         CustomJson.WriteEndObject();
//         //MESSAGE(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         //MESSAGE(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         //MESSAGE(FORMAT(MetropolAPIResponse.Data));
//         //MESSAGE(FORMAT(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         if CRBData.Get(ID_String) then begin
//             CRBData.Init;
//             CRBData.Branch := ID_String;
//             //CRBData."Share Capital":='1';
//             CRBData.Modify;
//         end else begin
//             CRBData.Init;
//             CRBData.Branch := ID_String;
//             //CRBData."Share Capital":='1';
//             CRBData.Insert;
//         end;
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure MetroMobileScore(ID_String: Code[20])
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:22225/v2_1/score/consumer';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 3);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('mobile_score', false);
//         CustomJson.WriteEndObject();
//         //MESSAGE(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         //MESSAGE(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         //MESSAGE(FORMAT(MetropolAPIResponse.Data));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure PDFReport(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer) ResponseMsg: Text
//     var
//         Url: Text;
//         FileOStream: OutStream;
//         MobileBanking: Codeunit MobileBanking;
//         pfdinstream: dotnet Byte;
//         Convert: dotnet Convert;
//         FileStream: dotnet FileStream;
//         arrey: Array[3] of Byte;;
//         rport: Text;
//         startp: Integer;
//         endp: Integer;
//         MemoryStream1: Integer;
//         MemoryStream122: JsonArray;
//     begin
//         Url := 'https://api.metropol.co.ke:22225/v2_1/report/pdf';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 4);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         //CreateJsonAttribute('timestamp', FORMAT(TODAY, 0, 9) + 'T' + FORMAT(TIME, 0, 9) + 'Z');

//         CustomJson.WriteEndObject();
//         //MESSAGE(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         //MESSAGE(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         //MetropolAPIHelper.
//         //MESSAGE(FORMAT(MetropolAPIResponse.Data));
//         ResponseMsg := MetropolAPIResponse.Data;
//         //now
//         //MESSAGE('len %1',STRLEN(ResponseMsg));


//         //instream:=MetropolAPIResponse.Data;
//         //arrey:=Convert.FromBase64String(ResponseMsg);
//         //pfdinstream:=MobileBanking.ConvertThisInstreamToBase64String(ResponseMsg);
//         //MESSAGE('ressponse11 %1',MetropolAPIResponse.Data);
//         //MESSAGE('er %1',(MetropolAPIResponse));
//         startp := StrPos(ResponseMsg, '"report": "') + 11;
//         endp := StrPos(ResponseMsg, 'report_reason') - 8;
//         ResponseMsg := CopyStr(ResponseMsg, startp, endp - startp);
//         //MESSAGE('len %1',ResponseMsg);
//         arrey := Convert.FromBase64String(ResponseMsg);
//         MemoryStream122 := MemoryStream122.MemoryStream(arrey);
//         /*OtherName:='';
//           StartPos := STRPOS(JSONString, 'other_Name') + 14;
//           endpos := STRPOS(JSONString, 'other_Name')+StartPos+1;
//           IF StartPos>0 THEN BEGIN
//           OtherName := COPYSTR(JSONString, StartPos, endpos - StartPos);
//           END;*/
//         // Check for errors
//         //    IF MetropolAPIResponse.ErrorMessage <> '' THEN
//         //        ERROR('API Error: ' + MetropolAPIResponse.ErrorMessage);
//         //FileManagement.
//         //FileStream.fi
//         //    // Save PDF Response to File
//         //    FilePath := 'C:\Temp\Report.pdf'; // Ensure this directory exists or use TEMPORARYPATH
//         //    FileManagement.CreateClientFile(FilePath);
//         //    FileManagement.(FilePath, OutStream);
//         // Define file path to save PDF
//         FilePath := 'C:\Temp\Metropol_Report' + Format(ID_String) + '.pdf'; // Ensure this folder exists
//                                                                             // Bytes := Convert.FromBase64String(ResponseBase64);


//         // Create and Write to File
//         // FileStream := FileVar.CREATE(FilePath); // Creates the file
//         //FileStream.Write(pfdinstream, 0, STRLEN(pfdinstream.d);
//         //FileStream.Close;

//         // FileVar.CREATE(FilePath);
//         // FileStream.Write(arrey,0,arrey.Length());
//         // FileVar.CREATEOUTSTREAM(FileOStream);
//         // COPYSTREAM(FileOStream,pfdinstream);
//         if Format(MetropolAPIResponse.Data) <> '' then
//             TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(FileOStream);
//         MemoryStream122.WriteTo(FileOStream);
//         MemoryStream122.Close;
//         // FileStream.Close;
//         //
//         // TempBlob.Blob.CREATEOUTSTREAM(FileOStream);
//         //  FileStream.Write(arrey, 0, arrey.Length);
//         // FileStream.Close;
//         FileManagement.BLOBExport(TempBlob, FilePath, true);
//         //  FileOStream.WRITE(pfdinstream);
//         // FileOStream.WRITETEXT(ResponseMsg);
//         // FileVar.WRITE(pdf
//         // FileStream.Close;
//         // FileVar.CLOSE;

//         // Open the PDF File
//         Hyperlink(FilePath);
//         // OutStream.WRITE(MetropolAPIResponse.Data);
//         //    TempBlob.DELETEALL;
//         // TempBlob.INIT;
//         // TempBlob.Blob.CREATEOUTSTREAM(FileOStream);
//         // FileOStream.WRITE(MetropolAPIResponse);
//         // FileManagement.BLOBExport(TempBlob, 'Crb Report' + ID_String + 'CRB Report .pdf', FALSE);


//         // Open the PDF File
//         // HYPERLINK(FilePath);

//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;

//     end;


//     procedure JSONReport(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:22225/v2_1/report/json';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 5);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure IdentityScrub(ID_String: Code[30])
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/identity/scrub';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 6);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure CreditInfo(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 8);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure EnhancedCreditInfo(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer; Application_ref_no: Code[10])
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info_enhanced';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 10);
//         CreateJsonAttribute('application_ref_no', Application_ref_no);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure EnhancedCredInfoMobile(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/creditinfo/mobile';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 11);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         CRBData.Init;
//         //CRBData.
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure FullEnhancedCreditInfo(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 12);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure MinifiedCreditInfo(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 13);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure FullJsonReport(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/json';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 14);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure CreditAccountsSummaryReport(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 16);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure AccountsInfo(ID_String: Code[20]; report_reason: Integer; Loan_Amount: Integer)
//     var
//         Url: Text;
//     begin
//         Url := 'https://api.metropol.co.ke:5555/v2_1/report/credit_info';
//         ;
//         InitConnection;
//         StringBuilder := StringBuilder.StringBuilder();
//         StringWriter := StringWriter.StringWriter(StringBuilder);

//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);

//         //JSON SERIALIZATION BEGINS



//         CustomJson := CustomJson.JsonTextWriterWrapper();
//         CustomJson.WriteStartObject();
//         CreateJsonAttribute('report_type', 22);
//         CreateJsonAttribute('identity_number', ID_String);
//         CreateJsonAttribute('identity_type', '001');
//         CreateJsonAttribute('loan_amount', Loan_Amount);
//         CreateJsonAttribute('report_reason', report_reason);
//         CustomJson.WriteEndObject();
//         Message(CustomJson.GetJsonString);
//         JsonTextWriter.WriteRawValue(CustomJson.GetJsonString);
//         Message(StringBuilder.ToString);
//         //MESSAGE(StringBuilder.ToString);
//         MetropolAPIResponse := MetropolAPIHelper.MakeApiRequest(Url, StringBuilder);
//         Message(Format(MetropolAPIResponse.Data));
//         Message(Format(MetropolAPIResponse.ErrorMessage));
//         //JSON CLOSE STREAM WRITER AND STRING WRITER
//         JsonTextWriter.Close;
//         StringWriter.Close;
//     end;


//     procedure InitConnection()
//     begin
//         MetropolAPIHelper := MetropolAPIHelper.ApiHelper(privKey, pubKey, pubKey);
//         MetropolAPIResponse := MetropolAPIResponse.ApiResponse();
//     end;


//     procedure CreateJsonAttribute(AttributeName: Text; Value: Variant)
//     begin

//         CustomJson.WritePropertyName(AttributeName);
//         CustomJson.WriteValueWithTypeHandling(Value);

//         //CustomJsonTextWriter.WritePropertyName(AttributeName);
//         //CustomJsonTextWriter.WriteValueWithTypeHandling(Value);
//     end;
// }

