---- MODULE Contract ----
\* sync: 903880d6b998066c26b8e2401369e72d6eddb342
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@903880d
\* anchor accepted: verification/model.k:5@903880d
\* anchor post: verification/model.k:5@903880d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,11,12}
Observed == {7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@903880d
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
