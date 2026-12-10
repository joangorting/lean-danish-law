import DkLaw.Basic
import DkLaw.D.A20230039529

namespace DkLaw.C.B20220050805
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230039529", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230039529", "4", 3⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

end DkLaw.C.B20220050805
