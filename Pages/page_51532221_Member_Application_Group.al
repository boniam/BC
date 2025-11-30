#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532221 "Member Application Group"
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("CRM Application No."; Rec."CRM Application No.")
                {
                    ApplicationArea = All;
                    Editable = EmployerEdit;
                    Visible = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Caption = 'Membership Date';
                    Editable = ApplicationDateEdit;
                }
                field("Single Party/Multiple/Business"; Rec."Single Party/Multiple/Business")
                {
                    ApplicationArea = All;
                    Caption = 'Multiple/Business';
                    Editable = MemberType;
                    ValuesAllowed = Multiple, Business;

                    trigger OnValidate()
                    begin
                        AccoutTypeControl;
                    end;
                }
                field(Name; Rec."First Name")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    ApplicationArea = All;
                    Editable = PINNumberEdit;
                }
                field("Member Segment"; Rec."Member Segment")
                {
                    ApplicationArea = All;
                    Editable = SegmentEdit;
                    ShowMandatory = true;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                    Editable = MemberCategoryEdit;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Editable = EmailEdit;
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
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        AccoutTypeControl;
                    end;
                }
                field("Marital Status"; Rec."Marital Status")
                {
                    ApplicationArea = All;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                    Editable = FirstNameEdit;
                    ShowMandatory = true;
                }
                field(Gender; Rec.Gender)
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
                    Editable = FirstNameEdit;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        Rec.TestField(Rec."Employer Code");
                    end;
                }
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
                    Editable = EmployerEdit;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                    Caption = 'Recruited By';
                    Editable = SalesEdit;
                }
                field("Electrol Zone"; Rec."Electrol Zone")
                {
                    ApplicationArea = All;
                    Caption = 'Unit';
                    Editable = ElectrolZoneEdit;
                }
                field("Area Service Center"; Rec."Area Service Center")
                {
                    ApplicationArea = All;
                    Caption = 'Sections';
                    Editable = AreaServiceCenterEdit;
                    Visible = false;
                }
                field("Signature Authority/Mandate"; Rec."Signature Authority/Mandate")
                {
                    ApplicationArea = All;
                    OptionCaption = '<,All Of Us Jointly,Any Three to sign,Any Two to Sign,Others(Specify)>';
                }
                field("No of members"; Rec."No of members")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
            }
            group(Multiple)
            {
                Visible = MultipleEdit;
                field("Group Type"; Rec."Group Type")
                {
                    ApplicationArea = All;
                    Editable = GroupTypeEdit;
                }
                field("Nature of Group"; Rec."Nature of Business")
                {
                    ApplicationArea = All;
                    Editable = NatureofGroupEdit;
                }
                field("Group Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                    Caption = 'Group Registration No.';
                    Editable = GroupRegistrationNoEdit;
                }
                field("Date of Group Registration"; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                    Editable = GroupRegistrationDateEdit;
                }
                field("Group Loaction"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                    Caption = 'Group Location';
                    Editable = GroupLocationEdit;
                }
                field("Group Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                    Editable = GroupPlotBuildingStreetEdit;
                }
            }
            group(Business)
            {
                Visible = BusinessEdit;
                field("Type of Business"; Rec."Type of Business")
                {
                    ApplicationArea = All;
                    Editable = GroupTypeEdit;
                }
                field("Ownership Type"; Rec."Ownership Type")
                {
                    ApplicationArea = All;
                    Editable = BusinessOwnershipTypeEdit;
                }
                field("Other Business Type"; Rec."Other Business Type")
                {
                    ApplicationArea = All;
                    Editable = OtherBusinessTypeEdit;
                }
                field("Nature of Business"; Rec."Nature of Business")
                {
                    ApplicationArea = All;
                    Caption = 'Nature of Business';
                    Editable = NatureofGroupEdit;
                }
                field("Business Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                    Editable = GroupRegistrationNoEdit;
                }
                field("Date of Business Reg."; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                    Caption = 'Date of Business Reg.';
                    Editable = GroupRegistrationDateEdit;
                }
                field("Business Location"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                    Editable = GroupLocationEdit;
                }
                field("Business Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                    Editable = GroupPlotBuildingStreetEdit;
                }
            }
            group("Communication Details")
            {
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Editable = PostCodeEdit;
                    Importance = Promoted;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Caption = 'City';
                    Editable = CityEdit;
                }
                field(Nationality; Rec.Nationality)
                {
                    ApplicationArea = All;
                    Editable = NationalityEdit;
                    ShowMandatory = true;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                    Editable = CountyEdit;
                    ShowMandatory = true;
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
                    ShowMandatory = true;
                }
                field("Current Address"; Rec."Current Address")
                {
                    ApplicationArea = All;
                    Caption = 'P.O. BOX';
                    Editable = AddressEdit;
                }
            }
            group("Bank Details")
            {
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
        }
    }

    actions
    {
        area(creation)
        {
            separator(Action44)
            {
            }
            separator(Action85)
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
            separator(Action83)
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
            separator(Action81)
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
            separator(Action69)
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
            separator(Action67)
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
            separator(Action65)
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
            separator(Action8)
            {
            }
            action("Create Member")
            {
                ApplicationArea = All;
                Caption = 'Create Group';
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

                    trigger OnAction()
                    var
                        ApprovalCommentLine: Record "Approval Comment Line";
                    begin
                        ApprovalCommentLine.SetRange("Table ID", 39004246);
                        ApprovalCommentLine.SetRange("Record ID to Approve", Rec.RecordId);
                        Page.Run(Page::"Approval Comments", ApprovalCommentLine);
                    end;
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
                        NoSignatoryError: label 'You cannot proceed without specifying Signatories.';
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."First Name");

                        case Rec."Single Party/Multiple/Business" of
                            Rec."single party/multiple/business"::Multiple:
                                begin
                                    Rec.TestField(Rec."Application Date");
                                    Rec.TestField(Rec."Single Party/Multiple/Business"); /*TESTFIELD("P.I.N Number");*/
                                    Rec.TestField(Rec."Member Segment");
                                    Rec.TestField(Rec."Responsibility Center"); /* TESTFIELD("Employer Code");*/
                                    Rec.TestField(Rec."Global Dimension 1 Code");
                                    Rec.TestField(Rec."Global Dimension 2 Code");
                                    /*TESTFIELD("Recruited By")*/
                                    ; /*TESTFIELD("Electrol Zone");*/

                                    /*TESTFIELD("Group Type");*/
                                    Rec.TestField(Rec."Group Account"); /*TESTFIELD("Nature of Business");*/ /*TESTFIELD("Company Registration No.");*/
                                                                                                             /*TESTFIELD("Date of Business Reg.");*/
                                    Rec.TestField(Rec."Business/Group Location");
                                    Rec.TestField(Rec."Plot/Bldg/Street/Road");

                                    Rec.TestField(Rec."Mobile Phone No");
                                    Rec.TestField(Rec."Current Address");
                                    Rec.TestField(Rec."Post Code");
                                    Rec.TestField(Rec.Nationality);
                                    Rec.TestField(Rec.County);

                                    /*TESTFIELD("Bank Code"); TESTFIELD("Branch Code"); TESTFIELD("Bank Account No.");*/
                                end;

                            Rec."single party/multiple/business"::Business:
                                begin
                                    Rec.TestField(Rec."Application Date");
                                    Rec.TestField(Rec."Single Party/Multiple/Business"); /*TESTFIELD("P.I.N Number");*/
                                    Rec.TestField(Rec."Member Segment");
                                    Rec.TestField(Rec."Responsibility Center");  /*TESTFIELD("Employer Code")*/
                                    ;
                                    Rec.TestField(Rec."Global Dimension 1 Code");
                                    Rec.TestField(Rec."Global Dimension 2 Code");
                                    /*TESTFIELD("Recruited By")*/
                                    ; /*TESTFIELD("Electrol Zone");*/

                                    Rec.TestField(Rec."Type of Business");
                                    Rec.TestField(Rec."Group Account"); /*TESTFIELD("Nature of Business");*/
                                    Rec.TestField(Rec."Company Registration No.");
                                    Rec.TestField(Rec."Date of Business Reg.");
                                    Rec.TestField(Rec."Business/Group Location");
                                    Rec.TestField(Rec."Plot/Bldg/Street/Road");
                                    Rec.TestField(Rec."Ownership Type");
                                    Rec.TestField(Rec."Other Business Type");

                                    Rec.TestField(Rec."Mobile Phone No");
                                    Rec.TestField(Rec."Current Address");
                                    Rec.TestField(Rec."Post Code");
                                    Rec.TestField(Rec.Nationality);
                                    Rec.TestField(Rec.County);

                                    /*TESTFIELD("Bank Code"); TESTFIELD("Branch Code"); TESTFIELD("Bank Account No.");*/
                                end;
                        end;

                        SignatoriesApplication.Reset;
                        SignatoriesApplication.SetRange(SignatoriesApplication."Account No", Rec."No.");
                        if not SignatoriesApplication.Find('-') then begin
                            repeat
                                Error(NoSignatoryError);
                            until SignatoriesApplication.Next = 0;
                        end;
                        /*
                        SignatoriesApplication.RESET;
                        SignatoriesApplication.SETRANGE(SignatoriesApplication."Account No","No.");
                        IF SignatoriesApplication.FIND('-') THEN BEGIN
                         REPEAT
                          SignatoriesApplication.TESTFIELD(SignatoriesApplication.Names); SignatoriesApplication.TESTFIELD(SignatoriesApplication."Date Of Birth");
                          SignatoriesApplication.CALCFIELDS(SignatoriesApplication.Picture,SignatoriesApplication.Signature);
                          IF SignatoriesApplication."Must Sign" THEN
                          SignatoriesApplication.TESTFIELD(SignatoriesApplication.Picture); SignatoriesApplication.TESTFIELD(SignatoriesApplication.Signature);
                         UNTIL SignatoriesApplication.NEXT=0;
                        END;
                        */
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
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        AccoutTypeControl;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Source := Rec.Source::Navision;
        Rec."Group Account" := true;
    end;

    trigger OnOpenPage()
    begin
        AccoutTypeControl;
    end;

    var
        GenSetup: Record "General Set-Up";
        Text001: label 'Date of Birth cannot be greater than today.';
        Text002: label 'This applicant is below the mininmum membership age of %1.';
        MultipleEdit: Boolean;
        BusinessEdit: Boolean;
        ApplicationDateEdit: Boolean;
        MemberType: Boolean;
        FirstNameEdit: Boolean;
        AddressEdit: Boolean;
        EmployerEdit: Boolean;
        GlobalDim1Edit: Boolean;
        GlobalDim2Edit: Boolean;
        SalesEdit: Boolean;
        PINNumberEdit: Boolean;
        SegmentEdit: Boolean;
        MemberCategoryEdit: Boolean;
        GroupTypeEdit: Boolean;
        NatureofGroupEdit: Boolean;
        GroupRegistrationNoEdit: Boolean;
        GroupRegistrationDateEdit: Boolean;
        GroupLocationEdit: Boolean;
        GroupPlotBuildingStreetEdit: Boolean;
        BusinessOwnershipTypeEdit: Boolean;
        OtherBusinessTypeEdit: Boolean;
        RelationshipManager: Boolean;
        EmailEdit: Boolean;
        ElectrolZoneEdit: Boolean;
        AreaServiceCenterEdit: Boolean;
        RespCenterEdit: Boolean;
        PhoneEdit: Boolean;
        MobileNoEdit: Boolean;
        PostCodeEdit: Boolean;
        CityEdit: Boolean;
        NationalityEdit: Boolean;
        CountyEdit: Boolean;
        BankEdit: Boolean;
        BranchEdit: Boolean;
        BankAccountNoEdit: Boolean;
        SignatoriesApplication: Record "Signatory Application";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Text003: label 'You must provide either ID Number, Passport No., P.I.N Number or Birth Cerificate No.';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;


    procedure AccoutTypeControl()
    begin
        case Rec."Single Party/Multiple/Business" of
            Rec."single party/multiple/business"::Multiple:
                begin
                    MultipleEdit := true;
                    BusinessEdit := false;
                end;

            Rec."single party/multiple/business"::Business:
                begin
                    BusinessEdit := true;
                    MultipleEdit := false;
                end;

        end;

        StatusControl;
    end;


    procedure StatusControl()
    begin
        case Rec.Status of
            Rec.Status::Open:
                begin
                    ApplicationDateEdit := true;
                    MemberType := true;
                    FirstNameEdit := true;
                    PINNumberEdit := true;
                    SegmentEdit := true;
                    RespCenterEdit := true;
                    EmployerEdit := true;
                    GlobalDim1Edit := true;
                    GlobalDim2Edit := true;
                    SalesEdit := true;
                    MemberCategoryEdit := true;

                    GroupTypeEdit := true;
                    NatureofGroupEdit := true;
                    GroupRegistrationNoEdit := true;
                    GroupRegistrationDateEdit := true;
                    GroupLocationEdit := true;
                    GroupPlotBuildingStreetEdit := true;
                    BusinessOwnershipTypeEdit := true;
                    OtherBusinessTypeEdit := true;

                    PhoneEdit := true;
                    MobileNoEdit := true;
                    EmailEdit := true;
                    AddressEdit := true;
                    PostCodeEdit := true;
                    CityEdit := false;
                    NationalityEdit := true;
                    CountyEdit := true;
                    RelationshipManager := true;
                    ElectrolZoneEdit := true;
                    AreaServiceCenterEdit := true;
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
                    MemberType := false;
                    FirstNameEdit := false;
                    PINNumberEdit := false;
                    SegmentEdit := false;
                    RespCenterEdit := false;
                    EmployerEdit := false;
                    GlobalDim1Edit := false;
                    GlobalDim2Edit := false;
                    SalesEdit := false;
                    MemberCategoryEdit := false;

                    GroupTypeEdit := false;
                    NatureofGroupEdit := false;
                    GroupRegistrationNoEdit := false;
                    GroupRegistrationDateEdit := false;
                    GroupLocationEdit := false;
                    GroupPlotBuildingStreetEdit := false;
                    BusinessOwnershipTypeEdit := false;
                    OtherBusinessTypeEdit := false;

                    PhoneEdit := false;
                    MobileNoEdit := false;
                    EmailEdit := false;
                    AddressEdit := false;
                    PostCodeEdit := false;
                    CityEdit := false;
                    NationalityEdit := false;
                    CountyEdit := false;
                    RelationshipManager := false;
                    ElectrolZoneEdit := false;
                    AreaServiceCenterEdit := false;

                    EmployerEdit := false;
                    GlobalDim1Edit := false;
                    GlobalDim2Edit := false;
                    SalesEdit := false;

                    BankEdit := false;
                    BranchEdit := false;
                    BankAccountNoEdit := false;
                end;

        end;
    end;


    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

