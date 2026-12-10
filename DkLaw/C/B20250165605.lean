import DkLaw.Basic
import DkLaw.D.A20250077430

namespace DkLaw.C.B20250165605
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250077430", "11", 1⟩, ⟨"§ 16", "A20250077430", "12", 1⟩, ⟨"§ 17", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

end DkLaw.C.B20250165605
