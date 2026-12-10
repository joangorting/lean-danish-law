import DkLaw.Basic
import DkLaw.D.A20220034130

namespace DkLaw.C.B20250007705
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220034130", "14", 0⟩, ⟨"§ 2", "A20220034130", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20220034130", "14", 4⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

end DkLaw.C.B20250007705
