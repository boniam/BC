#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532387 pageextension70000259 extends "Released Production Orders" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "ProdOrderJobCard(Action 1903594306)".


        //Unsupported feature: Property Insertion (RunObject) on "ProdOrderJobCard(Action 1903594306)".


        //Unsupported feature: Property Modification (Name) on "ProdOrderMaterialRequisition(Action 1902917606)".


        //Unsupported feature: Property Insertion (RunObject) on "ProdOrderMaterialRequisition(Action 1902917606)".


        //Unsupported feature: Property Modification (Name) on "ProdOrderShortageList(Action 1903746906)".


        //Unsupported feature: Property Insertion (RunObject) on "ProdOrderShortageList(Action 1903746906)".

        modify(ProdOrderJobCard)
        {
            Visible = false;
        }
        modify(ProdOrderMaterialRequisition)
        {
            Visible = false;
        }
        modify(ProdOrderShortageList)
        {
            Visible = false;
        }
    }
}
