#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532093 "ReportDistribution Management"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Report Distribution Management"(Codeunit 452)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=10052016D;
        //      Time=111107T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Report Distribution Management"(Codeunit 452);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF TempDocumentSendingProfile."Electronic Document" <> TempDocumentSendingProfile."Electronic Document"::No THEN
        //                                            VANDocumentReport(PostedDocumentVariant,TempDocumentSendingProfile);
        //  
        //                                          IF TempDocumentSendingProfile.Printer <> TempDocumentSendingProfile.Printer::No THEN BEGIN
        //                                            HideDialog := TempDocumentSendingProfile.Printer = TempDocumentSendingProfile.Printer::"Yes (Use Default Settings)";
        //                                            PrintDocumentReport(PostedDocumentVariant);
        //                                          END;
        //  
        //                                          IF TempDocumentSendingProfile."E-Mail" <> TempDocumentSendingProfile."E-Mail"::No THEN BEGIN
        //                                            HideDialog := TempDocumentSendingProfile."E-Mail" = TempDocumentSendingProfile."E-Mail"::"Yes (Use Default Settings)";
        //                                            EmailDocumentReportWithElectronicOption(PostedDocumentVariant,TempDocumentSendingProfile);
        //                                          END;
        //  
        //                                          IF TempDocumentSendingProfile.Disk <> TempDocumentSendingProfile.Disk::No THEN
        //                                            SaveDocumentReport(PostedDocumentVariant,TempDocumentSendingProfile);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                          IF TempDocumentSendingProfile."E-Mail" <> TempDocumentSendingProfile."E-Mail"::No THEN BEGIN
        //                                            HideDialog := TempDocumentSendingProfile."E-Mail" = TempDocumentSendingProfile."E-Mail"::"Yes (Use Default Settings)";
        //                                            EmailDocumentReportWithElectronicOption(PostedDocumentVariant,TempDocumentSendingProfile); //
        //                                          END;
        //  
        //  
        //                                          #4..8
        //                                          IF TempDocumentSendingProfile.Disk <> TempDocumentSendingProfile.Disk::No THEN
        //                                            SaveDocumentReport(PostedDocumentVariant,TempDocumentSendingProfile);
        //                                        END;
        //  
        //                           Target=SendDocumentReport(PROCEDURE 2) }
        //      { Deletion          ;Target=VANDocumentReport(PROCEDURE 5).RecordRef(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             RecordRef@1006 : RecordRef;
        //                           }
        //                            }
        //      { Deletion          ;Target=VANDocumentReport(PROCEDURE 5).SpecificRecordRef(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             SpecificRecordRef@1007 : RecordRef;
        //                           }
        //                            }
        //      { Deletion          ;Target=VANDocumentReport(PROCEDURE 5).ClientFileName(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ClientFileName@1001 : Text[250];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecordRef.GETTABLE(HeaderDoc);
        //                                          IF RecordRef.FINDSET THEN
        //                                            REPEAT
        //                                              SpecificRecordRef.GET(RecordRef.RECORDID);
        //                                              SpecificRecordRef.SETRECFILTER;
        //                                              ElectronicDocumentFormat.SendElectronically(
        //                                                XMLPath,ClientFileName,SpecificRecordRef,TempDocumentSendingProfile."Electronic Format");
        //                                              DocExchServiceMgt.SendDocument(SpecificRecordRef,XMLPath);
        //                                            UNTIL RecordRef.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          XMLPath := ElectronicDocumentFormat.SendElectronically(HeaderDoc,TempDocumentSendingProfile."Electronic Format");
        //                                          DocExchServiceMgt.SendDocument(HeaderDoc,XMLPath);
        //                                        END;
        //  
        //                           Target=VANDocumentReport(PROCEDURE 5) }
        //      { Deletion          ;Target=SaveDocumentReport(PROCEDURE 11).ClientFileName(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ClientFileName@1006 : Text[250];
        //                           }
        //                            }
        //      { Insertion         ;Target=SaveDocumentReport(PROCEDURE 11);
        //                           InsertAfter=XMLPath(Variable 1004);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FileName@1005 : Text;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF TempDocumentSendingProfile.Disk = TempDocumentSendingProfile.Disk::PDF THEN
        //                                            HandleDocumentReport(HeaderDoc,DocumentSendingProfile."Send To"::Disk);
        //  
        //                                          IF TempDocumentSendingProfile.Disk = TempDocumentSendingProfile.Disk::"Electronic Document" THEN BEGIN
        //                                            ElectronicDocumentFormat.SendElectronically(XMLPath,ClientFileName,HeaderDoc,TempDocumentSendingProfile."Disk Format");
        //                                            SaveFileOnClient(XMLPath,ClientFileName);
        //                                          END;
        //  
        //                                          IF TempDocumentSendingProfile.Disk = TempDocumentSendingProfile.Disk::"PDF & Electronic Document" THEN
        //                                            SendZipFile(HeaderDoc,TempDocumentSendingProfile."Disk Format",TempDocumentSendingProfile."Send To"::Disk);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                            XMLPath := ElectronicDocumentFormat.SendElectronically(HeaderDoc,TempDocumentSendingProfile."Disk Format");
        //                                            FileName := GetAttachmentFileName(ElectronicDocumentFormat.GetDocumentNo(HeaderDoc),GetDocumentType(HeaderDoc),'xml');
        //                                            SaveAsXmlOnClient(XMLPath,FileName);
        //                                          #7..10
        //                                        END;
        //  
        //                           Target=SaveDocumentReport(PROCEDURE 11) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          DocumentRecordRef.GETTABLE(HeaderDoc);
        //                                          CASE DocumentRecordRef.NUMBER OF
        //                                            DATABASE::"Sales Invoice Header":
        //                                          #4..9
        //                                              ERROR(STRSUBSTNO(UnSupportedTableTypeErr,FORMAT(DocumentRecordRef.NAME)));
        //                                          END;
        //  
        //                                          IF ReportSelections.FINDLAST THEN ;
        //                                          ServerAttachmentFilePath := COPYSTR(FileManagement.ServerTempFileName('pdf'),1,250);
        //  
        //                                          IF NOT REPORT.SAVEASPDF(ReportSelections."Report ID",ServerAttachmentFilePath,HeaderDoc) THEN
        //                                            ERROR(ServerSaveAsPdfFailedErr);
        //  
        //                                          IF NOT EXISTS(ServerAttachmentFilePath) THEN
        //                                            ERROR(ServerSaveAsPdfAbortedErr);
        //  
        //                                          FileManagement.BLOBImportFromServerFile(TempBlob,ServerAttachmentFilePath);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..12
        //                                          IF ReportSelections.FINDSET THEN
        //                                            REPEAT
        //                                              ServerAttachmentFilePath := COPYSTR(FileManagement.ServerTempFileName('pdf'),1,250);
        //                                            UNTIL ReportSelections.NEXT = 0;
        //                                          #15..22
        //                                        END;
        //  
        //                           Target=GetReportPDFAsBlob(PROCEDURE 20) }
        //      { PropertyModification;
        //                           Target=GenerateReport(PROCEDURE 19).FileManagement(Variable 1008);
        //                           Property=Id;
        //                           OriginalValue=1008;
        //                           ModifiedValue=1010 }
        //      { Deletion          ;Target=SendReport(PROCEDURE 3).RecRef(Variable 1013);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             RecRef@1013 : RecordRef;
        //                           }
        //                            }
        //      { Insertion         ;Target=SendReport(PROCEDURE 3);
        //                           InsertAfter=DocumentSendingProfile(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ElectronicDocumentFormat@1006 : Record "Electronic Document Format";
        //                             Customer@1008 : Record Customer;
        //                           }
        //                            }
        //      { Insertion         ;Target=SendReport(PROCEDURE 3);
        //                           InsertAfter=CustomReportLayout(Variable 1011);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ServerAttachmentFilePath@1007 : Text[250];
        //                             DocumentType@1003 : Text[50];
        //                             SalesDocumentNo@1002 : Code[20];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SendTo = DocumentSendingProfile."Send To"::Print THEN BEGIN
        //                                            IF CustomReportLayout.GET(CustomReportSelection."Custom Report Layout ID") THEN BEGIN
        //                                              ReportLayoutSelection.SetTempLayoutSelected(CustomReportLayout.ID);
        //                                              REPORT.RUNMODAL(CustomReportSelection."Report ID",NOT HideDialog,FALSE,HeaderDoc);
        //                                              ReportLayoutSelection.SetTempLayoutSelected(0);
        //                                            END ELSE
        //                                              REPORT.RUNMODAL(ReportID,NOT HideDialog,FALSE,HeaderDoc)
        //                                          END ELSE BEGIN
        //                                            RecRef.GETTABLE(HeaderDoc);
        //                                            IF RecRef.FINDSET THEN BEGIN
        //                                              IF (NOT HideDialog) AND (RecRef.COUNT > 1) THEN
        //                                                IF CONFIRM(SuppresSendDialogQst) THEN
        //                                                  HideDialog := TRUE;
        //                                              REPEAT
        //                                                EmailDocument(HeaderDoc,RecRef.RECORDID,ReportID,SendTo,CustomReportSelection);
        //                                              UNTIL RecRef.NEXT = 0;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                            DocumentType := GetDocumentType(HeaderDoc);
        //                                            SalesDocumentNo := ElectronicDocumentFormat.GetDocumentNo(HeaderDoc);
        //                                            GetBillToCustomer(Customer,HeaderDoc);
        //                                            ServerAttachmentFilePath := GenerateReport(HeaderDoc,ReportID,CustomReportSelection);
        //                                            SendAttachment(SalesDocumentNo,Customer."No.",ServerAttachmentFilePath,DocumentType,SendTo,CustomReportSelection);
        //                                          END;
        //                                        END;
        //  
        //                           Target=SendReport(PROCEDURE 3) }
        //      { Deletion          ;Target=EmailDocument(PROCEDURE 27);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE EmailDocument@27(SourceRec@1012 : Variant;RecID@1000 : RecordID;ReportID@1009 : Integer;SendTo@1011 : Option;VAR CustomReportSelection@1010 : Record "Custom Report Selection");
        //                             VAR
        //                               Customer@1007 : Record Customer;
        //                               ElectronicDocumentFormat@1006 : Record "Electronic Document Format";
        //                               RecRef@1001 : RecordRef;
        //                               HeaderDoc@1002 : Variant;
        //                               ServerAttachmentFilePath@1008 : Text[250];
        //                               DocumentType@1005 : Text[50];
        //                               AttachmentFileName@1004 : Text[250];
        //                               SalesDocumentNo@1003 : Code[20];
        //                             BEGIN
        //                               HeaderDoc := SourceRec; // to initialize Variant
        //                               RecRef.GET(RecID);
        //                               RecRef.SETRECFILTER;
        //                               RecRef.SETTABLE(HeaderDoc);
        //                               DocumentType := GetDocumentType(HeaderDoc);
        //                               SalesDocumentNo := ElectronicDocumentFormat.GetDocumentNo(HeaderDoc);
        //                               GetBillToCustomer(Customer,HeaderDoc);
        //                               ServerAttachmentFilePath := GenerateReport(HeaderDoc,ReportID,CustomReportSelection);
        //                               AttachmentFileName := ElectronicDocumentFormat.GetAttachmentFileName(SalesDocumentNo,DocumentType,'pdf');
        //                               SendAttachment(
        //                                 SalesDocumentNo,Customer."No.",ServerAttachmentFilePath,AttachmentFileName,DocumentType,SendTo,CustomReportSelection);
        //                             END;
        //  
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          HeaderRecRef.GETTABLE(HeaderDoc);
        //  
        //                                          CASE HeaderRecRef.NUMBER OF
        //                                          #4..6
        //                                              ReportSelections.SETRANGE(Usage,ReportSelections.Usage::"SM.Invoice");
        //                                            DATABASE::"Sales Cr.Memo Header":
        //                                              ReportSelections.SETRANGE(Usage,ReportSelections.Usage::"S.Cr.Memo");
        //                                            DATABASE::"Service Cr.Memo Header":
        //                                              ReportSelections.SETRANGE(Usage,ReportSelections.Usage::"SM.Credit Memo");
        //                                            DATABASE::"Sales Header":
        //                                          #13..27
        //                                            ELSE
        //                                              ERROR(STRSUBSTNO(UnSupportedTableTypeErr,''));
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..9
        //                                            //
        //                                            DATABASE::Members:
        //                                              ReportSelections.SETRANGE(Usage,ReportSelections.Usage::Member);
        //                                          #10..30
        //                                        END;
        //  
        //                           Target=CreateDocumentReport(PROCEDURE 23) }
        //      { PropertyModification;
        //                           Target=SaveFileOnClient(PROCEDURE 14).ClientFileName(Parameter 1005);
        //                           Property=Name;
        //                           OriginalValue=ClientFileName;
        //                           ModifiedValue=AttachmentFilename }
        //      { PropertyModification;
        //                           Target=SaveFileOnClient(PROCEDURE 14);
        //                           Property=Name;
        //                           OriginalValue=SaveFileOnClient;
        //                           ModifiedValue=SaveAsZipOnClient }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          FileManagement.DownloadHandler(
        //                                            ServerFilePath,
        //                                            '',
        //                                            '',
        //                                            FileManagement.GetToFilterText('',ClientFileName),
        //                                            ClientFileName);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          FileManagement.DownloadHandler(
        //                                            ServerFilePath,
        //                                            STRSUBSTNO(SaveFileDialogTitleMsg,'ZIP'),
        //                                            '',
        //                                            STRSUBSTNO(SaveFileDialogFilterMsg,'ZIP','zip'),
        //                                            AttachmentFilename);
        //                                        END;
        //  
        //                           Target=SaveFileOnClient(PROCEDURE 14) }
        //      { Deletion          ;Target=SendAttachment(PROCEDURE 6).AttachmentFileName(Parameter 1004);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1004;AttachmentFileName       ;Text         ;Length=250 }
        //                           }
        //                            }
        //      { Insertion         ;Target=SendAttachment(PROCEDURE 6);
        //                           InsertAfter=DocumentMailing(Variable 1008);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AttachmentFileName@1006 : Text[250];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SendTo = DocumentSendingProfile."Send To"::Disk THEN BEGIN
        //                                            SaveFileOnClient(AttachmentFilePath,AttachmentFileName);
        //                                            EXIT;
        //                                          END;
        //  
        //                                          DocumentMailing.EmailFile(
        //                                            AttachmentFilePath,AttachmentFileName,PostedDocumentNo,SendEmaillToCustNo,DocumentType,HideDialog,CustomReportSelection);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF SendTo = DocumentSendingProfile."Send To"::"Electronic Document" THEN
        //                                            AttachmentFileName := COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'xml'),1,250)
        //                                          ELSE
        //                                            AttachmentFileName := COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'pdf'),1,250);
        //  
        //                                          IF SendTo = DocumentSendingProfile."Send To"::Disk THEN BEGIN
        //                                            SaveAsPdfOnClient(AttachmentFilePath,AttachmentFileName);
        //                                          #3..7
        //                                        END;
        //  
        //                           Target=SendAttachment(PROCEDURE 6) }
        //      { Deletion          ;Target=SendXmlEmailAttachment(PROCEDURE 4).ClientFileName(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ClientFileName@1003 : Text[250];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GetBillToCustomer(Customer,DocumentVariant);
        //  
        //                                          CustomReportSelection.INIT;
        //  
        //                                          ElectronicDocumentFormat.SendElectronically(XMLPath,ClientFileName,DocumentVariant,DocumentFormat);
        //                                          SendAttachment(
        //                                            ElectronicDocumentFormat.GetDocumentNo(DocumentVariant),
        //                                            Customer."No.",
        //                                            XMLPath,
        //                                            ClientFileName,
        //                                            GetDocumentType(DocumentVariant),
        //                                            DocumentSendingProfile."Send To"::"Electronic Document",CustomReportSelection);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                          XMLPath := ElectronicDocumentFormat.SendElectronically(DocumentVariant,DocumentFormat);
        //                                          #6..9
        //                                            GetDocumentType(DocumentVariant),
        //                                            DocumentSendingProfile."Send To"::"Electronic Document",CustomReportSelection);
        //                                        END;
        //  
        //                           Target=SendXmlEmailAttachment(PROCEDURE 4) }
        //      { Deletion          ;Target=CreateZipFile(PROCEDURE 8).ZipPath(Parameter 1004);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1004;ZipPath                  ;Text         ;AsVar=Yes;
        //                                                                            Length=250 }
        //                           }
        //                            }
        //      { Deletion          ;Target=CreateZipFile(PROCEDURE 8).ClientZipFileName(Parameter 1015);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1015;ClientZipFileName        ;Text         ;AsVar=Yes;
        //                                                                            Length=250 }
        //                           }
        //                            }
        //      { Insertion         ;Target=CreateZipFile(PROCEDURE 8);
        //                           ChangedElements=ReturnValueCollection
        //                           {
        //                              : Text[250];
        //                           }
        //                            }
        //      { Deletion          ;Target=CreateZipFile(PROCEDURE 8).ServerFilePath(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ServerFilePath@1006 : Text[250];
        //                           }
        //                            }
        //      { Deletion          ;Target=CreateZipFile(PROCEDURE 8).ClientFileName(Variable 1012);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ClientFileName@1012 : Text[250];
        //                           }
        //                            }
        //      { Insertion         ;Target=CreateZipFile(PROCEDURE 8);
        //                           InsertAfter=FileManagement(Variable 1009);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             XmlPath@1006 : Text[250];
        //                           }
        //                            }
        //      { Insertion         ;Target=CreateZipFile(PROCEDURE 8);
        //                           InsertAfter=PdfPath(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ZipPath@1004 : Text[250];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GetBillToCustomer(Customer,DocumentVariant);
        //  
        //                                          PostedDocumentNo := ElectronicDocumentFormat.GetDocumentNo(DocumentVariant);
        //                                          DocumentType := GetDocumentType(DocumentVariant);
        //  
        //                                          // Generate XML
        //                                          ElectronicDocumentFormat.SendElectronically(ServerFilePath,ClientFileName,DocumentVariant,DocumentFormat);
        //                                          IF FileManagement.IsGZip(ServerFilePath) THEN BEGIN
        //                                            ZipPath := ServerFilePath;
        //                                            FileManagement.OpenZipFile(ZipPath);
        //                                            ClientZipFileName := ClientFileName;
        //                                          END ELSE BEGIN
        //                                            ZipPath := COPYSTR(FileManagement.CreateZipArchiveObject,1,250);
        //                                            FileManagement.AddFileToZipArchive(ServerFilePath,ClientFileName);
        //                                            ClientZipFileName := COPYSTR(FileManagement.GetFileNameWithoutExtension(ClientFileName) + '.zip',1,250);
        //                                          END;
        //  
        //                                          // Generate pdf(s) and add to archive
        //                                          CustomReportID :=
        //                                            CustomReportSelection.PrintCustomReports(DocumentVariant,FALSE,FALSE);
        //  
        //                                          IF CustomReportID = 0 THEN BEGIN
        //                                            CreateDocumentReport(DocumentVariant,ReportSelections);
        //                                            IF ReportSelections.FINDSET THEN
        //                                              REPEAT
        //                                                PdfPath := GenerateReport(DocumentVariant,ReportSelections."Report ID",CustomReportSelection);
        //                                                FileManagement.AddFileToZipArchive(
        //                                                  PdfPath,
        //                                                  ElectronicDocumentFormat.GetAttachmentFileName(PostedDocumentNo,DocumentType,'pdf'));
        //                                              UNTIL ReportSelections.NEXT = 0;
        //                                          END;
        //  
        //                                          FileManagement.CloseZipArchive;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          GetBillToCustomer(Customer,DocumentVariant);
        //  
        //                                          // Create Zip
        //                                          ZipPath := COPYSTR(FileManagement.CreateZipArchiveObject,1,250);
        //                                          #2..6
        //                                          XmlPath := ElectronicDocumentFormat.SendElectronically(DocumentVariant,DocumentFormat);
        //                                          FileManagement.AddFileToZipArchive(
        //                                            XmlPath,
        //                                            COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'xml'),1,250));
        //                                          #17..28
        //                                                  COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'pdf'),1,250));
        //                                          #30..33
        //                                          EXIT(ZipPath);
        //                                        END;
        //  
        //                           Target=CreateZipFile(PROCEDURE 8) }
        //      { Deletion          ;Target=SendZipFile(PROCEDURE 18).ClientZipFileName(Variable 1008);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ClientZipFileName@1008 : Text[250];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CreateZipFile(ZipPath,ClientZipFileName,DocumentVariant,DocumentFormat);
        //  
        //                                          GetBillToCustomer(Customer,DocumentVariant);
        //  
        //                                          #5..9
        //                                          IF SendTo = DocumentSendingProfile."Send To"::"E-Mail" THEN
        //                                            DocumentMailing.EmailFile(
        //                                              ZipPath,
        //                                              ClientZipFileName,
        //                                              PostedDocumentNo,
        //                                              Customer."No.",
        //                                              DocumentType,
        //                                              HideDialog,CustomReportSelection)
        //                                          ELSE
        //                                            SaveFileOnClient(
        //                                              ZipPath,
        //                                              ClientZipFileName);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          ZipPath := CreateZipFile(DocumentVariant,DocumentFormat);
        //                                          #2..12
        //                                              COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'zip'),1,250),
        //                                          #14..18
        //                                            SaveAsZipOnClient(
        //                                              ZipPath,
        //                                              COPYSTR(GetAttachmentFileName(PostedDocumentNo,DocumentType,'zip'),1,250));
        //                                        END;
        //  
        //                           Target=SendZipFile(PROCEDURE 18) }
        //      { Insertion         ;InsertAfter=InitializeFrom(PROCEDURE 10);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE GetAttachmentFileName@1000(DocumentNo@1003 : Code[20];DocumentType@1005 : Text;Extension@1001 : Code[3]) : Text;
        //                             VAR
        //                               FileMgt@1000 : Codeunit "File Management";
        //                             BEGIN
        //                               EXIT(STRSUBSTNO(AttachmentFileNameTxt,FileMgt.StripNotsupportChrInFileName(COMPANYNAME),DocumentType,DocumentNo,Extension));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=CreateDocumentReport(PROCEDURE 23);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE SaveAsPdfOnClient@1002(ServerFilePath@1000 : Text;AttachmentFilename@1005 : Text);
        //                             VAR
        //                               FileManagement@1004 : Codeunit "File Management";
        //                             BEGIN
        //                               FileManagement.DownloadHandler(
        //                                 ServerFilePath,
        //                                 STRSUBSTNO(SaveFileDialogTitleMsg,'PDF'),
        //                                 '',
        //                                 STRSUBSTNO(SaveFileDialogFilterMsg,'PDF','pdf'),
        //                                 AttachmentFilename);
        //                             END;
        //  
        //                             LOCAL PROCEDURE SaveAsXmlOnClient@17(ServerFilePath@1000 : Text;AttachmentFilename@1005 : Text);
        //                             VAR
        //                               FileManagement@1004 : Codeunit "File Management";
        //                             BEGIN
        //                               FileManagement.DownloadHandler(
        //                                 ServerFilePath,
        //                                 STRSUBSTNO(SaveFileDialogTitleMsg,'XML'),
        //                                 '',
        //                                 STRSUBSTNO(SaveFileDialogFilterMsg,'XML','xml'),
        //                                 AttachmentFilename);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=SuppresSendDialogQst(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             SuppresSendDialogQst@1000 : TextConst 'ENU=Do you want to suppress send dialog?';
        //                           }
        //                            }
        //      { Insertion         ;ChangedElements=VariableCollection
        //      {
        //        SaveFileDialogFilterMsg@1012 : TextConst '@@@="%1 = Uppercase file type (e.g. PDF), %2 = lowercase file type (e.g. pdf)";ENU=%1 Files (*.%2)|*.%2';
        //        SaveFileDialogTitleMsg@1013 : TextConst '@@@="%1 = file type (e.g. PDF)";ENU=Save %1 file';
        //      }
        //       }
        //      { Insertion         ;InsertAfter=ServerSaveAsPdfAbortedErr(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AttachmentFileNameTxt@1005 : TextConst '@@@="%1 = Company Name. %2 = Document Type %3 = Invoice No. %4 = File Extension";ENU=%1 - %2 %3.%4';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.44974;
        //                           ModifiedValue=NAVW19.00 }
        //    }
        //    CODE
        //    {
        //  
        //      BEGIN
        //      END.
        //    }
        //  }
        //  
        //  

    end;
}
