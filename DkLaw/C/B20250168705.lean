import DkLaw.Basic
import DkLaw.D.A20260044829

namespace DkLaw.C.B20250168705
open DkLaw

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044829", "9", 1⟩, ⟨"§ 1, stk. 2", "A20260044829", "9", 1⟩, ⟨"§ 1, stk. 3", "A20260044829", "9", 1⟩, ⟨"§ 9, stk. 1", "A20260044829", "2", 0⟩, ⟨"§ 9, stk. 1", "A20260044829", "2 a", 0⟩, ⟨"§ 12, stk. 4", "A20260044829", "2 a", 0⟩, ⟨"§ 13, stk. 2", "A20260044829", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20260044829", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20260044829", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20260044829", "9 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260044829", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20260044829", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20260044829", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20260044829", "20", 3⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

end DkLaw.C.B20250168705
