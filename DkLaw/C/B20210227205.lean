import DkLaw.Basic
import DkLaw.D.A20240039129

namespace DkLaw.C.B20210227205
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20240039129", "14", 9⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240039129", "19", 7⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20210227205
