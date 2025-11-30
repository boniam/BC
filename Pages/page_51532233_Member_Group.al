#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532233 "Member Group"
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                    Caption = 'Membership Date';
                }
                field("Single Party/Multiple/Business"; Rec."Single Party/Multiple")
                {
                    ApplicationArea = All;
                    Visible = false;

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
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    ApplicationArea = All;
                }
                field("Member Segment"; Rec."Member Segment")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        AccoutTypeControl;
                    end;
                }
                field(Classification; Rec.Classification)
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                }
                field("Status Change Statistics"; Rec."Status Change Statistics")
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
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                    Caption = 'Recruited By';
                }
                field("No Group Members"; Rec."No Group Members")
                {
                    ApplicationArea = All;
                }
            }
            group(Multiple)
            {
                Visible = MultipleEdit;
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
                    Caption = 'Group Registration No.';
                }
                field("Date of Group Registration"; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                }
                field("Group Loaction"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                    Caption = 'Group Location';
                }
                field("Group Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                }
            }
            group(Business)
            {
                Visible = BusinessEdit;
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
                    Caption = 'Nature of Business';
                }
                field("Business Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Date of Business Reg."; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                    Caption = 'Date of Business Reg.';
                }
                field("Business Location"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
                }
                field("Business Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                {
                    ApplicationArea = All;
                }
            }
            group("Communication Details")
            {
                field("Office Telephone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No.';
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Current Address"; Rec."Current Address")
                {
                    ApplicationArea = All;
                    Caption = 'P.O. BOX';
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                    Caption = 'City';
                }
                field(Nationality; Rec.Nationality)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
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
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Signatories)
            {
                ApplicationArea = All;
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Signatories List";
                RunPageLink = "Account No" = field("No.");
            }
            separator(Action28)
            {
            }
            action("Group Members")
            {
                ApplicationArea = All;
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Page "Member Single List";
                RunPageLink = "Group Account No." = field("No.");
            }
            separator(Action61)
            {
            }
            action("Member Document")
            {
                ApplicationArea = All;
                Image = Allocations;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "PrCasual Payroll Setup";
                //TODO  RunPageLink = Field6 = field("No.");
            }
            separator(Action56)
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
            separator(Action64)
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
            separator(Action62)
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
            separator(Action51)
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
            separator(Action66)
            {
            }
            action("Dividend Deduction")
            {
                ApplicationArea = All;
                Image = Database;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "Dividend Posting Buffer";
                RunPageLink = "Member No." = field("No.");
            }
            separator(Action25)
            {
            }
            action("E-Mail Statement")
            {
                ApplicationArea = All;
                Caption = '&E-Mail Statement';
                Image = Email;
                Promoted = true;
                PromotedCategory = Category5;

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                begin
                    CustMembr := Rec;
                    CurrPage.SetSelectionFilter(CustMembr);
                    CustMembr.EmailRecords(true);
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

    trigger OnAfterGetCurrRecord()
    begin
        AccoutTypeControl;
    end;

    trigger OnOpenPage()
    begin
        AccoutTypeControl;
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
        MultipleEdit: Boolean;
        BusinessEdit: Boolean;


    procedure AccoutTypeControl()
    begin
        case Rec."Single Party/Multiple" of
            Rec."single party/multiple"::Multiple:
                begin
                    MultipleEdit := true;
                    BusinessEdit := false;
                end;

            Rec."single party/multiple"::Business:
                begin
                    BusinessEdit := true;
                    MultipleEdit := false;
                end;

        end;
    end;
}

