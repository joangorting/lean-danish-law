import DkLaw.Basic
import DkLaw.D.A20220120329

namespace DkLaw.C.B20200224105
open DkLaw

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20220120329", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "16", 1⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

end DkLaw.C.B20200224105
