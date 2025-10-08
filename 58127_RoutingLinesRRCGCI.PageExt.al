pageextension 58127 RoutingLinesRRCGCI extends "Routing Lines"
{
    layout
    {
        addlast(Control1)
        {
            field(QC; Rec.QCRRCGCI)
            {
                ApplicationArea = all;
                trigger OnValidate()
                var
                    RoutingLine: Record "Routing Line";
                begin
                    IF Rec.QCRRCGCI then begin
                        RoutingLine.Reset();
                        RoutingLine.SetRange("Routing No.", Rec."Routing No.");
                        RoutingLine.SetRange(QCRRCGCI, true);
                        IF RoutingLine.FindFirst() then begin
                            IF RoutingLine.Count = 1 then
                                Error('You are not able Select More than one QC Stange');
                        end;
                    end;
                end;
            }
            field("Additional Cost"; Rec.AdditionalCostRRCGCI)
            {
                ApplicationArea = all;
                trigger OnValidate()
                var
                    RoutingLine: Record "Routing Line";
                begin
                    IF Rec.AdditionalCostRRCGCI then begin
                        RoutingLine.Reset();
                        RoutingLine.SetRange("Routing No.", Rec."Routing No.");
                        RoutingLine.SetRange(AdditionalCostRRCGCI, true);
                        IF RoutingLine.FindFirst() then begin
                            IF RoutingLine.Count = 1 then
                                Error('You are not able Select More than one Additional Cost Stange');
                        end;
                    end;
                end;
            }
        }
    }

    actions
    {
        // Add changes to page actions here
    }
}