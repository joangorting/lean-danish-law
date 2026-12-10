import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20220104305
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1", "A20250122829", "7", 1⟩, ⟨"§ 11, stk. 1", "A20250122829", "39 a", 2⟩, ⟨"§ 12, stk. 3", "A20250122829", "39 a", 1⟩, ⟨"§ 13, stk. 1", "A20250122829", "35 a", 5⟩, ⟨"§ 13, stk. 2", "A20250122829", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20250122829", "10", 6⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20220104305
