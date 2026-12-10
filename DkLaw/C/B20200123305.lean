import DkLaw.Basic
import DkLaw.D.A20240015229

namespace DkLaw.C.B20200123305
open DkLaw

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 1", "A20240015229", "36", 1⟩, ⟨"§ 1", "A20240015229", "36", 2⟩, ⟨"§ 2, stk. 1", "A20240015229", "32", 3⟩, ⟨"§ 3", "A20240015229", "44", 8⟩, ⟨"Indledning (hjemmel)", "A20240015229", "42", 0⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := [⟨"§ 3", "A20240015229 § 44, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20200123305
