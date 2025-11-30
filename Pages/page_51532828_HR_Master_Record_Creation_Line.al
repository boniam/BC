#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532828 "HR Master Record Creation Line"
{
    PageType = ListPart;
    SourceTable = "Master Record Creation Lines";

    layout
    {
        area(content)
        {
            group(Control3)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    OptionCaption = ',,Dimension,,,,,,Dimension Value';

                    trigger OnValidate()
                    begin
                        UpdateControls;
                    end;
                }
                repeater(Group)
                {
                    Caption = 'G/L Account';
                    Visible = "G/LAccountVisible";
                    field("Suggested No."; Rec."Suggested No.")
                    {
                        ApplicationArea = All;
                    }
                    field("G/L Account Name"; Rec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'G/L Account Name';
                    }
                    field("Debit/Credit"; Rec."Debit/Credit")
                    {
                        ApplicationArea = All;
                    }
                    field("Account Type"; Rec."Account Type")
                    {
                        ApplicationArea = All;
                    }
                    field(Blocked; Rec.Blocked)
                    {
                        ApplicationArea = All;
                    }
                    field("General Posting Type"; Rec."General Posting Type")
                    {
                        ApplicationArea = All;
                    }
                    field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("VAT. Bus. Posting Group"; Rec."VAT. Bus. Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("VAT. Prod. Posting Group"; Rec."VAT. Prod. Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("Income/Balance Sheet A/C"; Rec."Income/Balance Sheet A/C")
                    {
                        ApplicationArea = All;
                    }
                    field(Reason; Rec.Reason)
                    {
                        ApplicationArea = All;
                    }
                    field("Created Document No."; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field("Created Document Name"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                repeater(Bank)
                {
                    Caption = 'Bank';
                    Visible = BankVisible;
                    field("Bank Name"; Rec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Name';
                    }
                    field("Bank Address"; Rec.Address)
                    {
                        ApplicationArea = All;
                    }
                    field("Bank Post Code"; Rec."Post Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Post Code';
                    }
                    field("Bank City"; Rec.City)
                    {
                        ApplicationArea = All;
                        Caption = 'City';
                    }
                    field("Bank Country/Region Code"; Rec."Country/Region Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Country/Region Code';
                    }
                    field("BankPhone No."; Rec."Phone No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Phone No.';
                    }
                    field("Bank Branch No."; Rec."Bank Branch No.")
                    {
                        ApplicationArea = All;
                    }
                    field("Bank Type"; Rec."Bank Type")
                    {
                        ApplicationArea = All;
                    }
                    field("BankFax No."; Rec."Fax No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Fax No.';
                    }
                    field("Bank Email"; Rec.Email)
                    {
                        ApplicationArea = All;
                        Caption = ' Email';
                    }
                    field("Bank Home Page"; Rec."Home Page")
                    {
                        ApplicationArea = All;
                        Caption = 'Home Page';
                    }
                    field("Bakn Currency Code"; Rec."Currency Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Currency Code';
                    }
                    field("Bank Account Posting Groups"; Rec."Bank Account Posting Groups")
                    {
                        ApplicationArea = All;
                    }
                    field("Bank Created Document No."; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("Bank Created Document Name"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
                repeater("Customer/Vendor")
                {
                    Caption = 'Customer/Vendor';
                    Visible = "Customer/VendorVisible";
                    field(Name; Rec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Name';
                    }
                    field(Address; Rec.Address)
                    {
                        ApplicationArea = All;
                        Caption = 'Address';
                    }
                    field("Post Code"; Rec."Post Code")
                    {
                        ApplicationArea = All;
                    }
                    field(City; Rec.City)
                    {
                        ApplicationArea = All;
                    }
                    field("Country/Region Code"; Rec."Country/Region Code")
                    {
                        ApplicationArea = All;
                    }
                    field("Phone No."; Rec."Phone No.")
                    {
                        ApplicationArea = All;
                    }
                    field(Email; Rec.Email)
                    {
                        ApplicationArea = All;
                    }
                    field("Fax No."; Rec."Fax No.")
                    {
                        ApplicationArea = All;
                    }
                    field("Vendor/Customer Posting Group"; Rec."Vendor/Customer Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("Cust VAT. Bus. Posting Group"; Rec."VAT. Bus. Posting Group")
                    {
                        ApplicationArea = All;
                        Caption = 'VAT. Bus. Posting Group';
                    }
                    field("Cust Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                    {
                        ApplicationArea = All;
                        Caption = 'Gen. Bus. Posting Group';
                    }
                    field("Home Page"; Rec."Home Page")
                    {
                        ApplicationArea = All;
                    }
                    field("Cust Created Document No."; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("Cust Created Document Name"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
                repeater(Item)
                {
                    Caption = 'Item';
                    Visible = ItemVisible;
                    field("ItemName "; Rec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                    }
                    field("Base Unit of Measure"; Rec."Base Unit of Measure")
                    {
                        ApplicationArea = All;
                    }
                    field("Item G/L Budget Account"; Rec."Item G/L Budget Account")
                    {
                        ApplicationArea = All;
                    }
                    field("<Item VAT. Prod. Posting Group>"; Rec."VAT. Prod. Posting Group")
                    {
                        ApplicationArea = All;
                        Caption = 'VAT. Prod. Posting Group';
                    }
                    field("Item Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                    {
                        ApplicationArea = All;
                        Caption = 'Gen. Prod. Posting Group';
                    }
                    field("Inventory Posting Group"; Rec."Inventory Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("Item Created Document No."; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("Item Created Document Name"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
                repeater("Fixed Asset")
                {
                    Caption = 'Fixed Asset';
                    Visible = FixedAssetVisible;
                    field("FA Name"; Rec.Name)
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                    }
                    field("Depreciation Book"; Rec."Depreciation Book")
                    {
                        ApplicationArea = All;
                    }
                    field("FA Posting Group"; Rec."FA Posting Group")
                    {
                        ApplicationArea = All;
                    }
                    field("Depreciation Method"; Rec."Depreciation Method")
                    {
                        ApplicationArea = All;
                    }
                    field("FA Class Code"; Rec."FA Class Code")
                    {
                        ApplicationArea = All;
                    }
                    field("FA Subclass Code"; Rec."FA Subclass Code")
                    {
                        ApplicationArea = All;
                    }
                    field("FA Location Code"; Rec."FA Location Code")
                    {
                        ApplicationArea = All;
                    }
                    field("<FA Created Document No.>"; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("<FA Created Document Name>"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
                repeater("Dimensions Value")
                {
                    Caption = 'Dimensions Value';
                    Visible = DimensionValueVisible;
                    field("Dimension Code"; Rec."Dimension Code")
                    {
                        ApplicationArea = All;
                    }
                    field("Dimension Name"; Rec."Dimension Name")
                    {
                        ApplicationArea = All;
                    }
                    field("Dimension Value Code"; Rec."Dimension Value Code")
                    {
                        ApplicationArea = All;
                    }
                    field("Dimension Value Name"; Rec."Dimension Value Name")
                    {
                        ApplicationArea = All;
                    }
                    field("<DimValCreated Document No.>"; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("<DimValCreated Document Name>"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
                repeater(Dimension)
                {
                    Caption = 'Dimension';
                    Visible = DimensionsVisible;
                    field("Dimension Code Insert"; Rec."Dimension Code Insert")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension Code';
                    }
                    field("Dimension Name Insert"; Rec."Dimension Name Insert")
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension Name';
                    }
                    field("<Dim Created Document No.>"; Rec."Created Document No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document No.';
                    }
                    field("<Dim Created Document Name>"; Rec."Created Document Name")
                    {
                        ApplicationArea = All;
                        Caption = 'Created Document Name';
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        CurrPage.Update;
        UpdateControls;
    end;

    var
        "G/LAccountVisible": Boolean;
        BankVisible: Boolean;
        "Customer/VendorVisible": Boolean;
        ItemVisible: Boolean;
        FixedAssetVisible: Boolean;
        DimensionsVisible: Boolean;
        DimensionValueVisible: Boolean;

    local procedure UpdateControls()
    begin
        case Rec.Type of
            Rec.Type::"G/L Account":
                begin
                    "G/LAccountVisible" := true;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := false;
                    DimensionValueVisible := false;
                end;
            Rec.Type::Customer, Rec.Type::Vendor:
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := true;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := false;
                    DimensionValueVisible := false;
                end;
            Rec.Type::Bank:
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := true;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := false;
                    DimensionValueVisible := false;
                end;
            Rec.Type::Item:
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := true;
                    FixedAssetVisible := false;
                    DimensionsVisible := false;
                    DimensionValueVisible := false;
                end;
            Rec.Type::"Fixed Asset":
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := true;
                    DimensionsVisible := false;
                    DimensionValueVisible := false;
                end;
            Rec.Type::Dimension:
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := true;
                    DimensionValueVisible := false;
                end;
            Rec.Type::"Dimension Value":
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := false;
                    DimensionValueVisible := true;
                end;


            Rec.Type::" ":  //This will be the default when the page is opened
                begin
                    "G/LAccountVisible" := false;
                    BankVisible := false;
                    "Customer/VendorVisible" := false;
                    ItemVisible := false;
                    FixedAssetVisible := false;
                    DimensionsVisible := true;
                    DimensionValueVisible := false;
                end;






        end; //end of cases
    end;
}

