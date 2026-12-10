import DkLaw.Basic
import DkLaw.D.A20260044829

namespace DkLaw.C.B20240162605
open DkLaw

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044829", "3", 2⟩, ⟨"§ 2, stk. 1", "A20260044829", "10", 1⟩, ⟨"§ 2, stk. 1", "A20260044829", "10", 3⟩, ⟨"§ 11, stk. 1", "A20260044829", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20260044829", "3", 11⟩, ⟨"Indledning (hjemmel)", "A20260044829", "9", 4⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

end DkLaw.C.B20240162605
