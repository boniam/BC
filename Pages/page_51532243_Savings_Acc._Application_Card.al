#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532243 "Savings Acc. Application Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Activities, ,Category7_caption,Category8_caption,Category9_caption,Approvals';
    SourceTable = "Savings Account Application";

    layout
    {
        area(content)
        {
            group("Member Details")
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("CRM Application No."; Rec."CRM Application No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                group(Control17)
                {
                    Visible = MemberNoEdit;
                    field("Member No."; Rec."Member No.")
                    {
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        getControl;
                    end;
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Pledge Amount"; Rec."Pledge Amount")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Created By Name"; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Created By Name';
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        getControl;
                        CurrPage.Update(true);
                    end;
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
                }
                field("Signing Instructions"; Rec."Signing Instructions")
                {
                    ApplicationArea = All;
                }
            }
            group("Fixed Deposit Details")
            {
                Visible = FixedDeposit;
                field("Fixed Deposit Type"; Rec."Fixed Deposit Type")
                {
                    ApplicationArea = All;
                }
                field("FD Duration"; Rec."FD Duration")
                {
                    ApplicationArea = All;
                }
                field("FD Maturity Date"; Rec."FD Maturity Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
                field("Savings Account No."; Rec."Savings Account No.")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
                field("Fixed Deposit Amount"; Rec."Fixed Deposit Amount")
                {
                    ApplicationArea = All;
                }
                field("FD Maturity Instructions"; Rec."FD Maturity Instructions")
                {
                    ApplicationArea = All;
                }
                field("Neg. Interest Rate"; Rec."Neg. Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit cert. no"; Rec."Fixed Deposit cert. no")
                {
                    ApplicationArea = All;
                }
            }
            group("Junior Account Details")
            {
                Visible = JuniorAccount;
                field("Parent Account No."; Rec."Parent Account No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
                field("Birth Certificate No."; Rec."Birth Certificate No.")
                {
                    ApplicationArea = All;
                }
            }
            group(Communication)
            {
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No.';
                    Editable = false;
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Mobile No"; Rec."Transaction Mobile No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Foreign Trade")
            {
                Visible = false;
                field("Currency Code"; Rec."Currency Code")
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
            separator(Action8)
            {
            }
            action("Picture & Signature")
            {
                ApplicationArea = All;
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ProductTypeID: Code[20];
                    IDNumber: Code[20];
                    ImageData: Record "Image Data";
                    sImageData: Record "Savings Account Application";
                    PictureError: label 'This member has not registered Picture with the Society.';
                begin
                    case Rec."Product Category" of
                        /*"Product Category"::"Junior Savings" :
                         BEGIN
                          sImageData.RESET;
                          sImageData.SETRANGE(sImageData."No.",IDNumber);
                          IF sImageData.FIND('-') THEN BEGIN
                            PAGE.RUN(39004264,ImageData);
                         // PAGE.RUN(39004242,sImageData);
                          END;
                         END;*/

                        Rec."product category"::" ", Rec."product category"::"Junior Savings", Rec."product category"::"Share Capital", Rec."product category"::"Deposit Contribution", Rec."product category"::"Fixed Deposit":
                            begin
                                if Rec."Member No." = '' then
                                    IDNumber := Rec."ID No."
                                else
                                    IDNumber := Rec."Member No.";

                                ImageData.Reset;
                                ImageData.SetRange(ImageData."Member No", IDNumber);
                                if ImageData.Find('-') then begin
                                    Page.Run(39004264, ImageData);
                                end else
                                    Message(PictureError);
                            end;

                    end;

                end;
            }
            separator(Action9)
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
            separator(Action19)
            {
            }
            action("Create Account ")
            {
                ApplicationArea = All;
                Image = Process;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    RegistrationMngt: Codeunit "Registration Process";
                    Text002: label 'Are you sure you want to convert this application to Account?';
                begin
                    Rec.TestField(Rec.Status, Rec.Status::Approved);
                    if not Confirm(Text002) = true then exit;
                    RegistrationMngt.AccountRegistration(Rec);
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
                        JuniorError: label 'You must specify either %1 for %2';
                        IDJunior: Code[20];
                        ProductApplicationDocuments: Record "Product Documents";
                        ApplicationDocuments: Record "Application Documents";
                        ProductTypeID: Code[20];
                        IDNumber: Code[20];
                        ImageData: Record "Image Data";
                        sImageData: Record "Savings Account Application";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec.Name);
                        Rec.TestField(Rec."Product Type");
                        Rec.TestField(Rec."Global Dimension 1 Code");
                        //TESTFIELD("Global Dimension 2 Code");
                        Rec.TestField(Rec."Responsibility Center"); //TESTFIELD("Mobile Phone No");

                        if Rec."Loan Disbursement Account" = true then
                            Rec.TestField(Rec."Transaction Mobile No");

                        case Rec."Product Category" of
                            Rec."product category"::" ", Rec."product category"::"Share Capital":
                                begin
                                    Rec.TestField(Rec."Member No.");
                                end;

                            Rec."product category"::"Deposit Contribution":
                                begin
                                    Rec.TestField(Rec."Member No.");
                                    Rec.TestField(Rec."Pledge Amount");
                                end;

                            Rec."product category"::"Junior Savings":
                                begin
                                    Rec.TestField(Rec."Date of Birth");
                                    Rec.TestField(Rec."Parent Account No.");
                                    if Rec."Member No." = '' then
                                        IDNumber := Rec."ID No."
                                    else
                                        IDNumber := Rec."Member No.";

                                    ImageData.Reset;
                                    ImageData.SetRange(ImageData."Member No", IDNumber);
                                    if ImageData.Find('-') then begin
                                        ImageData.CalcFields(Picture, Signature);
                                        ImageData.TestField(Picture);
                                        ImageData.TestField(Signature); //Lainisha Still needs to be worked on
                                    end else
                                        Error('Picture or Signature must be captured');
                                    if (Rec."Birth Certificate No." = '') then // AND ("Passport No." = '') THEN
                                        Error(JuniorError, Rec."Birth Certificate No.", Rec."Product Category");
                                    if not Confirm('The Birth Certificate No or Passport No linked to Member No ' + Rec."Member No." + ' is not present. Do you wish to continue?')
                                  then
                                        exit;
                                end;

                            Rec."product category"::"Fixed Deposit":
                                begin
                                    Rec.TestField(Rec."Member No.");
                                    Rec.TestField(Rec."Fixed Deposit Type");
                                    Rec.TestField(Rec."FD Duration");
                                    Rec.TestField(Rec."Savings Account No.");
                                    Rec.TestField(Rec."Fixed Deposit Amount");
                                    if Rec."FD Maturity Instructions" = Rec."fd maturity instructions"::" " then Error('Maturity Instructions can not be blank');
                                end;

                        end;

                        ProductApplicationDocuments.Reset;
                        ProductApplicationDocuments.SetRange(ProductApplicationDocuments."Product ID", Rec."Product Type");
                        if ProductApplicationDocuments.Find('-') then begin
                            repeat
                                ApplicationDocuments.Reset;
                                ApplicationDocuments.SetRange(ApplicationDocuments."Reference No.", Rec."No.");
                                ApplicationDocuments.SetFilter(ApplicationDocuments."Product ID", ProductApplicationDocuments."Product ID");
                                ApplicationDocuments.SetFilter(ApplicationDocuments.Provided, '<>%1', ApplicationDocuments.Provided::Yes);
                                if ApplicationDocuments.FindFirst then begin
                                    Error(DocumentErrorTxt, Rec."No." + ' - ' + Rec.Name);
                                end;
                            until ProductApplicationDocuments.Next = 0;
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

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
                action(SendText)
                {
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        SavingsAccounts: Record "Savings Accounts";
                        ReturndFieldName: Text;
                        Separator: Text;
                        Value: Text;
                        WorkString: Text;
                        String1: Text;
                        String2: Text;
                        String3: Text;
                        String4: Text;
                        String5: Text;
                        SetupCode: Text;
                        MsgBodyCode: Text;
                        RegistrationMngt: Codeunit "Registration Process";
                        SendSms: Codeunit SendSms;
                        ActualMsg: Text[130];
                    begin
                        //Get the Field Name----------|
                        ReturndFieldName := SavingsAccounts.GetSMSFieldName(SavingsAccounts);

                        //Split the Field Name--------|

                        String1 := Token(ReturndFieldName, '[');

                        //Get the Code----------------|
                        SetupCode := SavingsAccounts.GetSMSCode(SavingsAccounts, String1);

                        //Get the SMS Codes-----------|
                        MsgBodyCode := SavingsAccounts.GetSMSFormat();
                        MsgBodyCode := Token(MsgBodyCode, ']');

                        //Get the actual Message
                        ActualMsg := SavingsAccounts.GetAcualSMSFormat();

                        //Validate
                        if MsgBodyCode <> SetupCode then
                            Error('Kindly check whether message body code and SMS Setup code are the same');

                        //Process the SMS.------------|
                        //*RegistrationMngt.DormancyP(String1,MsgBodyCode,ActualMsg,SavingsAccounts);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        getControl;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        getControl;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Source := Rec.Source::Navision;
    end;

    trigger OnOpenPage()
    begin
        getControl;
        UserRec.SetRange("User Name", UserId);
        if UserRec.Find('-') then
            "Created By Name" := UserRec."Full Name";
    end;

    var
        MicroGroupCode: Boolean;
        ParentEdit: Boolean;
        TypeHide: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        FixedDeposit: Boolean;
        JuniorAccount: Boolean;
        ProductType: Record "Product Factory";
        MemberNoEdit: Boolean;
        DocumentErrorTxt: label 'Some documents are missing for this application %1.';
        UserRec: Record User;
        "Created By Name": Text;


    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure getControl()
    begin
        if Rec.Status = Rec.Status::Open then
            CurrPage.Editable := true
        else
            CurrPage.Editable := false;

        if Rec."Product Type" = '' then
            MemberNoEdit := true
        else begin

            if ProductType.Get(Rec."Product Type") then begin
                if ProductType."Product Category" = ProductType."product category"::"Fixed Deposit" then begin
                    FixedDeposit := true;
                    MemberNoEdit := false;
                end else
                    FixedDeposit := false;

                if ProductType."Product Category" = ProductType."product category"::"Junior Savings" then begin
                    JuniorAccount := true;
                    MemberNoEdit := false;
                end else
                    JuniorAccount := false;

                if (ProductType."Product Category") in [ProductType."product category"::" ", ProductType."product category"::"Deposit Contribution",
                                                        ProductType."product category"::"Registration Fee", ProductType."product category"::"Share Capital"] then
                    MemberNoEdit := true;
            end;

        end;
    end;


    procedure Token(var Text: Text; Separator: Text) Token: Text[250]
    var
        Pos: Integer;
    begin
        Pos := StrPos(Text, Separator);
        if Pos > 0 then begin
            Token := CopyStr(Text, 1, Pos - 1);
            if Pos + 1 <= StrLen(Text) then
                Text := CopyStr(Text, Pos + 1)
            else
                Text := '';
        end else begin
            Token := Text;
            Text := '';
        end;
    end;
}

