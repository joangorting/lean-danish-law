import DkLaw.Basic
import DkLaw.Index.B_5

namespace DkLaw.Meta.Shard_5_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20260111905:concerns_1", "A20260089629"⟩, ⟨"B20260114205:concerns_1", "A20260089629"⟩, ⟨"B20260114505:concerns_1", "A20260066729"⟩, ⟨"B20260114605:concerns_1", "A20260066729"⟩, ⟨"B20260116305:concerns_1", "A20240100829"⟩, ⟨"B20260119105:concerns_1", "A20240100829"⟩, ⟨"B20260120605:concerns_1", "A20260066729"⟩, ⟨"B20260120905:concerns_1", "A20240100829"⟩, ⟨"B20260121905:concerns_1", "A20260089629"⟩, ⟨"B20260122005:concerns_1", "A20260089629"⟩]
def expectedOutside : List (String × String) := []
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 5) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_5.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_5_4
