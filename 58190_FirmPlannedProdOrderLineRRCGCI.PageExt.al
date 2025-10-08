pageextension 58190 FirmPlannedProdOrderLineRRCGCI extends "Firm Planned Prod. Order Lines"
{
    layout
    {
        //261 Add Abmessungen (dimensions in Cm) to production cards) commit
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
        }
        //261 Add Abmessungen (dimensions in Cm) to production cards) commit
    }

    actions
    {
        // Add changes to page actions here
    }
}