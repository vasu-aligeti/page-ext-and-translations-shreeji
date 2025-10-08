pageextension 58192 ReleasedProdOrderLineRRCGCI extends "Released Prod. Order Lines"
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

        addafter(Quantity)
        {
            field("Operation1 Quantity RRCG CI"; Rec."Operation1 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Operation2 Quantity RRCG CI"; Rec."Operation2 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Operation34 Quantity RRCG CI"; Rec."Operation34 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Operation4 Quantity RRCG CI"; Rec."Operation4 Quantity RRCG CI")
            {
                ApplicationArea = all;
                Editable = false;
            }
            //278 Add QTY SCRAP to Line part & overview (calc. flowfield) commit
            //377 Provide a field "Scrap total" on line level
            field(ScrapQuantityRRCGCI; Rec.ScrapQuantityRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //278 Add QTY SCRAP to Line part & overview (calc. flowfield) commit
            //377 Provide a field "Scrap total" on line level
            field(ScrapOP1RRCGCI; Rec.ScrapOP1RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP2RRCGCI; Rec.ScrapOP2RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP3RRCGCI; Rec.ScrapOP3RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP4RRCGCI; Rec.ScrapOP4RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}