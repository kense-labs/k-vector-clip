---- MODULE Contract ----
\* sync: 06289353f5a5368c59e873280f5e90cb187eda8a
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0628935
\* anchor accepted: verification/model.k:5@0628935
\* anchor post: verification/model.k:5@0628935
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,9,10,11,12}
Observed == {7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0628935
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
