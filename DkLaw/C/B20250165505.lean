import DkLaw.Basic
import DkLaw.D.A20250077430

namespace DkLaw.C.B20250165505
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250077430", "11", 1⟩, ⟨"§ 18, stk. 1", "A20250077430", "12", 1⟩, ⟨"§ 23", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

end DkLaw.C.B20250165505
