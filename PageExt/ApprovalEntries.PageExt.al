#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532235 pageextension70000107 extends "Approval Entries"
{
    actions
    {
        addafter("&Delegate")
        {
            action("Set to open")
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify;
                end;
            }
        }
    }


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF Usersetup.GET(USERID) THEN
      SETCURRENTKEY("Table ID","Document Type","Document No.");
    ApproverSenderFiltering;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF Usersetup.GET(USERID) THEN
      SETCURRENTKEY("Table ID","Document Type","Document No.");
    */
    //end;
}
