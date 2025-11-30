page 51532955 "Member Application Joint"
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
                    Editable = false;
                    ApplicationArea = All;
                }
                field("CRM Application No."; Rec."CRM Application No.")
                {
                    Editable = EmployerEdit;
                    Visible = false;
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Caption = 'Membership Date';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Group/Business"; Rec."Single Party/Multiple/Business")
                {
                    Editable = MemberType;
                    //  ValuesAllowed = Group, Business;
                    Visible = false;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        AccoutTypeControl;
                    end;
                }
                field(Name; Rec."First Name")
                {
                    Caption = 'Account Name';
                    Editable = FirstNameEdit;
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                field("Second Name"; Rec."Second Name")
                {
                    Editable = FirstNameEdit;
                    Visible = false;
                    ApplicationArea = All;
                }
                // field("Other Names"; Rec."Other Names")
                // {
                //     Editable = FirstNameEdit;
                //     Visible = false;
                //     ApplicationArea = All;
                // }
                field("P.I.N Number"; Rec."P.I.N Number")
                {
                    Editable = PINNumberEdit;
                    ApplicationArea = All;
                }
                field(Type; Rec."Type")
                {
                    Editable = EmailEdit;
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        AccoutTypeControl;
                    end;
                }
                field("ID No."; Rec."ID No.")
                {
                    Editable = FirstNameEdit;
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Visible = false;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    Editable = EmployerEdit;
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Visible = false;
                }
                field("Employer Name"; Rec."Employer Name")
                {
                    Editable = false;
                    ApplicationArea = All;
                    Visible = false;
                }
                // field("Payroll/Staff No."; Rec."Payroll/Staff No.")
                // {
                //     Editable = FirstNameEdit;
                //     ApplicationArea = All;
                //     ShowMandatory = true;
                //     Visible = false;

                //     trigger OnValidate()
                //     begin
                //         Rec.TestField("Employer Code");
                //     end;
                // }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Recruited by Type"; Rec."Recruited by Type")
                {
                    Editable = EmployerEdit;
                    ApplicationArea = All;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    Caption = 'Recruited By';
                    ApplicationArea = All;
                    Editable = SalesEdit;
                }
                // field("Society Code"; Rec."Society Code")
                // {
                //     Editable = MembersegmentEdit;
                //     ApplicationArea = All;
                // }
                // field("Society No."; REc."Society No.")
                // {
                //     Editable = MembersegmentEdit;
                //     ApplicationArea = All;
                // }
                // field("Electoral Zone"; Rec."Electoral Zone")
                // {
                //     Editable = MembersegmentEdit;
                //     ApplicationArea = All;
                //     Visible = false;
                // }
                field("Electrol Zone Descr."; REc."Electrol Zone Descr.")
                {
                    ShowMandatory = true;
                    ApplicationArea = All;
                    Visible = false;
                }
                //     field("Area Service Center"; Rec."Area Service Center")
                //     {
                //         Editable = AreaServiceCenterEdit;
                //         Visible = false;
                //         ApplicationArea = All;
                //     }
                //     field("Signing Instructions"; Rec."Signing Instructions")
                //     {
                //         ValuesAllowed = "Any One", All;
                //         ApplicationArea = All;
                //     }
                // }
                group(Multiple)
                {
                    Visible = false;
                    field("Group Type"; Rec."Group Type")
                    {
                        Editable = GroupTypeEdit;
                        ApplicationArea = All;
                    }
                    field("Nature of Group"; Rec."Nature of Business")
                    {
                        Editable = NatureofGroupEdit;
                        ShowMandatory = true;
                        ApplicationArea = All;
                    }
                    field("Number Of Mmembers"; Rec."Number Of Mmembers")
                    {
                        Caption = 'Number Of Members';
                        ApplicationArea = All;
                    }
                    field("Group Registration No."; Rec."Company Registration No.")
                    {
                        Caption = 'Group Registration No.';
                        Editable = GroupRegistrationNoEdit;
                        ApplicationArea = All;
                    }
                    field("Date of Group Registration"; Rec."Date of Business Reg.")
                    {
                        Editable = GroupRegistrationDateEdit;
                        ApplicationArea = All;
                    }
                    field("Group Loaction"; Rec."Business/Group Location")
                    {
                        Editable = GroupLocationEdit;
                        ApplicationArea = All;
                    }
                    field("Group Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                    {
                        Editable = GroupPlotBuildingStreetEdit;
                        ApplicationArea = All;
                    }
                    // field("Meeting Days"; Rec."Meeting Days")
                    // {
                    //     Editable = PhoneEdit;
                    //     ApplicationArea = All;
                    // }
                    // field("Meeting Time"; Rec."Meeting Time")
                    // {
                    //     Editable = PhoneEdit;
                    //     ApplicationArea = All;
                    // }
                    //     field("Meeting Venue"; Rec."Meeting Venue")
                    //     {
                    //         Editable = PhoneEdit;
                    //         ApplicationArea = All;
                    //     }
                    // }
                    group(Business)
                    {
                        Visible = false;
                        field("Type of Business"; Rec."Type of Business")
                        {
                            Editable = GroupTypeEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        field("Ownership Type"; Rec."Ownership Type")
                        {
                            Editable = BusinessOwnershipTypeEdit;
                            ShowMandatory = false;
                            ApplicationArea = All;
                        }
                        field("Other Business Type"; Rec."Other Business Type")
                        {
                            Editable = OtherBusinessTypeEdit;
                            ApplicationArea = All;
                        }
                        field("Nature of Business"; Rec."Nature of Business")
                        {
                            Caption = 'Nature of Business';
                            Editable = NatureofGroupEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        field("Business Registration No."; Rec."Company Registration No.")
                        {
                            Editable = GroupRegistrationNoEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        field("Date of Business Reg."; Rec."Date of Business Reg.")
                        {
                            Caption = 'Date of Business Reg.';
                            Editable = GroupRegistrationDateEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        field("Business Location"; Rec."Business/Group Location")
                        {
                            Editable = GroupLocationEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        field("Business Plot/Bldg/Street/Road"; Rec."Plot/Bldg/Street/Road")
                        {
                            Editable = GroupPlotBuildingStreetEdit;
                            ShowMandatory = true;
                            ApplicationArea = All;
                        }
                        // field("Search No."; Rec."Search No.")
                        // {
                        // }
                    }
                    group("Communication Details")
                    {
                        field(Nationality; Rec.Nationality)
                        {
                            Editable = NationalityEdit;
                            ApplicationArea = All;
                            ShowMandatory = true;
                        }
                        field("Post Code"; Rec."Post Code")
                        {
                            Editable = PostCodeEdit;
                            ApplicationArea = All;
                            Importance = Promoted;
                        }
                        field(City; Rec.City)
                        {
                            Caption = 'City';
                            ApplicationArea = All;
                            Editable = CityEdit;
                        }
                        field(County; Rec.County)
                        {
                            Editable = CountyEdit;
                            ApplicationArea = All;
                            ShowMandatory = true;
                        }
                        field("Mobile Phone No"; Rec."Mobile Phone No")
                        {
                            Editable = MobileNoEdit;
                            ApplicationArea = All;
                            ShowMandatory = true;
                            Style = Favorable;
                            StyleExpr = TRUE;
                        }
                        // field("Alternative Phone No. 1"; Rec."Alternative Phone No. 1")
                        // {
                        //     Editable = PhoneEdit;
                        //     ApplicationArea = All;
                        // }
                        // field("Alternative Phone No. 2"; Rec."Alternative Phone No. 2")
                        // {
                        //     Editable = PhoneEdit;
                        //     visible = false;
                        //     ApplicationArea = All;
                        // }
                        field("E-Mail"; Rec."E-Mail")
                        {
                            Editable = EmailEdit;
                            ApplicationArea = All;
                            ShowMandatory = false;
                        }
                        field("Current Address"; Rec."Current Address")
                        {
                            Caption = 'P.O. BOX';
                            ApplicationArea = All;
                            Editable = AddressEdit;
                        }

                        // field(Diocese; Rec.Diocese)
                        // {
                        //     ApplicationArea = All;
                        //     ShowMandatory = true;
                        //     Visible = false;
                        // }
                        // field(Parish; Rec.Parish)
                        // {
                        //     ApplicationArea = All;
                        //     ShowMandatory = true;
                        //     Visible = false;
                        // }
                        // field(Jumuiya; Rec.Jumuiya)
                        // {
                        //     ApplicationArea = All;
                        //     ShowMandatory = true;
                        //     Visible = false;
                        // }
                    }
                    group("Bank Details")
                    {
                        field("Bank Code"; Rec."Bank Code")
                        {
                            Editable = BankEdit;
                            ApplicationArea = All;
                        }
                        field("Branch Code"; Rec."Branch Code")
                        {
                            Editable = BranchEdit;
                            ApplicationArea = All;
                        }
                        field("Bank Account No."; Rec."Bank Account No.")
                        {
                            Editable = BankAccountNoEdit;
                            ApplicationArea = All;
                        }
                    }
                }
            }
        }
    }
    actions
    {
        area(creation)
        {
            separator(Separator44)
            {
            }
            separator(Separator85)
            {
            }
            action("Next Of KIN")
            {
                Image = Relationship;
                Promoted = true;
                ApplicationArea = All;
                Visible = false;
                PromotedCategory = Category4;
                RunObject = Page "Next of KIN Application";
                RunPageLink = "Account No" = FIELD("No."),
                              Type = FILTER("Next of Kin" | Spouse | "Benevolent Beneficiary");
            }
            separator(Separator83)
            {
            }
            /*
            action(Beneficiary)
            {
                Image = Relatives;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Beneficiary Application";
                RunPageLink = "Account No" = FIELD("No."),
                              Type = FILTER("Benevolent Beneficiary");
            }*/
            separator(Separator9)
            {
            }

            separator(Separator96)
            {
            }
            /*
            action("Member Class")
            {
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Member Class Application";
                RunPageLink = "Application No" = FIELD("No.");
                Visible = false;
            }
            separator(Separator92)
            {
            }
            action("Family Member")
            {
                Caption = 'Sinkfund Members';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Family Member App.";
                RunPageLink = "Account No" = FIELD("No.");
                Visible = false;
            }*/
            separator(Separator81)
            {
            }
            action("Default Savings Product")
            {
                Image = Accounts;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Savings Account Registration";
                RunPageLink = "No." = FIELD("No.");
            }
            separator(Separator69)
            {
            }
            action("Picture & Signature")
            {
                Image = Picture;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Member App Picture & Signature";
                RunPageLink = "No." = FIELD("No.");
                Visible = false;
            }
            separator(Separator67)
            {
            }
            action("Application Document")
            {
                Image = Allocations;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Application Documents";
                RunPageLink = "Reference No." = FIELD("No.");
            }
            separator(Separator65)
            {
            }
            /*
            action("Social Listening Sites")
            {
                Image = Alerts;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Social Listening Sites App.";
                RunPageLink = "Account No." = FIELD("No.");
            }
            */
            action("Joint Members")
            {
                Image = Signature;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Category4;
                RunObject = Page "Joint Member Application";
                RunPageLink = "Account No" = FIELD("No.");
            }
            separator(Separator8)
            {
            }
            action("Create Member")
            {
                Image = Process;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    RegistrationMngt: Codeunit "Registration Process";
                    Text002: Label 'Are you sure you want to convert this application to membership?';
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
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
                    Caption = 'Approve';
                    Image = Approve;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Status, Rec.Status::Pending);
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    Image = Reject;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Status, Rec.Status::Pending);
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    Image = Delegate;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Status, Rec.Status::Pending);
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                    ApplicationArea = All;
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
                        PAGE.Run(PAGE::"Approval Comments", ApprovalCommentLine);
                    end;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        NoSignatoryError: Label 'You cannot proceed without specifying minimum required number of joint members of %1';
                        i: Integer;
                        MemFound: Boolean;
                        Members: Record Members;
                        GenSetup: Record "General Set-Up";
                    begin
                        GenSetup.Get();
                        Rec.TestField(Status, Rec.Status::Open);
                        Rec.TestField("First Name");


                        if Rec."Customer Type" = Rec."Customer Type"::Joint then begin


                            MemberApplication.Reset;
                            MemberApplication.SetRange("No.", Rec."No.");
                            if MemberApplication.FindFirst then begin


                                ApplicationDocumentSetup.Reset;
                                ApplicationDocumentSetup.SetRange("Document Type", ApplicationDocumentSetup."Document Type"::Member);
                                if Rec."Single Party/Multiple/Business" = Rec."Single Party/Multiple/Business"::Business then
                                    ApplicationDocumentSetup.SetFilter("Single Party/Multiple", '%1', ApplicationDocumentSetup."Single Party/Multiple"::Business);
                                // if Rec."Single Party/Multiple/Business" = Rec."Single Party/Multiple/Business"::Group then
                                ApplicationDocumentSetup.SetFilter("Single Party/Multiple", '%1', ApplicationDocumentSetup."Single Party/Multiple"::Multiple);
                                // ApplicationDocumentSetup.SetRange(Mandatory, true);
                                if ApplicationDocumentSetup.FindFirst then begin
                                    repeat
                                        ApplicationDocuments.Reset;
                                        ApplicationDocuments.SetRange("Reference No.", MemberApplication."No.");
                                        ApplicationDocuments.SetRange("Document No.", ApplicationDocumentSetup."Document No.");
                                        ApplicationDocuments.SetRange(Provided, ApplicationDocuments.Provided::Yes);
                                        if not ApplicationDocuments.FindFirst then
                                            Error('%1 is Mandatory for this application.', ApplicationDocumentSetup."Document No.");
                                    until ApplicationDocumentSetup.Next = 0;
                                end;


                                /*
                                MFact.RESET;
                                MFact.SETRANGE("Application No",MemberApplication."No.");
                                MFact.SETFILTER("Factory Code",'<>%1','');
                                MFact.SETRANGE("Staff No.",'');
                                IF MFact.FINDFIRST THEN
                                    ERROR('KTDA No. Must have a value on Member Factory Details');
                        
                        
                        
                                MemberClass.RESET;
                                MemberClass.SETRANGE("Application No",MemberApplication."No.");
                                IF NOT MemberClass.FIND('-') THEN
                                  ERROR('Member Class not Captured');
                                  */
                            end;



                        end;


                        // Rec.TestField("Signing Instructions");
                        case Rec."Single Party/Multiple/Business" of
                            Rec."Single Party/Multiple/Business"::Multiple:
                                begin
                                    Rec.TestField("Application Date");
                                    REc.TestField("Single Party/Multiple/Business"); /*TESTFIELD("P.I.N Number");*/ /*TESTFIELD("Member Segment");*/
                                    REc.TestField("Responsibility Center"); /* TESTFIELD("Employer Code");*/ /*TESTFIELD("Global Dimension 1 Code");*/
                                    REc.TestField("Global Dimension 2 Code");
                                    REc.TestField("Recruited By"); /*TESTFIELD("Electrol Zone");*/

                                    // TESTFIELD("Group Type"); TESTFIELD("Group Account"); {TESTFIELD("Nature of Business");} {TESTFIELD("Company Registration No.");}
                                    //**TESTFIELD("Date of Business Reg."); TESTFIELD("Business/Group Location"); TESTFIELD("Plot/Bldg/Street/Road");

                                    /*TESTFIELD("Mobile Phone No");*/
                                    REc.TestField("Current Address");
                                    REc.TestField("Post Code");
                                    Rec.TestField(Nationality);
                                    REc.TestField(County);

                                    REc.TestField("Nature of Business");
                                    REc.TestField("Date of Business Reg."); //TESTFIELD("Bank Account No.");
                                end;

                            Rec."Single Party/Multiple/Business"::Business:
                                begin
                                    //Rec.TestField("Search No.");
                                    Rec.TestField("Application Date");
                                    Rec.TestField("Single Party/Multiple/Business");
                                    Rec.TestField("P.I.N Number"); /*TESTFIELD("Member Segment");*/
                                    Rec.TestField("Responsibility Center");  /*TESTFIELD("Employer Code")*/
                                    ; /*TESTFIELD("Global Dimension 1 Code");*/
                                    Rec.TestField("Global Dimension 2 Code");
                                    Rec.TestField("Recruited By"); /*TESTFIELD("Electrol Zone");*/

                                    rec.TestField("Type of Business");
                                    Rec.TestField("Group Account"); /*TESTFIELD("Nature of Business");*/ /*TESTFIELD("Company Registration No.")*/
                                                                                                         //**TESTFIELD("Date of Business Reg."); TESTFIELD("Business/Group Location"); TESTFIELD("Plot/Bldg/Street/Road");
                                    Rec.TestField("Ownership Type"); /*TESTFIELD("Other Business Type");*/

                                    /*TESTFIELD("Mobile Phone No");*/
                                    Rec.TestField("Current Address");
                                    Rec.TestField("Post Code");
                                    Rec.TestField(Nationality);
                                    Rec.TestField(County);

                                    /*TESTFIELD("Bank Code"); TESTFIELD("Branch Code"); TESTFIELD("Bank Account No.");*/
                                end;
                        end;


                        SignatoriesApplication.Reset;
                        SignatoriesApplication.SetRange(SignatoriesApplication."Account No", Rec."No.");
                        // if SignatoriesApplication.Count < GenSetup."Min Signatory Joint" then begin
                        //     Error(NoSignatoryError, GenSetup."Min Signatory Joint");
                        // end;

                        SignatoriesApplication.Reset;
                        SignatoriesApplication.SetRange(SignatoriesApplication."Account No", Rec."No.");
                        if SignatoriesApplication.Find('-') then begin
                            repeat
                                i += 1;
                            until SignatoriesApplication.Next = 0;
                        end;

                        SignatoriesApplication.Reset;
                        SignatoriesApplication.SetRange(SignatoriesApplication."Account No", Rec."No.");
                        if SignatoriesApplication.Find('-') then begin
                            repeat
                                SignatoriesApplication.TestField(SignatoriesApplication.Names);
                                SignatoriesApplication.CalcFields(SignatoriesApplication.Picture,
                                SignatoriesApplication.Signature);
                                if SignatoriesApplication."Must Sign" then
                                    SignatoriesApplication.TestField(SignatoriesApplication.Signature);
                            until SignatoriesApplication.Next = 0;
                        end;
                        //check that at least one of the joint is a member
                        MemFound := false;
                        SignatoriesApplication.Reset();
                        SignatoriesApplication.SetRange(SignatoriesApplication."Account No", Rec."No.");
                        SignatoriesApplication.SetRange("Account Type", SignatoriesApplication."Account Type"::Member);
                        if SignatoriesApplication.Find('-') = false then begin
                            Error('Atleast one of the joint members must be a registered member of the sacco');
                        end;
                        /*If MemFound = false then
                            Error('Atleast one of the joint members must be a registered member of the sacco');*/

                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);

                    end;
                }
                action(CancelApprovalRequest)
                {
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Status, Rec.Status::Pending);
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
                action(Approvals)
                {
                    Caption = 'Approvals';
                    Image = Approvals;
                    ApplicationArea = All;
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
                    DMS.SetRange(DMS.Key, DMS.Key::"member App");
                    if DMS.Find('-') then begin
                    HyperLink(DMS."url path"+"No.");
                    end;
                end;
            }*/
            action("Reopen Document")
            {
                ApplicationArea = All;
                Image = Document;
                trigger OnAction()
                begin
                    REc.TestField(Status, Rec.status::Rejected);
                    if not Confirm('Are you sure you want to re-open document?') then exit;
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify;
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
        Rec."Customer Type" := Rec."Customer Type"::Joint;
        // Rec."Single Party/Multiple/Business" := Rec."Single Party/Multiple/Business"::Joint;
        // Rec."Signing Instructions" := Rec."Signing Instructions"::All;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Source := Rec.Source::Navision;
        //Rec."Signing Instructions" := Rec."Signing Instructions"::All;
        Rec."Customer Type" := Rec."Customer Type"::Joint;
        Rec."Single Party/Multiple/Business" := Rec."Single Party/Multiple/Business"::Multiple;
    end;

    trigger OnOpenPage()
    begin
        AccoutTypeControl;
        if rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    var
        GenSetup: Record "General Set-Up";
        Text001: Label 'Date of Birth cannot be greater than today.';
        Text002: Label 'This applicant is below the mininmum membership age of %1.';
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
        SignatoriesApplication: Record "Joint Member Application";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Text003: Label 'You must provide either ID Number, Passport No., P.I.N Number or Birth Cerificate No.';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        MembersegmentEdit: Boolean;
        MemberApplication: Record "Member Application";
        //MemberClass: Record "Member Class Application";
        ProductFactory: Record "Product Factory";
        AutoOpenSavingAccs: Record "Savings Account Registration";
        ApplicationDocumentSetup: Record "Application Document Setup";
        ApplicationDocuments: Record "Application Documents";
        AccountSignatories: Record "Account Signatories";

    procedure AccoutTypeControl()
    begin
        case Rec."Single Party/Multiple/Business" of
            Rec."Single Party/Multiple/Business"::Multiple:
                begin
                    MultipleEdit := true;
                    BusinessEdit := false;
                end;

            Rec."Single Party/Multiple/Business"::Business:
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

