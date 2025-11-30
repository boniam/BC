#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532219 "Member Application Single"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Activities, ,Category7_caption,Category8_caption,Category9_caption,Approvals';
    SourceTable = "Member Application";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = AreaServiceCenterEdit;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Caption = 'Application Date';
                    Editable = ApplicationDateEdit;
                }
                field("CRM Application No."; Rec."CRM Application No.")
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                    Visible = false;
                }
                field("Old Member No."; Rec."Old Member No.")
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                }
                field("Tax Exempted"; Rec."Tax Exempted")
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                }
                field(Salutation; Rec.Salutation)
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                    ShowMandatory = true;
                }
                field("Customer Type"; Rec."Customer Type")
                {
                    ApplicationArea = All;
                    Enabled = false;
                }
                field("Account Category"; Rec."Account Category")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    Editable = FirstNameEdit;
                    ShowMandatory = true;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                    Editable = SecondNameEdit;
                    ShowMandatory = true;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    Editable = LastNameEdit;
                    ShowMandatory = true;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    Editable = DOBEdit;
                    ShowMandatory = true;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                    Editable = IDNoEdit;
                    ShowMandatory = true;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                    Editable = PassportNoEdit;
                }
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    ApplicationArea = All;
                    Editable = PINNumberEdit;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    Editable = GenderEdit;
                    ShowMandatory = true;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    ApplicationArea = All;
                    Editable = MaritalstatusEdit;
                }
                field("Read/Write"; Rec."Read/Write")
                {
                    ApplicationArea = All;
                }
                field("Member Segment"; Rec."Member Segment")
                {
                    ApplicationArea = All;
                    Editable = SegmentEdit;
                    ShowMandatory = true;
                }
                field("Dividend Payment Method"; Rec."Dividend Payment Method")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                    Caption = 'Member Class';
                    Editable = MemberCategoryEdit;
                    ShowMandatory = true;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = RespCenterEdit;
                    ShowMandatory = true;
                }
                field("Relationship Manager"; Rec."Relationship Manager")
                {
                    ApplicationArea = All;
                    Editable = RelationshipManager;
                    Visible = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Editable = EmailEdit;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        StatusControl;
                    end;
                }
                field("Group Account No."; Rec."Group Account No.")
                {
                    ApplicationArea = All;
                    Editable = GroupAccountNoEdit;
                    Visible = false;
                }
                field("Signature Authority/Mandate"; Rec."Signature Authority/Mandate")
                {
                    ApplicationArea = All;
                    OptionCaption = '<,,All Of Us Jointly,Any Three to sign,Any Two to Sign,Others(Specify>';
                }
                field("IPRS Processed Status"; Rec."Processed Status")
                {
                    ApplicationArea = All;
                    Caption = 'IPRS Processed Status';
                }
            }
            group("Communication Details")
            {
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Editable = PostCodeEdit;
                    Importance = Promoted;

                    trigger OnValidate()
                    begin

                        Cnt.Reset;
                        Cnt.SetRange(Cnt.Code, Rec.County);
                        if Cnt.FindFirst then begin
                            Rec."County Name" := Cnt.Description;
                        end;
                    end;
                }
                field(Nationality; Rec.Nationality)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("County Name"; Rec."County Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Caption = 'City';
                    Editable = false;
                }
                field("Current Address"; Rec."Current Address")
                {
                    ApplicationArea = All;
                    Caption = 'P.O. BOX';
                    Editable = AddressEdit;
                }
                field("Nearest Land Mark"; Rec."Nearest Land Mark")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Visible = false;
                }
                field("Office Telephone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No.';
                    Editable = PhoneEdit;
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                    Editable = MobileNoEdit;
                    ShowMandatory = true;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    Editable = EmailEdit;
                }
            }
            group("Other Information")
            {
                Editable = AreaServiceCenterEdit;
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = GlobalDim1Edit;
                    ShowMandatory = true;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = GlobalDim2Edit;
                    ShowMandatory = true;
                }
                field("Recruited by Type"; Rec."Recruited by Type")
                {
                    ApplicationArea = All;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                    Caption = 'Recruited By';
                    Editable = SalesEdit;
                }
                field("Recruited By Name"; Rec."Recruited By Name")
                {
                    ApplicationArea = All;
                }
                field("Buying Centre"; Rec."Buying Centre")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Buying Centre Name"; Rec."Buying Centre Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Factory; Rec.Factory)
                {
                    ApplicationArea = All;
                    Caption = 'Factory';
                    Visible = false;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Area Service Center"; Rec."Area Service Center")
                {
                    ApplicationArea = All;
                    Caption = 'Sections';
                    Editable = AreaServiceCenterEdit;
                    Visible = false;
                }
                field("Electrol Zone"; Rec."Electrol Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Unit';
                    Editable = ElectrolZoneEdit;
                    ShowMandatory = true;
                }
                field("Electrol Zone Descr."; Rec."Electrol Zone Descr.")
                {
                    ApplicationArea = All;
                    Caption = 'Unit Description';
                }
                field(Acreage; Rec.Acreage)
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
            }
            group("Business Details")
            {
                Editable = AreaServiceCenterEdit;

                field("Type of Business"; Rec."Type of Business")
                {
                    ApplicationArea = All;
                }
                field("Other Business Type"; Rec."Other Business Type")
                {
                    ApplicationArea = All;
                }
                field("Business Name"; Rec."Business Name")
                {
                    ApplicationArea = All;
                }
                field("Business/Group Location"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                }
                field("Business Licence No."; Rec."Business Licence No.")
                {
                    ApplicationArea = All;
                }
                field("Business Address"; Rec."Business Address")
                {
                    ApplicationArea = All;
                }
                field("Business PIN No."; Rec."Business PIN No.")
                {
                    ApplicationArea = All;
                }
                field("Business Email Address"; Rec."Business Email Address")
                {
                    ApplicationArea = All;
                }
                field("Business Phone No."; Rec."Business Phone No.")
                {
                    ApplicationArea = All;
                }
                //  field("Business Location"; Rec."Business Location")
                // {
                //     ApplicationArea = All;
                // }
                field("Type of Farming"; Rec."Type of Farming")
                {
                    ApplicationArea = All;
                }
                field("Account Amount"; Rec."Account Amount")
                {
                    ApplicationArea = All;
                }
            }
            group("Bank Details")
            {
                Editable = AreaServiceCenterEdit;
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                    Editable = BankEdit;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = All;
                    Editable = BranchEdit;
                }
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    ApplicationArea = All;
                    Editable = BankAccountNoEdit;
                }
            }
            group("EMPLOYMENT DETAILS")
            {
                //Caption = 'Employment Details';
                field("Employer Type"; Rec."Employer Type")
                {

                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        StatusControl;
                    end;
                }
                field("Terms of Employment"; Rec."Terms of Employment")
                {
                    ApplicationArea = All;
                }
                field(Checkoff; Rec.Checkoff)
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                    ShowMandatory = true;
                }
                field("Employer Name"; Rec."Employer Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    Caption = 'Farm/Staff No.';
                    Editable = StaffNoEdit;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        //TESTFIELD("Employer Code");
                    end;
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                }


            }
            group("Self Employment Detail")
            {
                Visible = selfvisible;
                field("Self-employed Nature"; Rec."Self-employed Nature")
                {
                    Visible = selfvisible;
                    ApplicationArea = All;
                    Caption = 'Employement Nature';
                }
            }
            part(Control105; "Virtual Registrations List")
            {
                SubPageLink = "ID/Passport" = field("ID No.");
                Visible = AgentControlVisible;
            }
        }
        area(factboxes)
        {
            part(Control111; "IPRS Member Detail")
            {
                SubPageLink = "Id No" = field("ID No.");
            }
            part(Control107; "Virtual Registration Fact Box")
            {
                SubPageLink = "ID/Passport" = field("ID No.");
                Visible = AgentControlVisible;
            }
            part(Control108; "Agent Registration Fact Box")
            {
                SubPageLink = IDNO = field("ID No.");
                Visible = AgentControlVisible;
            }
        }
    }

    actions
    {
        area(creation)
        {
            separator(Action44)
            {
            }
            action("Next Of KIN")
            {
                ApplicationArea = All;
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                // RunObject= page Workflows
                RunObject = Page "Next of KIN Application";
                RunPageLink = "Account No" = field("No."),
                              Type = filter("Next of Kin" | Spouse | "Benevolent Beneficiary");
            }
            separator(Action53)
            {
            }
            action("Family Member")
            {
                ApplicationArea = All;
                Caption = 'Sinkfund Members';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Family Member App.";
                RunPageLink = "Account No" = field("No.");
                Visible = false;
            }
            separator(Action29)
            {
            }
            action("Default Savings Product")
            {
                ApplicationArea = All;
                Image = Accounts;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Savings Account Registration";
                RunPageLink = "No." = field("No.");
            }
            separator(Action55)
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
            }
            separator(Action37)
            {
            }
            action("Application Document")
            {
                ApplicationArea = All;
                Image = Allocations;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Application Documents";
                RunPageLink = "Reference No." = field("No.");
            }
            separator(Action18)
            {
            }
            action("Social Listening Sites")
            {
                ApplicationArea = All;
                Image = Alerts;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Social Listening Sites App.";
                RunPageLink = "Account No." = field("No.");
                Visible = false;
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
            separator(Action24)
            {
            }
            action("Check Iprs")
            {
                ApplicationArea = All;
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    RegistrationMngt: Codeunit "Registration Process";
                    Text002: label 'Are you sure you want to convert this application to membership?';
                begin
                    // TESTFIELD(Status,Status::Approved);
                    // IF NOT CONFIRM(Text002) =TRUE THEN EXIT;
                    // RegistrationMngt.MemberRegistration(Rec);
                    //TODO  IPRS2.GenerateToken(Rec."ID No.");
                    Rec."IPRS Status" := Rec."iprs status"::Approved;
                    Rec."Processed Status" := Rec."processed status"::Processed;
                    Rec.Modify;
                end;
            }
            action("Create Member")
            {
                ApplicationArea = All;
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    RegistrationMngt: Codeunit "Registration Process";
                    Text002: label 'Are you sure you want to convert this application to membership?';
                begin
                    Rec.TestField(Rec.Status, Rec.Status::Approved);

                    if not Confirm(Text002) = true then exit;
                    RegistrationMngt.MemberRegistration(Rec);
                end;
            }
        }
        area(processing)
        {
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

                        Rec.TestField(Rec."IPRS Status", Rec."iprs status"::Approved);
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        if rec.Checkoff <> false then begin
                            rec.testfield(rec."Employer Code")
                        end;
                        case Rec."Single Party/Multiple/Business" of
                            Rec."single party/multiple/business"::Single:
                                begin
                                    Rec.TestField(Rec."First Name");
                                    Rec.TestField(Rec."Last Name");
                                    Rec.TestField(Rec."Date of Birth");
                                    Rec.TestField(Rec."Marital Status");
                                    Rec.TestField(Rec."Member Segment"); /*TESTFIELD("Employer Code");*/
                                    Rec.TestField(Rec."Mobile Phone No");
                                    Rec.TestField(Rec."Post Code");
                                    Rec.TestField(Rec."Global Dimension 1 Code");
                                    Rec.TestField(Rec."Global Dimension 2 Code");
                                    // Rec.TestField(Rec.County);
                                    Rec.TestField(Rec.Nationality);
                                    Rec.TestField(Rec."Mobile Phone No"); /*TESTFIELD("Recruited By");*/ /*TESTFIELD("Electrol Zone");*/
                                    Rec.TestField(Rec.Salutation);
                                    Rec.TestField(Rec."Member Category");
                                    /*TESTFIELD("Bank Code"); TESTFIELD("Branch Code"); TESTFIELD("Bank Account No.");*/



                                    // if (not Picture.Hasvalue) or (not Signature.Hasvalue) then begin
                                    //     if not Confirm('This Application Does Not Contain a Picture or Signature. Do you wish to Continue?') then begin
                                    //         // TESTFIELD(Picture); TESTFIELD(Signature);
                                    //         exit;
                                    //     end;
                                    // end;
                                    /*
                                    IF  (NOT Picture.HASVALUE) OR (NOT Signature.HASVALUE) THEN BEGIN
                                        IF NOT CONFIRM('This Application Does Not Contain a Signature. Do you wish to Continue?') THEN
                                          BEGIN
                                        TESTFIELD(Picture); TESTFIELD(Signature);
                                        EXIT;
                                            END;
                                            END;

                                      */
                                    if (Rec."ID No." = '') and (Rec."Passport No." = '') and (Rec."P.I.N Number" = '') and (Rec."Birth Certificate No." = '') then
                                        Error(Text003);


                                end;
                        end;
                        //END;
                        if (Rec."Employer Type" = Rec."employer type"::Permanent) or (Rec."Employer Type" = Rec."employer type"::Contract) then begin
                            Rec.TestField(Rec."Employer Code");
                            Rec.TestField(Rec."Employer Name");
                        end;

                        if (Rec."Employer Type" = Rec."employer type"::"Self-employed") then begin
                            Rec.TestField(Rec."Self-employed Nature"); //TESTFIELD("Business Location"); TESTFIELD("Type of Farming");
                        end;

                        if (Rec."Employer Type" = Rec."employer type"::Casual) then Rec.TestField(Rec."Self-employed Nature");

                        NextofKINApplication.Reset;
                        NextofKINApplication.SetRange("Account No", Rec."No.");
                        if not NextofKINApplication.FindFirst then begin
                            if not Confirm('You have not captured next of kin details, Do you wish to Continue?') then
                                Error(NextofKinError);
                        end;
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
                action("MEMBER [FILE]")
                {
                    ApplicationArea = All;
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Category5;
                    Visible = false;

                    trigger OnAction()
                    var
                        DMS: Record EDMS;
                    begin

                        DMS.Reset;
                        DMS.SetRange(DMS.Key, DMS.Key::"member App");
                        if DMS.Find('-') then begin
                            Hyperlink(DMS."url path" + Rec."No.");
                        end;
                    end;
                }
                action(AddLibraries)
                {
                    ApplicationArea = All;
                    Image = Add;
                    Promoted = true;
                    PromotedCategory = Category5;


                    trigger OnAction()
                    var
                        CustApprovals: Codeunit "Custom Approvals Codeunit";
                    begin

                        CustomApprovals.Run();
                    end;
                }
                action(Reopen)
                {
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        if not Confirm('Are you sure you want to reopen this application?') then
                            exit;
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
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
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Source := Rec.Source::Navision;
        Rec."Single Party/Multiple/Business" := Rec."single party/multiple/business"::Single;
    end;

    trigger OnOpenPage()
    begin
        StatusControl;
    end;

    var
        GenSetup: Record "General Set-Up";
        ApplicationDateEdit: Boolean;
        FirstNameEdit: Boolean;
        SecondNameEdit: Boolean;
        LastNameEdit: Boolean;
        AddressEdit: Boolean;
        EmployerEdit: Boolean;
        GlobalDim1Edit: Boolean;
        GlobalDim2Edit: Boolean;
        SalesEdit: Boolean;
        DOBEdit: Boolean;
        IDNoEdit: Boolean;
        PassportNoEdit: Boolean;
        StaffNoEdit: Boolean;
        PINNumberEdit: Boolean;
        BirthCertEdit: Boolean;
        GenderEdit: Boolean;
        MaritalstatusEdit: Boolean;
        SegmentEdit: Boolean;
        GroupAccountNoEdit: Boolean;
        EmailEdit: Boolean;
        RespCenterEdit: Boolean;
        PhoneEdit: Boolean;
        RelationshipManager: Boolean;
        MobileNoEdit: Boolean;
        PostCodeEdit: Boolean;
        ElectrolZoneEdit: Boolean;
        AreaServiceCenterEdit: Boolean;
        CityEdit: Boolean;
        MemberCategoryEdit: Boolean;
        NationalityEdit: Boolean;
        CountyEdit: Boolean;
        Text001: label 'Date of Birth cannot be greater than today.';
        Text002: label 'This applicant is below the mininmum membership age of %1.';
        BankEdit: Boolean;
        BranchEdit: Boolean;
        ApplicationDocumentEdit: Boolean;
        BankAccountNoEdit: Boolean;
        NextofKINApplication: Record "Next of KIN Application";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Text003: label 'You must provide either ID Number, Passport No., P.I.N Number or Birth Cerificate No.';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        Pics: Record "Member Application";
        Cnt: Record "Segment/County/Dividend/Signat";
        [InDataSet]
        AgentControlVisible: Boolean;
        selfvisible: Boolean;
    //TODO  IPRS2: Codeunit IPRS2


    procedure StatusControl()
    begin
        case Rec.Status of
            Rec.Status::Open:
                begin
                    ApplicationDateEdit := true;
                    FirstNameEdit := true;
                    SecondNameEdit := true;
                    LastNameEdit := true;
                    DOBEdit := true;
                    IDNoEdit := true;
                    PassportNoEdit := true;
                    PINNumberEdit := true;
                    BirthCertEdit := true;
                    StaffNoEdit := true;
                    GenderEdit := true;
                    MaritalstatusEdit := true;
                    SegmentEdit := true;
                    RespCenterEdit := true;
                    GroupAccountNoEdit := true;
                    MemberCategoryEdit := true;
                    ElectrolZoneEdit := true;
                    AreaServiceCenterEdit := true;

                    PhoneEdit := true;
                    MobileNoEdit := true;
                    EmailEdit := true;
                    AddressEdit := true;
                    PostCodeEdit := true;
                    CityEdit := false;
                    NationalityEdit := true;
                    CountyEdit := true;
                    RelationshipManager := true;

                    EmployerEdit := true;
                    GlobalDim1Edit := true;
                    GlobalDim2Edit := true;
                    SalesEdit := true;

                    BankEdit := true;
                    BranchEdit := true;
                    BankAccountNoEdit := true;

                end;

            Rec.Status::Pending, Rec.Status::Approved, Rec.Status::Rejected, Rec.Status::Created:
                begin
                    ApplicationDateEdit := false;
                    FirstNameEdit := false;
                    SecondNameEdit := false;
                    LastNameEdit := false;
                    DOBEdit := false;
                    IDNoEdit := false;
                    PassportNoEdit := false;
                    PINNumberEdit := false;
                    BirthCertEdit := false;
                    StaffNoEdit := false;
                    GenderEdit := false;
                    MaritalstatusEdit := false;
                    SegmentEdit := false;
                    RespCenterEdit := false;
                    GroupAccountNoEdit := false;
                    MemberCategoryEdit := false;
                    ElectrolZoneEdit := false;
                    AreaServiceCenterEdit := false;

                    PhoneEdit := false;
                    MobileNoEdit := false;
                    EmailEdit := false;
                    AddressEdit := false;
                    PostCodeEdit := false;
                    CityEdit := false;
                    NationalityEdit := false;
                    CountyEdit := false;
                    RelationshipManager := false;

                    EmployerEdit := false;
                    GlobalDim1Edit := false;
                    GlobalDim2Edit := false;
                    SalesEdit := false;

                    BankEdit := false;
                    BranchEdit := false;
                    BankAccountNoEdit := false;
                end;

        end;
        selfvisible := false;
        if rec."Employer Type" = rec."Employer Type"::"Self-employed" then
            selfvisible := true;
        AgentControlVisible := false;
        if Rec.Source = Rec.Source::Agency then
            AgentControlVisible := true;
    end;

    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

