import DkLaw.Basic
import DkLaw.Index.B_7

namespace DkLaw.Meta.Shard_7_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20240111005:concerns_1", "A20130060330"⟩, ⟨"B20240111005:change_1", "B20260024005"⟩, ⟨"B20240149405:concerns_3", "A20260080529"⟩, ⟨"B20240149805:concerns_1", "A20240145130"⟩, ⟨"B20250003605:concerns_2", "A20260075930"⟩, ⟨"B20250006705:concerns_1", "A20240094229"⟩, ⟨"B20250022005:change_2", "B20260086005"⟩, ⟨"B20250034505:concerns_1", "A20260075930"⟩, ⟨"B20250052605:concerns_1", "A20260080529"⟩, ⟨"B20250078705:concerns_4", "A20240105129"⟩, ⟨"B20250091005:concerns_3", "A20190078029"⟩, ⟨"B20250091105:concerns_3", "A20190078029"⟩, ⟨"B20250097905:concerns_1", "A20260075930"⟩, ⟨"B20250098705:concerns_3", "A20190065829"⟩, ⟨"B20250101805:concerns_1", "A20260075930"⟩, ⟨"B20250103005:concerns_1", "A20260075930"⟩, ⟨"B20250139205:concerns_1", "A20240144630"⟩, ⟨"B20250152905:concerns_1", "A20260036429"⟩, ⟨"B20250169605:concerns_1", "A20200086930"⟩, ⟨"B20250170805:change_1", "B20260034705"⟩, ⟨"B20250179705:concerns_1", "A20260080529"⟩, ⟨"B20250183105:change_1", "B20260001105"⟩, ⟨"B20251023605:excepted_1", "B20240143005"⟩, ⟨"B20251023605:concerns_1", "B20240143005"⟩, ⟨"B20260013105:concerns_2", "A20260075930"⟩, ⟨"B20260027505:concerns_1", "A20130060330"⟩, ⟨"B20260031005:concerns_1", "A20190078029"⟩, ⟨"B20260034105:concerns_7", "A20190078029"⟩, ⟨"B20260065405:concerns_1", "A20260075930"⟩, ⟨"B20260067305:concerns_1", "A20260075930"⟩, ⟨"B20260067705:concerns_1", "A20260075930"⟩, ⟨"B20260075105:concerns_1", "A20240105129"⟩, ⟨"B20260075705:concerns_1", "A20260036429"⟩, ⟨"B20260080905:concerns_1", "A20250175130"⟩, ⟨"B20260091205:concerns_1", "A20260086729"⟩, ⟨"B20260096005:concerns_4", "A20260075930"⟩, ⟨"B20260115005:concerns_3", "A20240105129"⟩, ⟨"B20260118205:concerns_1", "A20210193929"⟩]
def expectedOutside : List (String × String) := [("B20240111005:change_1", "B20260024005"), ("B20250022005:change_2", "B20260086005"), ("B20250170805:change_1", "B20260034705"), ("B20250183105:change_1", "B20260001105"), ("B20251023605:excepted_1", "B20240143005"), ("B20251023605:concerns_1", "B20240143005")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 7) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_7.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_7_2
