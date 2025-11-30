#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532076 pageextension70000011 extends "Vendor Card"
{
    layout
    {
        modify(General)
        {
            Editable = DocumentIsEditable;
        }
        modify(Blocked)
        {
            Editable = false;
        }
        // modify(Communication)
        // {
        //     Editable = DocumentIsEditable;
        // }
        // modify("Phone No.2")
        // {
        //     ShowMandatory = true;
        // }
        modify(Invoicing)
        {
            Editable = DocumentIsEditable;
        }
        modify(Payments)
        {
            Editable = DocumentIsEditable;
        }
        modify(Receiving)
        {
            Editable = DocumentIsEditable;
        }
        modify("Foreign Trade")
        {
            Editable = DocumentIsEditable;
        }
        addafter(Name)
        {
            field("KRA Pin No."; rec."KRA Pin No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("Vendor Type"; rec."Vendor Type")
            {
                ApplicationArea = All;
            }
            field("Vendor Credit Limit(LCY)"; rec."Vendor Credit Limit(LCY)")
            {
                ApplicationArea = All;
            }
            field(Trainers; rec.Trainers)
            {
                ApplicationArea = All;
            }
            field(Status; rec.Status)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {


        //Unsupported feature: Code Modification on "SendApprovalRequest(Action 29).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF ApprovalsMgmt.CheckVendorApprovalsWorkflowEnabled(Rec) THEN
          ApprovalsMgmt.OnSendVendorForApproval(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TESTFIELD(Name);
        TESTFIELD("Vendor Posting Group");

        IF ApprovalsMgmt.CheckVendorApprovalsWorkflowEnabled(Rec) THEN
          ApprovalsMgmt.OnSendVendorForApproval(Rec);
        */
        //end;
        addfirst("Request Approval")
        {
            action(ReOpen)
            {
                ApplicationArea = All;
                Caption = 'ReOpen';
                Image = ReOpen;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to reopen the vendor, note this will block the vendor') then exit;
                    Rec.Blocked := Rec.Blocked::All;
                    rec.Status := rec.Status::New;
                    Rec.Modify;
                end;
            }
        }
        addafter(CancelApprovalRequest)
        {
            // action(ApprovalEntries)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Approvals';
            //     Image = Approvals;

            //     // trigger OnAction()
            //     // begin
            //     //     ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
            //     // end;
            // }
        }
    }

    var
        [InDataSet]
        DocumentIsEditable: Boolean;


    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ActivateFields;
    OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ActivateFields;
    ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    */
    //end;


    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ActivateFields;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ActivateFields;
    SetControlAppearance;
    SetStatusEditable;
    */
    //end;


    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ContactEditable := TRUE;
    MapPointVisible := TRUE;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    ContactEditable := TRUE;
    MapPointVisible := TRUE;
    SetStatusEditable;
    */
    //end;

    // local procedure SetControlAppearance()
    // var
    //     ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    // begin
    //     OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
    //     OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    // end;

    local procedure SetStatusEditable()
    begin
        if rec.Status = rec.Status::Approved then
            DocumentIsEditable := false
        else
            DocumentIsEditable := true//TODO
    end;
}
