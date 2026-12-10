import DkLaw.Basic
import DkLaw.D.A20240015229

namespace DkLaw.C.B20140067305
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 6", "A20240015229", "36", 1⟩, ⟨"§ 6", "A20240015229", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20240015229", "46", 8⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240015229 § 46, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20140067305
