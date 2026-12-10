import DkLaw.Basic
import DkLaw.Index.B_27

namespace DkLaw.Meta.Shard_27_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20240084505:concerns_1", "A20230146129"⟩, ⟨"B20240084605:concerns_1", "A20230146129"⟩, ⟨"B20240086505:concerns_7", "A20250032129"⟩, ⟨"B20240086505:change_1", "B20240124105"⟩, ⟨"B20240087905:concerns_2", "A20230068229"⟩, ⟨"B20240106705:concerns_1", "A20230146129"⟩, ⟨"B20240108905:change_1", "B20260072105"⟩, ⟨"B20240131005:concerns_1", "A20220032430"⟩, ⟨"B20240156505:concerns_1", "A20180021929"⟩, ⟨"B20240156605:concerns_1", "A20180021929"⟩, ⟨"B20250000205:concerns_1", "A20230146129"⟩, ⟨"B20250012305:concerns_1", "A20180111529"⟩, ⟨"B20250012405:concerns_1", "A20180111529"⟩, ⟨"B20250012505:concerns_1", "A20180111529"⟩, ⟨"B20250027705:concerns_1", "A20180111529"⟩, ⟨"B20250041605:concerns_1", "A20240165330"⟩, ⟨"B20250048705:concerns_1", "A20230146129"⟩, ⟨"B20250054305:concerns_1", "A20230146129"⟩, ⟨"B20250058205:concerns_1", "A20240165330"⟩, ⟨"B20250087605:change_1", "B20250125705"⟩, ⟨"B20250098705:concerns_5", "A20250032129"⟩, ⟨"B20250138105:change_3", "B20260066605"⟩, ⟨"B20260000705:concerns_1", "B20030059105"⟩, ⟨"B20260024405:concerns_11", "A20230146129"⟩, ⟨"B20260026105:concerns_1", "A20230146129"⟩, ⟨"B20260077605:concerns_2", "A20180111529"⟩, ⟨"B20260077905:concerns_4", "A20230146129"⟩, ⟨"B20260082805:concerns_1", "A20220032430"⟩, ⟨"B20260099305:concerns_4", "A20250032129"⟩, ⟨"B20260108405:concerns_1", "A20220032430"⟩, ⟨"B20260112105:concerns_1", "A20220032430"⟩, ⟨"B20260116605:concerns_1", "A20230068229"⟩, ⟨"B20260120705:concerns_1", "A20230068229"⟩]
def expectedOutside : List (String × String) := [("B20240086505:change_1", "B20240124105"), ("B20240108905:change_1", "B20260072105"), ("B20250087605:change_1", "B20250125705"), ("B20250138105:change_3", "B20260066605")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 27) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_27.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_27_2
