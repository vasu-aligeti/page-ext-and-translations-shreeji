pageextension 58137 PurchOrderFromSalesOrderRRCGCI extends "Purch. Order From Sales Order"
{
    layout
    {
        addafter("No.")
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
            field("Demand Order No."; Rec."Demand Order No.")
            {
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}