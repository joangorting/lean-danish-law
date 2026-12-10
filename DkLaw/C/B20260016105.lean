import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20260016105
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064429", "21", 0⟩, ⟨"§ 4, stk. 1", "A20260064429", "29", 2⟩, ⟨"§ 6", "A20260064429", "21", 0⟩, ⟨"§ 7, stk. 1", "A20260064429", "24", 0⟩, ⟨"§ 13, stk. 1", "A20260064429", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20260064429", "31", 4⟩, ⟨"Indledning (hjemmel)", "A20260064429", "48", 2⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260064429 § 48, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20260016105
