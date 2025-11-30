#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532258 "Collateral Register Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Collateral Register Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Securities Register";"Securities Register")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(No_SecuritiesRegister;"Securities Register"."No.")
            {
            }
            column(NoSeries_SecuritiesRegister;"Securities Register"."No. Series")
            {
            }
            column(AccountNo_SecuritiesRegister;"Securities Register"."Account No.")
            {
            }
            column(AccountName_SecuritiesRegister;"Securities Register"."Account Name")
            {
            }
            column(CollateralType_SecuritiesRegister;"Securities Register"."Collateral Type")
            {
            }
            column(Collateral_SecuritiesRegister;"Securities Register".Collateral)
            {
            }
            column(CollateralName_SecuritiesRegister;"Securities Register"."Collateral Name")
            {
            }
            column(CollateralMultiplier_SecuritiesRegister;"Securities Register"."Collateral Multiplier")
            {
            }
            column(CollateralValue_SecuritiesRegister;"Securities Register"."Collateral Value")
            {
            }
            column(CollateralLimit_SecuritiesRegister;"Securities Register"."Collateral Limit")
            {
            }
            column(Status_SecuritiesRegister;"Securities Register".Status)
            {
            }
            column(InwardOutward_SecuritiesRegister;"Securities Register"."Inward/Outward")
            {
            }
            column(LastValuationDate_SecuritiesRegister;"Securities Register"."Last Valuation Date")
            {
            }
            column(ForcedSaleValue_SecuritiesRegister;"Securities Register"."Forced Sale Value")
            {
            }
            column(CollateralPerfected_SecuritiesRegister;"Securities Register"."Collateral Perfected")
            {
            }
            column(NextValuationDate_SecuritiesRegister;"Securities Register"."Next Valuation Date")
            {
            }
            column(Remarks_SecuritiesRegister;"Securities Register".Remarks)
            {
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}
