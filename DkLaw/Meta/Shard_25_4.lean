import DkLaw.Basic
import DkLaw.Index.B_25

namespace DkLaw.Meta.Shard_25_4
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20250090305:concerns_1", "A20250129829"⟩, ⟨"B20250090405:concerns_1", "A20250129829"⟩, ⟨"B20250090905:concerns_1", "A20240039129"⟩, ⟨"B20250091105:concerns_5", "A20240039129"⟩, ⟨"B20250101105:concerns_1", "A20250129829"⟩, ⟨"B20250103405:concerns_1", "A20260036629"⟩, ⟨"B20250111405:concerns_1", "A20250129829"⟩, ⟨"B20250111505:concerns_1", "A20250129829"⟩, ⟨"B20250112205:concerns_1", "A20240039129"⟩, ⟨"B20250120905:concerns_1", "A20250129829"⟩, ⟨"B20250151505:concerns_1", "A20250129829"⟩, ⟨"B20250155805:concerns_1", "A20250129829"⟩, ⟨"B20250181505:concerns_1", "A20170051129"⟩, ⟨"B20260000305:concerns_3", "A20260036629"⟩, ⟨"B20260009805:concerns_1", "A20060022529"⟩, ⟨"B20260010505:concerns_1", "A20200221030"⟩, ⟨"B20260016705:concerns_1", "A20250129829"⟩, ⟨"B20260020005:concerns_1", "A20250129829"⟩, ⟨"B20260021905:concerns_1", "A20190077729"⟩, ⟨"B20260022005:concerns_1", "A20190077729"⟩, ⟨"B20260024405:concerns_13", "A20240061230"⟩, ⟨"B20260027305:concerns_1", "A20250129829"⟩, ⟨"B20260027505:concerns_2", "A20250129829"⟩, ⟨"B20260034105:concerns_11", "A20240039129"⟩, ⟨"B20260035205:concerns_1", "A20240032830"⟩, ⟨"B20260035305:concerns_1", "A20240032830"⟩, ⟨"B20260039705:concerns_1", "A20250129829"⟩, ⟨"B20260053205:concerns_1", "A20260080729"⟩, ⟨"B20260054805:concerns_1", "A20240039129"⟩, ⟨"B20260070805:concerns_1", "A20230063929"⟩, ⟨"B20260077905:concerns_8", "A20240061230"⟩, ⟨"B20260084505:concerns_4", "A20260080729"⟩, ⟨"B20260087105:concerns_2", "A20240039129"⟩, ⟨"B20260087205:concerns_2", "A20240039129"⟩, ⟨"B20260087305:concerns_1", "A20240039129"⟩, ⟨"B20260087405:concerns_1", "A20240039129"⟩, ⟨"B20260087505:concerns_1", "A20240039129"⟩, ⟨"B20260106605:concerns_1", "A20240061230"⟩, ⟨"B20260110805:concerns_1", "A20250129829"⟩, ⟨"B20260110905:concerns_1", "A20250129829"⟩, ⟨"B20260117705:concerns_1", "A20250129829"⟩, ⟨"B20260118205:concerns_6", "A20250056929"⟩, ⟨"B20260118405:concerns_1", "A20250129829"⟩]
def expectedOutside : List (String × String) := [("B20260010505:concerns_1", "A20200221030")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 25) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_25.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_25_4
