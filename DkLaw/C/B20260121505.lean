import DkLaw.Basic
import DkLaw.D.B20260121405

namespace DkLaw.C.B20260121505
open DkLaw

def extRefs_B20260121405_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "B20260121405", "2", 4⟩]
def expectedExtFaults_B20260121405_0 : List ParaFault := []
theorem ext_verified_B20260121405_0 : checkExtParaRefsTo DkLaw.D.B20260121405.law extRefs_B20260121405_0 = expectedExtFaults_B20260121405_0 := by decide +kernel

end DkLaw.C.B20260121505
