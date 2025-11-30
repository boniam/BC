#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532049 tableextension70000019 extends "Acc. Schedule Line" 
{

    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
        /*
        UserSet.RESET;
        UserSet.SETRANGE("User ID",USERID);
        UserSet.SETRANGE("Edit Acc Schedules",FALSE);
        IF UserSet.FIND('-') THEN ERROR('You are NOT Authorized to modify this!!!');
        */
    //end;

    var
        UserSet: Record "User Setup";
}
