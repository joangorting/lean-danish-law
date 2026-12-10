import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250091605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 17", "A20260011829", "55", 1⟩, ⟨"§ 17", "A20260011829", "55", 2⟩, ⟨"§ 17", "A20260011829", "55", 4⟩, ⟨"§ 17", "A20260011829", "77", 1⟩, ⟨"§ 20, stk. 1", "A20260011829", "92 m", 2⟩, ⟨"§ 20, stk. 1", "A20260011829", "105", 0⟩, ⟨"§ 21, stk. 1", "A20260011829", "92 m", 4⟩, ⟨"§ 21, stk. 1", "A20260011829", "105", 0⟩, ⟨"§ 25, stk. 3", "A20260011829", "53", 0⟩, ⟨"§ 25, stk. 3", "A20260011829", "54", 0⟩, ⟨"§ 25, stk. 4", "A20260011829", "118 a", 1⟩, ⟨"§ 26", "A20260011829", "118", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 p", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250091605
