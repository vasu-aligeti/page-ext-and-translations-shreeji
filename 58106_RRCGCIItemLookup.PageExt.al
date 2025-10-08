pageextension 58106 RRCGCIItemLookupExt extends "Item Lookup"
{
    layout
    {
        addafter(Description)
        {
            field(Dimensions; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
                Visible = true;
            }
            field("RRCG CI Item Mixture No."; Rec."RRCG CI Item Mixture No.")
            {
                ApplicationArea = all;
                Visible = false;
            }

            field(ItemSurface; rec."RRCG CI Surface")
            {
                ApplicationArea = all;
                //Visible = false;
            }

            field(ItemEdges; Rec."RRCG CI Edges")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(ItemComplexity; Rec."RRCG CI Complexity")
            {
                ApplicationArea = all;
                Visible = false;
            }

            field(ItemConcreteGrade; Rec."RRCG CI Concrete Grade")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("RRCG CI Exposure Class"; Rec."RRCG CI Exposure Class")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(ExposedClass; Rec."RRCG CI Exposed Concrete Class")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field(Reinforcement; Rec."RRCG CI Reinforcement")
            {
                ApplicationArea = all;
                Visible = false;
            }

            field(FittingPc; rec."RRCG CI Fitting Pc")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("RRCG CI Type"; rec."RRCG CI Type")
            {
                ApplicationArea = all;
                Visible = false;
            }
            //1304 ++
            field("RRCG CI Weight"; Rec."Net Weight")
            {
                ApplicationArea = all;
                Visible = false;
            }
            field("RRCG CI Volume"; Rec."Unit Volume")
            {
                ApplicationArea = all;
                Visible = false;
            }
            //1304 --
        }
    }

    trigger OnOpenPage()
    begin
        //Rec.SetFilter("No.", '%1..%2', '200000', '599999'); 200000..599999
    end;
}