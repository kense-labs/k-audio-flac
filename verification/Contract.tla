---- MODULE Contract ----
\* sync: 35f8573514c53dd20a42eb7d30957f30d93782fc
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@35f8573
\* anchor accepted: verification/model.k:5@35f8573
\* anchor post: verification/model.k:5@35f8573
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,12}
Observed == {8,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@35f8573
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
