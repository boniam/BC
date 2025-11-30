#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532231 "Member Single"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Information, ,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = Members;

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = true;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Old Member No."; Rec."Old Member No.")
                {
                    ApplicationArea = All;
                }
                field("Account Category"; Rec."Account Category")
                {
                    ApplicationArea = All;
                }
                field(Salutation; Rec.Salutation)
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Tax Exempted"; Rec."Tax Exempted")
                {
                    ApplicationArea = All;
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                    Caption = 'ID Number';
                    Visible = GroupAccout;
                }
                field("Finger Print Registered"; Rec."Finger Print Registered")
                {
                    ApplicationArea = All;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                }
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    ApplicationArea = All;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    Caption = 'Date Of birth';
                    Editable = true;
                    Visible = true;
                }
                field("Birth Certificate No."; Rec."Birth Certificate No.")
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    ValuesAllowed = Male, Female;
                    Visible = txtGenderVisible;
                }
                field(txtMarital; Rec."Marital Status")
                {
                    ApplicationArea = All;
                    Caption = 'Marital Status';
                }
                field("Read/Write"; Rec."Read/Write")
                {
                    ApplicationArea = All;
                }
                field("Member Segment"; Rec."Member Segment")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    Visible = GroupAccout;

                    trigger OnValidate()
                    begin
                        Rec.TestField(Rec."Employer Code");
                    end;
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                }
                field("Terms of Employment"; Rec."Terms of Employment")
                {
                    ApplicationArea = All;
                }
                field(Classification; Rec.Classification)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        /*StatusPermissions.RESET;
                        StatusPermissions.SETRANGE(StatusPermissions."User ID",USERID);
                        StatusPermissions.SETRANGE(StatusPermissions."Function",StatusPermissions."Function"::"9");
                        IF StatusPermissions.FIND('-') = FALSE THEN
                        ERROR('You do not have permissions to change the account status.');*/

                    end;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                    Caption = 'Member Class';
                }
                field("Area Service Center"; Rec."Area Service Center")
                {
                    ApplicationArea = All;
                    Caption = 'Section';
                }
                field("Status Change Statistics"; Rec."Status Change Statistics")
                {
                    ApplicationArea = All;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Communication ")
            {
                field(Nationality; Rec.Nationality)
                {
                    ApplicationArea = All;
                }
                field("Nearest Land Mark"; Rec."Nearest Land Mark")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Caption = 'Post Code/City';
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Current Address"; Rec."Current Address")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Home Address"; Rec."Home Address")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No.';
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                }
                field("MPESA Mobile No"; Rec."MPESA Mobile No")
                {
                    ApplicationArea = All;
                    Caption = 'Mobile Money No.';
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                }
            }
            group("Group Account.")
            {
                Visible = GroupDetails;
                field("Group Type"; Rec."Group Type")
                {
                    ApplicationArea = All;
                }
                field("Group Account No."; Rec."Group Account No.")
                {
                    ApplicationArea = All;
                }
                field("Group Account"; Rec."Group Account")
                {
                    ApplicationArea = All;
                }
                field("Company Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Date of Business Reg."; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                }
                field("Business/Group Location."; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                }
                field("Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                }
                field("Single Party/Multiple"; Rec."Single Party/Multiple")
                {
                    ApplicationArea = All;
                }
            }
            group("Other Information")
            {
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
                    Visible = false;
                }
                field("Factory Name"; Rec."Factory Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Electrol Zone"; Rec."Electrol Zone")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Electrol Zone Descr."; Rec."Electrol Zone Descr.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Unit; Rec.Unit)
                {
                    ApplicationArea = All;
                }
                field(Acreage; Rec.Acreage)
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Relationship Manager"; Rec."Relationship Manager")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                }
                field("Recruited By Name"; Rec."Recruited By Name")
                {
                    ApplicationArea = All;
                }
                field(Hide; Rec.Hide)
                {
                    ApplicationArea = All;
                }
            }
            group("Business Details")
            {
                Editable = false;
                field("Type of Business"; Rec."Type of Business")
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
            }
            group("Bank Details")
            {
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
            group("Employement Details")
            {
                field("Employer Type"; Rec."Employer Type")
                {
                    ApplicationArea = All;
                }
                field("Self-employed Nature"; Rec."Self-employed Nature")
                {
                    ApplicationArea = All;
                    Caption = 'Employement Nature';
                }
                field("Type of Farming"; Rec."Type of Farming")
                {
                    ApplicationArea = All;
                }
                field("Account Amount"; Rec."Account Amount")
                {
                    ApplicationArea = All;
                }
                field("Business Location"; Rec."Business Location")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            separator(Action28)
            {
            }
            action("Next of KIN")
            {
                ApplicationArea = All;
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Next of KIN";
                RunPageLink = "Account No" = field("No."),
                              Type = filter("Next of Kin" | Spouse | "Benevolent Beneficiary");
            }
            separator(Action58)
            {
            }
            action("Member Authorizations")
            {
                ApplicationArea = All;
                Image = Zones;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Authorisation List";
                RunPageLink = "Account No" = field("No.");
            }
            action("Family Member")
            {
                ApplicationArea = All;
                Caption = 'Sinkfund Members';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Family Member";
                RunPageLink = "Account No" = field("No.");
                Visible = false;
            }
            separator(Action31)
            {
            }
            action("Picture & Signature")
            {
                ApplicationArea = All;
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Picture & Signature";
                RunPageLink = "Member No" = field("No.");
            }
            separator(Action41)
            {
            }
            action("Member Document")
            {
                ApplicationArea = All;
                Image = Allocations;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Documents";
                RunPageLink = "Reference No." = field("No.");
            }
            separator(Action78)
            {
            }
            action("Account Association")
            {
                ApplicationArea = All;
                Image = Vendor;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    AccountAssociations.Reset;
                    if AccountAssociations.FindLast then
                        AccountAssociations.EntyNo := EntryNo + 1;

                    AccountSignatories.Reset;
                    AccountSignatories.SetRange("ID Number", Rec."ID No.");
                    if AccountSignatories.Find('-') then begin
                        repeat

                            AccountAssociations.Reset;
                            AccountAssociations.SetRange("Account No.", AccountSignatories."Account No");
                            if not AccountAssociations.Find('-') then begin
                                AccountAssociations.Init;
                                AccountAssociations.EntyNo := EntryNo;
                                AccountAssociations."Member No." := Rec."No.";

                                AccountAssociations.Type := AccountSignatories.Type;
                                AccountAssociations."ID No." := Rec."ID No.";
                                AccountAssociations.Description := 'Signatory';
                                AccountAssociations."Account No." := AccountSignatories."Account No";
                                if CustMembr.Get(AccountSignatories."Account No") then
                                    AccountAssociations."Account Name" := CustMembr.Name;
                                AccountAssociations.Insert;
                            end else begin
                                AccountAssociations.EntyNo := EntryNo;
                                AccountAssociations."Member No." := Rec."No.";

                                AccountAssociations.Type := AccountSignatories.Type;
                                AccountAssociations."ID No." := Rec."ID No.";
                                AccountAssociations.Description := 'Signatory';
                                AccountAssociations."Account No." := AccountSignatories."Account No";
                                if CustMembr.Get(AccountSignatories."Account No") then
                                    AccountAssociations."Account Name" := CustMembr.Name;
                                AccountAssociations.Modify;
                            end;
                        until AccountSignatories.Next = 0;
                    end;

                    AccountAssociations.Reset;
                    AccountAssociations.SetRange("Member No.", Rec."No.");
                    if AccountAssociations.Find('-') then
                        Page.Run(52018645, AccountAssociations);
                end;
            }
            separator(Action89)
            {
            }
            action("Social Listening Sites")
            {
                ApplicationArea = All;
                Image = Alerts;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Social Listening Sites";
                RunPageLink = "Account No." = field("No.");
                Visible = false;
            }
            separator(Action74)
            {
            }
            action("Member Collaterals")
            {
                ApplicationArea = All;
                Image = AvailableToPromise;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Member Collaterals";
                RunPageLink = "Member No" = field("No.");
                Visible = false;
            }
            separator(Action77)
            {
            }
            action("Check Off Advice")
            {
                ApplicationArea = All;
                Image = Agreement;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Checkoff Advice";
                RunPageLink = "Member No." = field("No.");
            }
            separator(Action87)
            {
            }
            action("Checkoff Advice Variance")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Report "Checkoff Advice Variance";
                Visible = false;
            }
            separator(Action92)
            {
            }
            action("Promise Topay")
            {
                ApplicationArea = All;
                Image = PaymentDays;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Promise Topay";
                RunPageLink = "No." = field("No.");
                Visible = false;
            }
            separator(Action90)
            {
            }
            action("Dividend Instructions")
            {
                ApplicationArea = All;
                Image = InsertAccount;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Dividend Instructions - Member";
                RunPageLink = "Member No." = field("No.");
            }
            separator(Action70)
            {
            }
            action(FingerPrints)
            {
                ApplicationArea = All;
                Caption = 'FingerPrints';
                Image = Filed;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec."FingerPrint Verified" := false;
                    Rec.Modify;

                    FingerprintProcessingFn.RunInputFingerPrintsII(Rec."No.", Rec.Name, Rec."ID No.");
                end;
            }
            action(VerifyPrints)
            {
                ApplicationArea = All;
                Caption = 'VerifyPrints';
                Image = ValidateEmailLoggingSetup;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MyGuid: Guid;
                begin
                    Rec.SystemGeneratedGuid := CreateGuid;
                    Rec.Modify;

                    Rec."FingerPrint Verified" := false;
                    Rec."FingerPrint Verified" := (FingerprintProcessingFn.VerifyFingerPrintsII(Rec."No.", Rec.Name, Rec."ID No.", Rec.SystemGeneratedGuid));
                    Rec.Modify;
                end;
            }
            separator(Action69)
            {
            }
            action("Member Statistics")
            {
                ApplicationArea = All;
                Image = StatisticsGroup;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Statistics";
                RunPageLink = "No." = field("No.");

                trigger OnAction()
                begin
                    if UserSetup.Get(UserId) then begin
                        // MESSAGE('st');
                        if UserSetup."View Savings Statement" = false then Error('You do not have permissions to view this account information.');
                        if Rec.Hide = true then begin
                            if UserSetup.Get(UserId) then begin
                                if UserSetup."Show Hidden" = false then
                                    Error('You do not have permissions to view this account information.');
                            end;
                        end;
                    end;
                end;
            }
        }
        area(reporting)
        {
            action(Statement)
            {
                ApplicationArea = All;
                Image = Customer;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."No.");
                    if CustMembr.Find('-') then
                        Report.Run(39004247, true, false, CustMembr);
                end;
            }
            action("Loan Statement")
            {
                ApplicationArea = All;
                Image = CreditCardLog;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."No.");
                    if CustMembr.Find('-') then
                    
                        Report.Run(39004290, true, false, CustMembr);
                end;
            }
            separator(Action66)
            {
            }
            action("Dividend Deduction")
            {
                ApplicationArea = All;
                Image = Database;
                Promoted = true;
                PromotedCategory = "Report";
                //RunObject= page "Workflow Step Instances"
                RunObject = Page "Dividend Posting Buffer";
                RunPageLink = "Member No." = field("No.");
            }
            separator(Action25)
            {
            }
            action("E-Mail Statement")
            {
                ApplicationArea = All;
                Caption = 'E-Mail Statement';
                Image = Email;
                Promoted = true;
                PromotedCategory = Category5;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    /*CustMembr := Rec;
                    CurrPage.SETSELECTIONFILTER(CustMembr);
                    CustMembr.EmailRecords(TRUE);*/
                    if not Confirm('Are you sure you want to email member statement?') then exit;
                    Rec.TestField(Rec."E-Mail");
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."No.");
                    if CustMembr.Find('-') then
                        Report.Run(39004387, true, false, CustMembr);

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
                    DMS.SetRange(DMS.Key, DMS.Key::"Member File");
                    if DMS.Find('-') then begin
                        Hyperlink(DMS."url path" + Rec."No.");
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //*
        lblIDVisible := true;
        lblDOBVisible := true;
        lblRegNoVisible := false;
        lblRegDateVisible := false;
        lblGenderVisible := true;
        txtGenderVisible := true;
        lblMaritalVisible := true;
        txtMaritalVisible := true;

        if Rec."Account Category" <> Rec."account category"::Member then begin
            lblIDVisible := false;
            lblDOBVisible := false;
            lblRegNoVisible := true;
            lblRegDateVisible := true;
            lblGenderVisible := false;
            txtGenderVisible := false;
            lblMaritalVisible := false;
            txtMaritalVisible := false;
        end;

        if Rec."Global Dimension 1 Code" <> 'MICRO' then begin
            GroupDetailsVisible := false;
            txtMaritalVisible := false;
        end else begin
            GroupDetailsVisible := true;
        end;
    end;

    trigger OnInit()
    begin
        //*
        txtMaritalVisible := true;
        lblMaritalVisible := true;
        txtGenderVisible := true;
        lblGenderVisible := true;
        lblRegDateVisible := true;
        lblRegNoVisible := true;
        lblDOBVisible := true;
        lblIDVisible := true;
    end;

    trigger OnOpenPage()
    begin
        //*

        if Rec.Hide = true then begin
            if UserSetup.Get(UserId) then begin
                if UserSetup."Show Hidden" = false then
                    Error('You do not have permissions to view this account information.');
            end;
        end;
        GroupControls;
        //MK
        CustMembr.Reset;
        CustMembr.SetRange(CustMembr."No.", Rec."No.");
        CustMembr.SetFilter(CustMembr."Payroll/Staff No./Farm No.", '%1', '*MM');
        if CustMembr.Find('-') then begin
            if UserSetup.Get(UserId) then begin
                if UserSetup."Staff/Farm No" <> Rec."Payroll/Staff No./Farm No." then
                    if UserSetup."Allow Viewing of SavingsAccts" = false then
                        Error('You do not have permissions to view this account information.!')
            end else
                CurrPage.Editable := true;
        end;

        if UserSetup.Get(UserId) then begin
            if UserSetup."Allow Viewing of SavingsAccts" = true then
                CurrPage.Editable := true;
        end;




        // //MKEND
    end;

    var
        [InDataSet]
        lblIDVisible: Boolean;
        [InDataSet]
        lblDOBVisible: Boolean;
        [InDataSet]
        lblRegNoVisible: Boolean;
        [InDataSet]
        lblRegDateVisible: Boolean;
        [InDataSet]
        lblGenderVisible: Boolean;
        [InDataSet]
        txtGenderVisible: Boolean;
        [InDataSet]
        lblMaritalVisible: Boolean;
        [InDataSet]
        txtMaritalVisible: Boolean;
        AccNo: Code[20];
        GenledSetup: Record "General Set-Up";
        GroupAccout: Boolean;
        GroupDetails: Boolean;
        GroupDetailsVisible: Boolean;
        CustMembr: Record Members;
        FingerprintProcessingFn: Codeunit "Fingerprint Processing Fn";
        UserSetup: Record "User Setup";
        AccountSignatories: Record "Account Signatories";
        Customer: Record Customer;
        Vendor: Record Vendor;
        AccountAssociations: Record "Account Associations";
        EntryNo: Integer;

    local procedure GroupControls()
    begin
        if Rec."Group Type" <> Rec."group type"::" " then begin
            GroupAccout := false;
            GroupDetails := true;
        end else begin
            GroupAccout := true;
            GroupDetails := false;
        end;
    end;
}

