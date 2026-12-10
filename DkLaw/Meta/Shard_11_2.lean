import DkLaw.Basic
import DkLaw.Index.B_11

namespace DkLaw.Meta.Shard_11_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20250091005:concerns_1", "A20190077929"⟩, ⟨"B20250091105:concerns_1", "A20190077929"⟩, ⟨"B20250091505:change_1", "B20260047305"⟩, ⟨"B20250097505:change_1", "B20260080205"⟩, ⟨"B20250098705:concerns_2", "A20190066729"⟩, ⟨"B20250107805:concerns_1", "A20240061430"⟩, ⟨"B20250121405:concerns_1", "A20220001029"⟩, ⟨"B20250121505:concerns_1", "A20220001029"⟩, ⟨"B20250121705:concerns_1", "A20220001029"⟩, ⟨"B20250121805:concerns_1", "A20220001029"⟩, ⟨"B20250122605:concerns_1", "A20220001029"⟩, ⟨"B20250127505:concerns_4", "A20190121729"⟩, ⟨"B20250130805:concerns_1", "A20240061430"⟩, ⟨"B20250135405:change_2", "B20260108505"⟩, ⟨"B20250148105:change_1", "B20260036105"⟩, ⟨"B20250155505:concerns_3", "A20250046830"⟩, ⟨"B20260010505:concerns_2", "A20250124329"⟩, ⟨"B20260024405:concerns_5", "A20190121729"⟩, ⟨"B20260024405:concerns_21", "A20250124329"⟩, ⟨"B20260034105:concerns_5", "A20190077929"⟩, ⟨"B20260034305:concerns_1", "A20240061430"⟩, ⟨"B20260040505:concerns_1", "A20190133429"⟩, ⟨"B20260056705:concerns_3", "A20250046830"⟩, ⟨"B20260056805:concerns_1", "A20250046830"⟩, ⟨"B20260058905:concerns_1", "A20170041030"⟩, ⟨"B20260064505:concerns_1", "A20240061430"⟩, ⟨"B20260064605:concerns_1", "A20240061430"⟩, ⟨"B20260064705:concerns_1", "A20240061430"⟩, ⟨"B20260064805:concerns_1", "A20240061430"⟩, ⟨"B20260064905:concerns_1", "A20240061430"⟩, ⟨"B20260065005:concerns_1", "A20240061430"⟩, ⟨"B20260065105:concerns_1", "A20240061430"⟩, ⟨"B20260065205:concerns_1", "A20240061430"⟩, ⟨"B20260065305:concerns_1", "A20240061430"⟩, ⟨"B20260071205:concerns_1", "A20190121729"⟩, ⟨"B20260071305:concerns_1", "A20190121729"⟩, ⟨"B20260079505:concerns_1", "A20250069730"⟩, ⟨"B20260091105:change_1", "B20260102305"⟩]
def expectedOutside : List (String × String) := [("B20250091505:change_1", "B20260047305"), ("B20250097505:change_1", "B20260080205"), ("B20250135405:change_2", "B20260108505"), ("B20250148105:change_1", "B20260036105"), ("B20260091105:change_1", "B20260102305")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 11) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_11.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_11_2
