import DkLaw.Basic
import DkLaw.D.A20220070030

namespace DkLaw.C.B20230009805
open DkLaw

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20220070030", "7", 1⟩, ⟨"§ 7", "A20220070030", "29", 1⟩, ⟨"§ 8, stk. 2", "A20220070030", "15", 0⟩, ⟨"§ 8, stk. 3", "A20220070030", "15", 0⟩, ⟨"§ 16", "A20220070030", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20220070030", "20", 4⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

end DkLaw.C.B20230009805
