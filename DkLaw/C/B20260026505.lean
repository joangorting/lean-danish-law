import DkLaw.Basic
import DkLaw.D.A20190051529

namespace DkLaw.C.B20260026505
open DkLaw

def extRefs_A20190051529_0 : List ExtParaRef := [⟨"§ 1", "A20190051529", "5", 4⟩, ⟨"§ 2, stk. 2", "A20190051529", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20190051529", "5", 8⟩]
def expectedExtFaults_A20190051529_0 : List ParaFault := []
theorem ext_verified_A20190051529_0 : checkExtParaRefsTo DkLaw.D.A20190051529.law extRefs_A20190051529_0 = expectedExtFaults_A20190051529_0 := by decide +kernel

end DkLaw.C.B20260026505
