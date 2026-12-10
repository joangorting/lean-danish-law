import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250092505
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2", "A20260011829", "92 h", 1⟩, ⟨"§ 5, stk. 2", "A20260011829", "53", 0⟩, ⟨"§ 5, stk. 2", "A20260011829", "54", 0⟩, ⟨"§ 5, stk. 2", "A20260011829", "92 g", 3⟩, ⟨"§ 5, stk. 3", "A20260011829", "55", 1⟩, ⟨"§ 5, stk. 3", "A20260011829", "55", 2⟩, ⟨"§ 5, stk. 3", "A20260011829", "55", 3⟩, ⟨"§ 5, stk. 3", "A20260011829", "77", 1⟩, ⟨"§ 9, stk. 3", "A20260011829", "53", 0⟩, ⟨"§ 9, stk. 3", "A20260011829", "54", 0⟩, ⟨"§ 9, stk. 3", "A20260011829", "5", 1⟩, ⟨"§ 10", "A20260011829", "118", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 g", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 g", 8⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 g", 9⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 h", 6⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250092505
