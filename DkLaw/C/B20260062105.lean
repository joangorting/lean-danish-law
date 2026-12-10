import DkLaw.Basic
import DkLaw.D.A20210006329

namespace DkLaw.C.B20260062105
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1", "A20210006329", "23 b", 0⟩, ⟨"§ 2, stk. 1", "A20210006329", "23 b", 1⟩, ⟨"Indledning (hjemmel)", "A20210006329", "23 b", 4⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

end DkLaw.C.B20260062105
