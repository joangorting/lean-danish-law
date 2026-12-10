import DkLaw.Basic
import DkLaw.Index.B_2

namespace DkLaw.Meta.Shard_2_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260011105:concerns_2", "A20240165230"⟩, ⟨"B20260020805:concerns_1", "A20260045329"⟩, ⟨"B20260024405:concerns_19", "A20250026529"⟩, ⟨"B20260034105:concerns_2", "A20160040930"⟩, ⟨"B20260034105:concerns_4", "A20170103829"⟩, ⟨"B20260054205:concerns_1", "A20260079429"⟩, ⟨"B20260059605:concerns_1", "A20260079429"⟩, ⟨"B20260096205:concerns_1", "A20260005729"⟩, ⟨"B20260103305:concerns_1", "A20260079429"⟩, ⟨"B20260106005:concerns_1", "A20180069030"⟩, ⟨"B20260114405:concerns_1", "A20260045329"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 2) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_2.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_2_2
