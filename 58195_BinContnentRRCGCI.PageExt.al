pageextension 58195 BinContentsRRCGCI extends "Bin Contents"
{
    layout
    {
        addafter("Item No.")
        {
            field(ItemDescripation; Rec.ItemDescripation)
            {
                ApplicationArea = all;
            }
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
        }
        modify(ItemDescription)
        {
            Visible = true;
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}