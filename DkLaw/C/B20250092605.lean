import DkLaw.Basic
import DkLaw.D.A20210006329

namespace DkLaw.C.B20250092605
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210006329", "21 b", 1⟩, ⟨"§ 1, stk. 2", "A20210006329", "21 b", 1⟩, ⟨"§ 8, stk. 1", "A20210006329", "21 b", 10⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 b", 8⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 b", 9⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 b", 11⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

end DkLaw.C.B20250092605
