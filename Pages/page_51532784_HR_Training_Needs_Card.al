#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532784 "HR Training Needs Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approvals,Training Need';
    SourceTable = "HR Training Needs";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = FieldEditable;
                group(Control44)
                {
                    grid(Control43)
                    {
                        GridLayout = Rows;
                        group(Control42)
                        {
                            field("Code"; Rec.Code)
                            {
                                ApplicationArea = All;
                            }
                            field(Description; Rec.Description)
                            {
                                ApplicationArea = All;
                                NotBlank = true;
                                ShowMandatory = true;
                            }
                        }
                    }
                }
                field("Training Category"; Rec."Training Category")
                {
                    ApplicationArea = All;
                }
                field("Training Type"; Rec."Training Type")
                {
                    ApplicationArea = All;
                }
                field("Total Costs"; Rec."Total Costs")
                {
                    ApplicationArea = All;
                    Enabled = false;
                }
                field("Need Source"; Rec."Need Source")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                group(Control41)
                {
                    grid(Control40)
                    {
                        GridLayout = Rows;
                        group(Control32)
                        {
                            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                            {
                                ApplicationArea = All;
                            }
                            field("Responsibility Center"; Rec."Responsibility Center")
                            {
                                ApplicationArea = All;
                            }
                            field(Status; Rec.Status)
                            {
                                ApplicationArea = All;
                            }
                            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                }
                group(Control36)
                {
                    grid(Control35)
                    {
                        GridLayout = Rows;
                        group(Control34)
                        {
                            field("Start Date"; Rec."Start Date")
                            {
                                ApplicationArea = All;
                                ShowMandatory = true;
                            }
                            field("End Date"; Rec."End Date")
                            {
                                ApplicationArea = All;
                            }
                            field("Re-Assessment Date"; Rec."Re-Assessment Date")
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                }
                group(Control39)
                {
                    grid(Control38)
                    {
                        GridLayout = Rows;
                        group(Control37)
                        {
                            field(Location; Rec.Location)
                            {
                                ApplicationArea = All;
                            }
                            field(Provider; Rec.Provider)
                            {
                                ApplicationArea = All;
                            }
                            field("Provider Name"; Rec."Provider Name")
                            {
                                ApplicationArea = All;
                            }
                            field("Other Provider"; Rec."Other Provider")
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                }
            }
            group(Bonding)
            {
                Caption = 'Bonding';
                Editable = FieldEditable;
                field("Bondage Required?"; Rec."Bondage Required?")
                {
                    ApplicationArea = All;
                }
                field("Bondage Start Date"; Rec."Bondage Start Date")
                {
                    ApplicationArea = All;
                }
                field("Bondage Duration"; Rec."Bondage Duration")
                {
                    ApplicationArea = All;
                }
                field("Bondage Release Date"; Rec."Bondage Release Date")
                {
                    ApplicationArea = All;
                }
                field("Allow Early Exit if Bonded?"; Rec."Allow Early Exit if Bonded?")
                {
                    ApplicationArea = All;
                    Caption = 'Allow Early Exit with Conditions? If its a Bonded Training';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control26; Outlook)
            {
            }
            systempart(Control25; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Training Costs")
                {
                    ApplicationArea = All;
                    Caption = 'Training Costs';
                    Image = TaskList;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Training Cost";
                    RunPageLink = "Training ID" = field(Code);
                }
                action("Training Bonding Conditions")
                {
                    ApplicationArea = All;
                    Caption = 'Training Bonding Conditions';
                    Image = BOM;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Training Bonding Cond. List";
                    RunPageLink = "Training Bonding Code" = field(Code);
                }
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //TESTFIELD("No of Posts");
                        /*TESTFIELD("Document No.");
                        TESTFIELD(Description);
                        TESTFIELD("Interest Due Date");*/
                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);

                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                action(Close)
                {
                    ApplicationArea = All;
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        if Confirm(Txt001, true) = false then exit;
                        Rec.Closed := true;
                    end;
                }
                action("Re-Open")
                {
                    ApplicationArea = All;
                    Image = OpenJournal;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        if Confirm(Txt002, true) = false then exit;
                        Rec.Closed := false;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControls;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnInit()
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        HRTrainingBondingCond: Record "HR Training Bonding Conditions";
        FieldEditable: Boolean;
        Txt001: label 'Do you want to close this training need?';
        Txt002: label 'Do you want to reopen this training need?';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        HRCodeunit: Codeunit "HR Codeunits";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExist: Boolean;

    local procedure UpdateControls()
    begin
        if Rec.Closed = true then begin
            FieldEditable := false;
        end else begin
            FieldEditable := true;
        end;
    end;
}

