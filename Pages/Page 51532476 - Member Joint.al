page 51532957 "Member Joint"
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
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Registration Date"; Rec."Registration Date")
                {
                    Caption = 'Membership Date';
                    ApplicationArea = All;
                }
                field("Single Party/Multiple/Business"; Rec."Single Party/Multiple")
                {
                    Visible = false;
                    ApplicationArea = All;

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
                // field("Member Station"; Rec."Member Station")
                // {
                //     ApplicationArea = All;
                //     ShowMandatory = true;
                // }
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
                // field("Form No."; Rec."Form No.")
                // {
                //     ApplicationArea = All;
                // }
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
            }
            group(Multiple)
            {
                Visible = MultipleEdit;
                field("Customer Type"; Rec."Customer Type")
                {
                    ApplicationArea = All;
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
                    Caption = 'Group Registration No.';
                    ApplicationArea = All;
                }
                field("Date of Group Registration"; Rec."Date of Business Reg.")
                {
                    ApplicationArea = All;
                }
                field("Group Loaction"; Rec."Business/Group Location")
                {
                    ApplicationArea = All;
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
                    Caption = 'Nature of Business';
                    ApplicationArea = All;
                }
                field("Business Registration No."; Rec."Company Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Date of Business Reg."; Rec."Date of Business Reg.")
                {
                    Caption = 'Date of Business Reg.';
                    ApplicationArea = All;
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
                // field("Office Telephone No."; Rec."Alternative Phone No. 1")
                // {
                //     Caption = 'Office Telephone No.';
                //     ApplicationArea = All;
                // }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                field("Current Address"; Rec."Current Address")
                {
                    Caption = 'P.O. BOX';
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    Importance = Promoted;
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    Caption = 'City';
                    ApplicationArea = All;
                }
                field(Nationality; Rec.Nationality)
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                // field(Diocese; Rec.Diocese)
                // {
                //     ApplicationArea = All;
                //     ShowMandatory = true;
                // }
                // field(Parish; Rec.Parish)
                // {
                //     ApplicationArea = All;
                //     ShowMandatory = true;
                // }
                // field(Jumuiya; Rec.Jumuiya)
                // {
                //     ApplicationArea = All;
                //     ShowMandatory = true;
                // }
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
        area(factboxes)
        {
            // part(Control74; "Info Base")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "Member No." = FIELD("No."), Info = field("first name"), "Captured By" = field("Created By");
            // }
            // part(Control80; "Micro Group Statistics")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = "No." = FIELD("No.");
            // }
        }
    }

    actions
    {
        area(creation)
        {
            action("Joint Members")
            {
                Image = Signature;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Joint Members List";
                RunPageLink = "Member No." = FIELD("No.");
            }
            separator(Separator28)
            {
            }
            action("Group Members")
            {
                Image = ExternalDocument;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category5;
                RunObject = Page "Member Single List";
                // RunPageLink = "Group Code" = FIELD("No.");
                Visible = false;
            }
            separator(Separator61)
            {
            }
            action(Beneficiary)
            {
                Image = Relatives;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                // RunObject = Page Beneficiaries;
                // RunPageLink = "Account No" = FIELD("No."),
                //        Type = FILTER("Benevolent Beneficiary");
            }
            separator(Separator81)
            {
            }
            /*
            action("Member Document")
            {
                Image = Allocations;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "PrCasual Payroll Setup";
                RunPageLink = Field6=FIELD("No.");
            } */
            separator(Separator56)
            {
            }
            /*
            action("Social Listening Sites")
            {
                Image = Alerts;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Social Listening Sites";
                RunPageLink = "Account No."=FIELD("No.");
                Visible = false;
            }*/
            separator(Separator64)
            {
            }
            action("Member Collaterals")
            {
                Image = AvailableToPromise;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Process;
                RunObject = Page "Member Collaterals";
                RunPageLink = "Member No" = FIELD("No.");
                Visible = false;
            }
            separator(Separator62)
            {
            }
            action("Dividend Instructions")
            {
                Image = InsertAccount;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Dividend Instructions - Member";
                RunPageLink = "Member No." = FIELD("No.");
            }
            separator(Separator70)
            {
            }
            action(FingerPrints)
            {
                Caption = 'FingerPrints';
                Image = Filed;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec."FingerPrint Verified" := false;
                    Rec.Modify;

                    //FingerprintProcessingFn.RunInputFingerPrints(Rec."No.", Rec.Name, Rec."ID No.");
                end;
            }
            action(VerifyPrints)
            {
                Caption = 'VerifyPrints';
                Image = ValidateEmailLoggingSetup;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    MyGuid: Guid;
                begin
                    Rec.SystemGeneratedGuid := CreateGuid;
                    Rec.Modify;

                    Rec."FingerPrint Verified" := false;
                    // Rec."FingerPrint Verified" := (FingerprintProcessingFn.VerifyFingerPrints(Rec."No.", Rec.Name, Rec."ID No.", Rec.SystemGeneratedGuid));
                    Rec.Modify;
                end;
            }
            separator(Separator51)
            {
            }
            action("Member Statistics")
            {
                Image = StatisticsGroup;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Member Statistics";
                RunPageLink = "No." = FIELD("No.");
            }
        }
        area(reporting)
        {
            action(Statement)
            {
                Image = Customer;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    CustMembr.Reset;
                    CustMembr.SetRange(CustMembr."No.", Rec."No.");
                    if CustMembr.Find('-') then
                        REPORT.Run(51532017, true, false, CustMembr);
                end;
            }
            separator(Separator66)
            {
            }
            action("Dividend Deduction")
            {
                Image = Database;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = "Report";
                RunObject = Page "Dividend Posting Buffer";
                RunPageLink = "Member No." = FIELD("No.");
            }
            separator(Separator25)
            {
            }
            action("E-Mail Statement")
            {
                Caption = '&E-Mail Statement';
                Image = Email;
                ApplicationArea = All;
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
            /*
            action("MEMBER [FILE]")
            {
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
                        HyperLink(DMS."url path" + "No.");
                    end;
                end;
            }
            action("Information Base")
            {
                Caption = 'Debtor Card';
                Image = Info;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Information Base";
                RunPageLink = "Member No." = FIELD("No.");
            }
            */
            action(Picture)
            {
                Image = Picture;
                Promoted = true;
                ApplicationArea = All;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    AccountSignatories.Reset;
                    AccountSignatories.SetRange("Account No", Rec."No.");
                    if AccountSignatories.FindFirst then
                        REPORT.Run(51532080, true, false, AccountSignatories);
                end;
            }
            action("Move To Member Single")
            {
                ApplicationArea = All;
                trigger OnAction()
                begin

                    if Confirm('Are you sure you want to move this Account to Member Single?') then begin
                        Rec."Group Account" := false;
                        Rec.Modify;
                    end;
                end;
            }
            action("Savings Accounts")
            {
                Image = List;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Savings Account List";
                RunPageLink = "Member No." = FIELD("No.");
            }
            action("Picture & Signature")
            {
                Image = Signature;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Picture & Signature";
                RunPageLink = "Member No" = FIELD("No.");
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
        //FingerprintProcessingFn: Codeunit "Fingerprint Processing Fn";
        MultipleEdit: Boolean;
        BusinessEdit: Boolean;
        AccountSignatories: Record "Account Signatories";

    procedure AccoutTypeControl()
    begin
        case Rec."Single Party/Multiple" of
            Rec."Single Party/Multiple"::Multiple:
                begin
                    MultipleEdit := true;
                    BusinessEdit := false;
                end;

            Rec."Single Party/Multiple"::Business:
                begin
                    BusinessEdit := true;
                    MultipleEdit := false;
                end;

        end;
    end;
}

