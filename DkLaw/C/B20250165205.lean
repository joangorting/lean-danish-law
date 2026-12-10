import DkLaw.Basic
import DkLaw.D.A20250077430

namespace DkLaw.C.B20250165205
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 2", "A20250077430", "2", 0⟩, ⟨"§ 31, stk. 1", "A20250077430", "16", 0⟩, ⟨"§ 33", "A20250077430", "16", 0⟩, ⟨"§ 35", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "16", 0⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

end DkLaw.C.B20250165205
