import DkLaw.Basic
import DkLaw.Index.B_15

namespace DkLaw.Meta.Shard_15_3
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20250105105:concerns_1", "A20260043229"⟩, ⟨"B20250127505:concerns_2", "A20170000929"⟩, ⟨"B20250127505:concerns_3", "A20170012629"⟩, ⟨"B20250128005:concerns_1", "A20070031630"⟩, ⟨"B20250132305:concerns_1", "A20260043229"⟩, ⟨"B20250134105:concerns_1", "A20070031630"⟩, ⟨"B20250139305:concerns_2", "A20260054429"⟩, ⟨"B20250140205:concerns_4", "A20260054429"⟩, ⟨"B20250142505:concerns_3", "A20260043229"⟩, ⟨"B20250144305:concerns_3", "A20260043229"⟩, ⟨"B20250166705:concerns_1", "A20170012629"⟩, ⟨"B20250166805:concerns_1", "A20170012629"⟩, ⟨"B20250166905:concerns_1", "A20170012629"⟩, ⟨"B20250167005:concerns_1", "A20170012629"⟩, ⟨"B20250167705:concerns_1", "A20260054429"⟩, ⟨"B20250170905:concerns_1", "A20260043229"⟩, ⟨"B20250181005:concerns_1", "A20260054429"⟩, ⟨"B20260000305:concerns_4", "A20260038229"⟩, ⟨"B20260016805:concerns_1", "A20260054429"⟩, ⟨"B20260024405:concerns_27", "A20260054429"⟩, ⟨"B20260047105:concerns_1", "A20240100229"⟩, ⟨"B20260053605:concerns_2", "A20260043229"⟩, ⟨"B20260059205:concerns_1", "A20260054429"⟩, ⟨"B20260060105:concerns_1", "A20170000929"⟩, ⟨"B20260063105:concerns_2", "A20260054429"⟩, ⟨"B20260067905:concerns_2", "A20260043229"⟩, ⟨"B20260077905:concerns_15", "A20260054429"⟩, ⟨"B20260089005:concerns_1", "A20260054429"⟩, ⟨"B20260089105:concerns_1", "A20260054429"⟩, ⟨"B20260089205:concerns_1", "A20260054429"⟩, ⟨"B20260089305:concerns_1", "A20260054429"⟩, ⟨"B20260089405:concerns_2", "A20260054429"⟩, ⟨"B20260089505:concerns_3", "A20260054429"⟩, ⟨"B20260096005:concerns_1", "A20170012629"⟩, ⟨"B20260102905:concerns_1", "A20070031630"⟩, ⟨"B20260103105:concerns_1", "A20260043229"⟩, ⟨"B20260103105:concerns_2", "A20260042729"⟩, ⟨"B20260106405:concerns_1", "A20260054429"⟩]
def expectedOutside : List (String × String) := [("B20250128005:concerns_1", "A20070031630"), ("B20250134105:concerns_1", "A20070031630"), ("B20260102905:concerns_1", "A20070031630")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 15) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_15.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_15_3
