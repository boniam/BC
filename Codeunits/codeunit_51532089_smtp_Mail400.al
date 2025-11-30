#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532089 "smtp Mail400"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "smtp Mail"(Codeunit 400)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=05052021D;
        //      Time=120416T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="smtp Mail"(Codeunit 400);
        //    }
        //    CHANGES
        //    {
        //      { Deletion          ;Target=AddAttachment(PROCEDURE 2).FileManagement(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FileManagement@1003 : Codeunit "File Management";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF Attachment = '' THEN
        //                                            EXIT;
        //                                          IF NOT EXISTS(Attachment) THEN
        //                                            ERROR(Text002,Attachment);
        //  
        //                                          FileName := FileManagement.StripNotsupportChrInFileName(FileName);
        //                                          FileName := DELCHR(FileName,'=',';'); // Used for splitting multiple file names in Mail .NET component
        //  
        //                                          Result := Mail.AddAttachmentWithName(Attachment,FileName);
        //  
        //                                          IF Result <> '' THEN
        //                                            ERROR(Text003,Result);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                          Result := Mail.AddAttachmentWithName(Attachment,FileName);
        //                                          IF Result <> '' THEN
        //                                            ERROR(Text003,Result);
        //                                        END;
        //  
        //                           Target=AddAttachment(PROCEDURE 2) }
        //      { Deletion          ;Target=AddAttachmentStream(PROCEDURE 15).FileManagement(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FileManagement@1002 : Codeunit "File Management";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          AttachmentName := FileManagement.StripNotsupportChrInFileName(AttachmentName);
        //  
        //                                          Mail.AddAttachment(AttachmentStream,AttachmentName);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          Mail.AddAttachment(AttachmentStream,AttachmentName);
        //                                        END;
        //  
        //                           Target=AddAttachmentStream(PROCEDURE 15) }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.43402;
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
