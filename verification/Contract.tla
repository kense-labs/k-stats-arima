---- MODULE Contract ----
\* sync: 3413ce98ae2c79348f10b27fd5aa66db3a8835e9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@3413ce9
\* anchor accepted: verification/model.k:6@3413ce9
\* anchor post: verification/model.k:6@3413ce9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@3413ce9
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
