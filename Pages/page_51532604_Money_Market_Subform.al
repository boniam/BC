#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532604 "Money Market Subform"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Investment Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Face Value"; Rec."Face Value")
                {
                    ApplicationArea = All;
                }
                field("Premium/Discount"; Rec."Premium/Discount")
                {
                    ApplicationArea = All;
                    Visible = Securities;
                }
                field("Investment Amount"; Rec."Investment Amount")
                {
                    ApplicationArea = All;
                }
                field("Investment Amount (LCY)"; Rec."Investment Amount (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Fund Compliance"; Rec."Fund Compliance")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Sector Compliance"; Rec."Sector Compliance")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Aggregate Compliance"; Rec."Aggregate Compliance")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Entity Compliance"; Rec."Entity Compliance")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Interest Amount"; Rec."Interest Amount")
                {
                    ApplicationArea = All;
                }
                field("Net Interest Amount"; Rec."Net Interest Amount")
                {
                    ApplicationArea = All;
                }
                field("Wht Tax Amount"; Rec."Wht Tax Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Create Asset")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /*IF Header.GET("Request No.") THEN
        BEGIN
         IF Header."Deposit Type"=Header."Deposit Type"::Fixed THEN
       Fixed:=TRUE
       ELSE IF Header."Deposit Type"=Header."Deposit Type"::Call THEN
       Call:=TRUE
       ELSE IF Header."Deposit Type"=Header."Deposit Type"::Securities THEN
       Securities:=TRUE;
        END;
       */

    end;

    trigger OnInit()
    begin
        /*Securities:=FALSE;
        Fixed:=FALSE;
        Call:=FALSE;
        */

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        /* IF Header.GET("Request No.") THEN
         BEGIN
          IF Header."Deposit Type"=Header."Deposit Type"::Fixed THEN
        Fixed:=FALSE
        ELSE IF Header."Deposit Type"=Header."Deposit Type"::Call THEN
        Call:=FALSE
        ELSE IF Header."Deposit Type"=Header."Deposit Type"::Securities THEN
        Securities:=FALSE;
         END;
         */

    end;

    trigger OnOpenPage()
    begin
        /*IF Header.GET("Request No.") THEN
        BEGIN
         IF Header."Deposit Type"=Header."Deposit Type"::Fixed THEN
       Fixed:=TRUE
       ELSE IF Header."Deposit Type"=Header."Deposit Type"::Call THEN
       Call:=TRUE
       ELSE IF Header."Deposit Type"=Header."Deposit Type"::Fixed THEN
       Securities:=TRUE;
        END;
        */

    end;

    var
        Securities: Boolean;
        "Fixed": Boolean;
        Call: Boolean;
}

