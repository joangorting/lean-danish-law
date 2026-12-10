import DkLaw.Basic
import DkLaw.D.A20260046829

namespace DkLaw.C.B20220155305
open DkLaw

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1", "A20260046829", "11", 0⟩, ⟨"§ 1", "A20260046829", "5 a", 0⟩, ⟨"§ 2", "A20260046829", "3", 1⟩, ⟨"§ 2", "A20260046829", "3", 8⟩, ⟨"§ 2", "A20260046829", "3", 2⟩, ⟨"§ 2", "A20260046829", "3", 3⟩, ⟨"§ 3, stk. 2", "A20260046829", "62", 0⟩, ⟨"§ 3, stk. 2", "A20260046829", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20260046829", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20260046829", "5 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260046829", "190", 5⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20220155305
