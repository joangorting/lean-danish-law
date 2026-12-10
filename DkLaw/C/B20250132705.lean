import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250132705
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2", "A20260095329", "1", 0⟩, ⟨"§ 2", "A20260095329", "1 a", 0⟩, ⟨"§ 2", "A20260095329", "2", 0⟩, ⟨"§ 2", "A20260095329", "39", 2⟩, ⟨"§ 6, stk. 2", "A20260095329", "47", 3⟩, ⟨"§ 9, stk. 1", "A20260095329", "2", 4⟩, ⟨"§ 16, stk. 7", "A20260095329", "32", 5⟩, ⟨"§ 28, stk. 1", "A20260095329", "47", 3⟩, ⟨"§ 28, stk. 2", "A20260095329", "29 c", 0⟩, ⟨"§ 28, stk. 2", "A20260095329", "4 c", 0⟩, ⟨"§ 28, stk. 2", "A20260095329", "4 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "39", 3⟩, ⟨"Indledning (hjemmel)", "A20260095329", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "46 a", 9⟩, ⟨"Indledning (hjemmel)", "A20260095329", "47", 3⟩, ⟨"Indledning (hjemmel)", "A20260095329", "47", 4⟩, ⟨"Indledning (hjemmel)", "A20260095329", "47 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "58 d", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250132705
