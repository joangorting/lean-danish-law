import DkLaw.Basic
import DkLaw.Index.B_17

namespace DkLaw.Meta.Shard_17_2
open DkLaw

set_option maxHeartbeats 1000000

def metaRefs : List MetaRef := [⟨"B20250181405:concerns_1", "A20140033029"⟩, ⟨"B20251024505:concerns_2", "A20260011929"⟩, ⟨"B20260024405:concerns_2", "A20120035430"⟩, ⟨"B20260024405:concerns_28", "A20260046529"⟩, ⟨"B20260048105:concerns_1", "A20260046529"⟩, ⟨"B20260056705:concerns_1", "A20160165830"⟩, ⟨"B20260071605:concerns_1", "A20220056430"⟩, ⟨"B20260077905:concerns_1", "A20120035430"⟩, ⟨"B20260077905:concerns_16", "A20260046529"⟩, ⟨"B20260079505:change_1", "B20260107005"⟩, ⟨"B20260103405:concerns_1", "A20260011929"⟩, ⟨"B20260103505:concerns_1", "A20260011929"⟩, ⟨"B20260103605:concerns_1", "A20260011929"⟩, ⟨"B20260103805:concerns_1", "A20260011929"⟩, ⟨"B20260106705:concerns_1", "A20260046529"⟩, ⟨"B20260110005:concerns_1", "A20260046529"⟩, ⟨"B20260113105:concerns_1", "A20260046529"⟩, ⟨"B20260114105:concerns_1", "A20260096829"⟩, ⟨"B20261034605:excepted_1", "B20260016905"⟩]
def expectedOutside : List (String × String) := [("B20260079505:change_1", "B20260107005"), ("B20261034605:excepted_1", "B20260016905")]
theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == 17) = true := by decide +kernel
theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_17.bucket metaRefs = expectedOutside := by decide +kernel

end DkLaw.Meta.Shard_17_2
