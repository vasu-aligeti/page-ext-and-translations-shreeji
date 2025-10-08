pageextension 58143 WhsePickSubformRRCGCI extends "Whse. Pick Subform"
{
    layout
    {
        //216 Show "Abmessungen in cm" (dimensions in cm) on WAREHOUSE RECEPT
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
        }
        //216 Show "Abmessungen in cm" (dimensions in cm) on WAREHOUSE RECEPT
    }

    actions
    {
        // Add changes to page actions here
    }
}