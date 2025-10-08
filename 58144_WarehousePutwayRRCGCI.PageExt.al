pageextension 58144 WhsePutawaySubformRRCGCI extends "Whse. Put-away Subform"
{
    layout
    {
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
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