import DkLaw.Basic
import DkLaw.D.A20220070030

namespace DkLaw.C.B20240020505
open DkLaw

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20220070030", "16", 1⟩, ⟨"§ 1, stk. 1", "A20220070030", "16", 2⟩, ⟨"§ 2, stk. 2", "A20220070030", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20220070030", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20220070030", "33", 3⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

end DkLaw.C.B20240020505
