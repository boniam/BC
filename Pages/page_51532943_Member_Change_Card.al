#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532943 "Member Change Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Activities, ,Category7_caption,Category8_caption,Category9_caption,Approvals';
    SourceTable = "Reactivate/Deactivate Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Reactivated By Type"; Rec."Reactivated By Type")
                {
                    ApplicationArea = All;
                }
                field("Reactivated By"; Rec."Reactivated By")
                {
                    ApplicationArea = All;
                }
                field("Reactivated by Name"; Rec."Reactivated by Name")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field(Control5; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if Rec."Account Type" = Rec."account type"::Savings then begin
                            //TODO     // SingleMemberVisibl := false;
                            //     // GroupMemberVisibl := false;
                            //     // IsFixedDepositVisibl := false;
                            //     // IsJuniorVisibl := false;
                            //     // EmployerVisibl := false;
                            //     // BankDetailVisibl := false;
                            // end else begin
                            //     SingleMemberVisibl := false;
                            //     GroupMemberVisibl := false;
                            //     IsFixedDepositVisibl := false;
                            //     IsJuniorVisibl := false;
                            //     EmployerVisibl := false;
                            //     BankDetailVisibl := false;
                        end;
                        // StatusControl;
                    end;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        //TODO StatusControl;
                    end;
                }
                field("<Charge Transaction Type>"; Rec."Charege Transaction Type")
                {
                    ApplicationArea = All;
                    Caption = 'Charge Transaction Type';
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    //TODO Editable = FirstNameEditabl;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                    //TODO  Editable = SecondNameEditabl;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    //TODO  Editable = LastNameEditabl;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    //TODO  Editable = NameEditabl;
                }
                field("Tax Exempted"; Rec."Tax Exempted")
                {
                    ApplicationArea = All;
                }
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    ApplicationArea = All;
                }
                field("Pledge Amount"; Rec."Pledge Amount")
                {
                    ApplicationArea = All;
                }
                field("Account Status"; Rec."Account Status")
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("Member Segment"; Rec."Member Segment")
                {
                    ApplicationArea = All;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                }
                field("Dividend Payment Method"; Rec."Dividend Payment Method")
                {
                    ApplicationArea = All;
                }
                field("Relationship Manager"; Rec."Relationship Manager")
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

                    trigger OnValidate()
                    begin
                        //TODO StatusControl;
                        CurrPage.Update;
                    end;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                }
                field(Occupation; Rec.Occupation)
                {
                    ApplicationArea = All;
                }
                field("Business Location"; Rec."Business Location")
                {
                    ApplicationArea = All;
                }
                field("Business Postal Address"; Rec."Business Postal Address")
                {
                    ApplicationArea = All;
                }
                field("License No"; Rec."License No")
                {
                    ApplicationArea = All;
                }
                field("Signature Authority/Mandate"; Rec."Signature Authority/Mandate")
                {
                    ApplicationArea = All;
                    OptionCaption = ',All Of Us Jointly,Any Three to sign,Any Two to Sign,Others(Specify)';
                }
                field("Signing Instructions"; Rec."Signing Instructions")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
            group("Single Member")
            {
                //TODO  Visible = SingleMemberVisibl;
                field("Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    //TODO   Editable = StaffNoEditabl;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                    //TODO Editable = IDNoEditabl;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                    //TODO  Editable = PassportNoEditabl;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    //TODO  Editable = DOBEditabl;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    ApplicationArea = All;
                    //TODO  Editable = MaritalStatusEditabl;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    //TODO Editable = GenderEditabl;
                }
                field("Group Account No."; Rec."Group Account No.")
                {
                    ApplicationArea = All;
                    //TODO Editable = GroupAccountNoEditabl;
                }
            }
            group(Multiple)
            {
                //TODO   Visible = GroupMemberVisibl;
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    //TODO   Editable = StaffNoEditabl;
                }
                field("Group Type"; Rec."Group Type")
                {
                    ApplicationArea = All;
                }
                field("Nature of Group"; Rec."Nature of Business")
                {
                    ApplicationArea = All;
                }
                field("Group Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Date of Group Reg."; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                }
                field("Group Location"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                }
                field("Group Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                }
                field(ID; Rec."ID No.")
                {
                    ApplicationArea = All;
                    Caption = 'ID';
                }
            }
            group("Business Member")
            {
                //TODO Visible = BusinessMemberVisibl;
                field("Type of Business"; Rec."Type of Business")
                {
                    ApplicationArea = All;
                }
                field("Ownership Type"; Rec."Ownership Type")
                {
                    ApplicationArea = All;
                }
                field("Other Business Type"; Rec."Other Business Type")
                {
                    ApplicationArea = All;
                }
                field("Nature of Business"; Rec."Nature of Business")
                {
                    ApplicationArea = All;
                }
                field("Business Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Date of Business Reg."; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                }
                field("Business/Group Location"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                }
                field("Business Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                }
            }
            group(Communication)
            {
                // Visible = CommVisbl;
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field(Nationality; Rec.Nationality)
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("Office Telephone No:"; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No:';
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("P.O. BOX "; Rec."Current Address")
                {
                    ApplicationArea = All;
                }
            }
            group("Fixed Deposit")
            {
                Caption = 'Fixed Deposit';
                //TODO Visible = IsFixedDepositVisibl;
                field("Fixed Deposit Type"; Rec."Fixed Deposit Type")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit Status"; Rec."Fixed Deposit Status")
                {
                    ApplicationArea = All;
                }
                field("FD Maturity Date"; Rec."FD Maturity Date")
                {
                    ApplicationArea = All;
                }
                field("Neg. Interest Rate"; Rec."Neg. Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("FD Duration"; Rec."FD Duration")
                {
                    ApplicationArea = All;
                    Caption = 'FD Duration(Months)';
                }
                field("FD Maturity Instructions"; Rec."FD Maturity Instructions")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit cert. no"; Rec."Fixed Deposit cert. no")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit Amount"; Rec."Fixed Deposit Amount")
                {
                    ApplicationArea = All;
                }
            }
            group("Child Account")
            {
                // Visible = IsJuniorVisibl;
                field("Parent Account No."; Rec."Parent Account No.")
                {
                    ApplicationArea = All;
                }
                field("Birth Certificate No."; Rec."Birth Certificate No.")
                {
                    ApplicationArea = All;
                }
            }
            group("Other Information")
            {
                //  TODO Visible = EmployerVisibl;
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Terms of Employment"; Rec."Terms of Employment")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                    Caption = 'Recruited By';
                }
                field(Factory; Rec.Factory)
                {
                    ApplicationArea = All;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ApplicationArea = All;
                }
                field("Electrol Zone"; Rec."Electrol Zone")
                {
                    ApplicationArea = All;
                }
                field("Electrol Zone Descr."; Rec."Electrol Zone Descr.")
                {
                    ApplicationArea = All;
                }
                field("Administrative Location"; Rec."Administrative Location")
                {
                    ApplicationArea = All;
                }
                field("Administrative Sub-Location"; Rec."Administrative Sub-Location")
                {
                    ApplicationArea = All;
                }
                field("Administrative Village"; Rec."Administrative Village")
                {
                    ApplicationArea = All;
                }
                field(Unit; Rec.Unit)
                {
                    ApplicationArea = All;
                }
                field(Acreage; Rec.Acreage)
                {
                    ApplicationArea = All;
                }
                field("Area Service Center"; Rec."Area Service Center")
                {
                    ApplicationArea = All;
                    Caption = 'Sections';
                }
                field("Enable Sweeping"; Rec."Enable Sweeping")
                {
                    ApplicationArea = All;
                }
                field(Hide; Rec.Hide)
                {
                    ApplicationArea = All;
                }
            }
            group("Bank Details")
            {
                //  Visible = BankDetailVisibl;
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = All;
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    ApplicationArea = All;
                }
            }
            // group("Picture & Signature")
            // {
            //     Visible = BankDetailVisibl;
            field(Picture; Rec.Picture)
            {
                ApplicationArea = All;
            }
            field(Signature; Rec.Signature)
            {
                ApplicationArea = All;
            }
        }

        // area(factboxes)
        // {
        //     systempart(Control13; Notes)
        //     {
        //     }
        //     systempart(Control14; MyNotes)
        //     {
        //     }
        //     systempart(Control15; Links)
        //     {
        //     }
        // }
    }

    actions
    {
        area(processing)
        {
            group(ActionGroup31)
            {
                separator(Action99)
                {
                }
                action(Signatories)
                {
                    ApplicationArea = All;
                    Image = Signature;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Signatories Application";
                    RunPageLink = "Account No" = field("No.");
                }
                action("Member Authorizations")
                {
                    ApplicationArea = All;
                    Image = Zones;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Member Authorisation Applic";
                    RunPageLink = "Account No" = field("No.");
                }
                separator(Action102)
                {
                }
                action("Next Of KIN")
                {
                    ApplicationArea = All;
                    Image = Relationship;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Next of KIN Application";
                    RunPageLink = "Account No" = field("No."),
                                  Type = filter("Next of Kin" | Spouse | "Benevolent Beneficiary");
                }
                separator(Action97)
                {
                }
                action("Picture & Signature")
                {
                    ApplicationArea = All;
                    Image = Picture;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Member App Picture & Signature";
                    RunPageLink = "No." = field("No.");
                    Visible = false;
                }
                separator(Action114)
                {
                }
                action("DORMANT ACCOUNT REACTIVATION FORM")
                {
                    ApplicationArea = All;
                    Image = PrintDocument;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ReactivateDeactivateHeader.Reset;
                        ReactivateDeactivateHeader.SetRange(ReactivateDeactivateHeader."No.", Rec."No.");
                        if ReactivateDeactivateHeader.Find('-') then begin
                            // IF ReactivateDeactivateHeader."Appraisal Parameter Type"=ReactivateDeactivateHeader."Appraisal Parameter Type"::"Long Term" THEN
                            Report.Run(50062, true, false, ReactivateDeactivateHeader)
                        end;
                    end;
                }
                action("Post Changes")
                {
                    ApplicationArea = All;
                    Image = Add;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        RegistrationProcess: Codeunit "Registration Process";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        Rec.TestField(Rec.Description);
                        if Rec."Reactivated By" <> '' then begin
                            Reactivationlogs1.Init;
                            Reactivationlogs1.Name := Rec.Name;
                            Reactivationlogs1."Member No." := Rec."Member No.";
                            Reactivationlogs1."Reactivated By name" := Rec."Reactivated by Name";
                            Reactivationlogs1."Date Of Reactivation" := Today;
                            Reactivationlogs1."Staff No." := Rec."Reactivated By";
                            Reactivationlogs1.Insert;
                        end;
                        if (Rec."Account Status" = Rec."account status"::Dormant) and (Rec."Charege Transaction Type" = '') then Error('Ensure You Put Charge transaction Type For Dormant Accounts.');
                        RegistrationProcess.DeactivateReactive(Rec);
                    end;
                }
                separator(Action113)
                {
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Approval Comments";
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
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
                        NextofKinError: label 'You must specify next of Kin for this application.';
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open); /*TESTFIELD("Document Type");*/
                        Rec.TestField(Rec."Account Type");
                        Rec.TestField(Rec."Account No.");
                        Rec.TestField(Rec.Description);
                        /*TESTFIELD(Description); TESTFIELD("Responsibility Center");*/
                        if (Rec."Account Status" = Rec."account status"::Dormant) and (Rec."Charege Transaction Type" = '') then Error('Ensure You Put Charge transaction Type For Dormant Accounts.');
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                action("Reopen Document")
                {
                    ApplicationArea = All;
                    Image = ReOpen;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to reopen this document?') then exit;
                        Rec.Status := Rec.Status::Open;
                        Rec."Application Date" := Today;
                        Rec."Created By" := UserId;

                        if UserSetup.Get(UserId) then begin
                            UserSetup.TestField(UserSetup."Global Dimension 1 Code");
                            UserSetup.TestField(UserSetup."Global Dimension 2 Code");
                            Rec."Global Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
                            Rec."Global Dimension 2 Code" := UserSetup."Global Dimension 2 Code";
                            Rec."Responsibility Center" := UserSetup."Responsibility Centre";
                        end;
                        Rec.Modify;
                        Message('Document reopened');
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        StatusControl;
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.Status = Rec.Status::Processed then
            CurrPage.Editable := false;
    end;

    trigger OnOpenPage()
    begin
        if Rec.Status = Rec.Status::Processed then
            CurrPage.Editable := false;
        Rec."Reactivated by Name" := UserId;
    end;

    var
        SingleMemberVisibl: Boolean;
        FirstNameEditabl: Boolean;
        SecondNameEditabl: Boolean;
        LastNameEditabl: Boolean;
        NameEditabl: Boolean;
        IDNoEditabl: Boolean;
        PassportNoEditabl: Boolean;
        StaffNoEditabl: Boolean;
        DOBEditabl: Boolean;
        MaritalStatusEditabl: Boolean;
        GenderEditabl: Boolean;
        GroupAccountNoEditabl: Boolean;
        GroupMemberVisibl: Boolean;
        BusinessMemberVisibl: Boolean;
        IsFixedDepositVisibl: Boolean;
        IsJuniorVisibl: Boolean;
        CommVisbl: Boolean;
        OtherVisibl: Boolean;
        EmployerVisibl: Boolean;
        BankDetailVisibl: Boolean;
        "-": Integer;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        UserSetup: Record "User Setup";
        Reactivationlogs1: Record "Reactivation logs1";
        ReactivateDeactivateHeader: Record "Reactivate/Deactivate Header";


    procedure StatusControl()
    begin
        if (Rec."Account Type" in [Rec."account type"::" ", Rec."account type"::Savings]) then begin
            case Rec."Product Category" of
                Rec."product category"::"Fixed Deposit":
                    begin
                        IsFixedDepositVisibl := true;
                        IsJuniorVisibl := false;
                        EmployerVisibl := false;
                        BankDetailVisibl := false;
                        SingleMemberVisibl := false;
                        GroupMemberVisibl := false;
                        BusinessMemberVisibl := false;
                        CommVisbl := false;
                    end;
                Rec."product category"::"Junior Savings":
                    begin
                        IsFixedDepositVisibl := false;
                        IsJuniorVisibl := true;
                        EmployerVisibl := false;
                        BankDetailVisibl := false;
                        SingleMemberVisibl := false;
                        GroupMemberVisibl := false;
                        BusinessMemberVisibl := false;
                        CommVisbl := false;
                    end;
                Rec."product category"::" ", Rec."product category"::"Share Capital", Rec."product category"::"Deposit Contribution",
                Rec."product category"::"Registration Fee":
                    begin
                        IsFixedDepositVisibl := false;
                        IsJuniorVisibl := false;
                        EmployerVisibl := false;
                        BankDetailVisibl := false;
                        SingleMemberVisibl := false;
                        GroupMemberVisibl := false;
                        BusinessMemberVisibl := false;
                        CommVisbl := false;
                    end;
            end;

        end else begin
            case Rec."Single Party/Multiple/Business" of
                Rec."single party/multiple/business"::Single:
                    begin
                        SingleMemberVisibl := true;
                        NameEditabl := false;
                        FirstNameEditabl := true;
                        SecondNameEditabl := true;
                        LastNameEditabl := true;
                        StaffNoEditabl := true;
                        IDNoEditabl := true;
                        PassportNoEditabl := true;
                        DOBEditabl := true;
                        MaritalStatusEditabl := true;
                        GenderEditabl := true;
                        GroupAccountNoEditabl := true;
                        GroupMemberVisibl := false;
                        BusinessMemberVisibl := false;
                        CommVisbl := true;
                        EmployerVisibl := true;
                        BankDetailVisibl := true;
                    end;
                Rec."single party/multiple/business"::Multiple:
                    begin
                        SingleMemberVisibl := false;
                        NameEditabl := true;
                        FirstNameEditabl := true;
                        SecondNameEditabl := true;
                        LastNameEditabl := true;
                        StaffNoEditabl := true;
                        IDNoEditabl := true;
                        PassportNoEditabl := false;
                        DOBEditabl := false;
                        MaritalStatusEditabl := false;
                        GenderEditabl := false;
                        GroupAccountNoEditabl := false;
                        GroupMemberVisibl := true;
                        BusinessMemberVisibl := false;
                        CommVisbl := true;
                        EmployerVisibl := true;
                        BankDetailVisibl := true;
                    end;
                Rec."single party/multiple/business"::Business:
                    begin
                        SingleMemberVisibl := false;
                        NameEditabl := true;
                        FirstNameEditabl := true;
                        SecondNameEditabl := true;
                        LastNameEditabl := true;
                        StaffNoEditabl := false;
                        IDNoEditabl := true;
                        PassportNoEditabl := false;
                        DOBEditabl := false;
                        MaritalStatusEditabl := false;
                        GenderEditabl := false;
                        GroupAccountNoEditabl := false;
                        GroupMemberVisibl := false;
                        BusinessMemberVisibl := true;
                        CommVisbl := true;
                        EmployerVisibl := true;
                        BankDetailVisibl := true;
                    end;
            end;
        end;


        case Rec.Status of
            Rec.Status::Open:
                begin
                    CurrPage.Editable := true;
                end;

            Rec.Status::Pending, Rec.Status::Rejected, Rec.Status::Processed:
                begin
                    CurrPage.Editable := false;
                end;
        end;

        /*
        CASE "Single Party/Multiple/Business" OF
        "Single Party/Multiple/Business"::Single: BEGIN
          SingleMemberVisibl:=TRUE;
           NameEditabl:=FALSE; FirstNameEditabl:=TRUE; SecondNameEditabl:=TRUE; LastNameEditabl:=TRUE; StaffNoEditabl:=TRUE;
           IDNoEditabl:=TRUE; PassportNoEditabl:=TRUE; DOBEditabl:=TRUE; MaritalStatusEditabl:=TRUE; GenderEditabl:=TRUE;
           GroupAccountNoEditabl:=TRUE;
          GroupMemberVisibl:=FALSE;
          BusinessMemberVisibl:=FALSE;
          END;
        "Single Party/Multiple/Business"::Multiple: BEGIN
          SingleMemberVisibl:=FALSE;
           NameEditabl:=TRUE; FirstNameEditabl:=FALSE; SecondNameEditabl:=FALSE; LastNameEditabl:=FALSE; StaffNoEditabl:=FALSE;
           IDNoEditabl:=FALSE; PassportNoEditabl:=FALSE; DOBEditabl:=FALSE; MaritalStatusEditabl:=FALSE; GenderEditabl:=FALSE;
           GroupAccountNoEditabl:=FALSE;
          GroupMemberVisibl:=TRUE;
          BusinessMemberVisibl:=FALSE;
          END;
        "Single Party/Multiple/Business"::Business: BEGIN
          SingleMemberVisibl:=FALSE;
           NameEditabl:=TRUE; FirstNameEditabl:=FALSE; SecondNameEditabl:=FALSE; LastNameEditabl:=FALSE; StaffNoEditabl:=FALSE;
           IDNoEditabl:=FALSE; PassportNoEditabl:=FALSE; DOBEditabl:=FALSE; MaritalStatusEditabl:=FALSE; GenderEditabl:=FALSE;
           GroupAccountNoEditabl:=FALSE;
          GroupMemberVisibl:=FALSE;
          BusinessMemberVisibl:=TRUE;
          END;
        END;
        
        
        CASE "Product Category" OF
        "Product Category"::"Fixed Deposit" : BEGIN
          IsFixedDepositVisibl:=TRUE;
          IsJuniorVisibl:=FALSE;
          EmployerVisibl:=FALSE;
          BankDetailVisibl:=FALSE;
          END;
        "Product Category"::"Junior Savings" : BEGIN
          IsFixedDepositVisibl:=FALSE;
          IsJuniorVisibl:=TRUE;
          EmployerVisibl:=FALSE;
          BankDetailVisibl:=FALSE;
          END;
        "Product Category"::" ", "Product Category" ::"Share Capital", "Product Category" ::"Deposit Contribution",
        "Product Category" ::"Registration Fee" : BEGIN
          IsFixedDepositVisibl:=FALSE;
          IsJuniorVisibl:=FALSE;
          EmployerVisibl:=TRUE;
          BankDetailVisibl:=TRUE;
          END;
        END;
        
        
        
        //IF ("Account Type" IN ["Account Type"::" ","Account Type"::Savings]) THEN BEGIN
        
        
        
        CASE Status OF
         Status::Open :
           BEGIN
             CurrPage.EDITABLE:=TRUE;
             END;
        
         Status::Pending, Status::Rejected, Status::Processed :
           BEGIN
             CurrPage.EDITABLE:=FALSE;
             END;
        END;
        */

    end;
}

