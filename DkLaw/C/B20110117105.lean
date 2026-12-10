import DkLaw.Basic
import DkLaw.D.A20190051529

namespace DkLaw.C.B20110117105
open DkLaw

def extRefs_A20190051529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190051529", "5", 2⟩, ⟨"§ 1, stk. 1", "A20190051529", "5", 3⟩, ⟨"§ 2, stk. 1", "A20190051529", "5", 4⟩, ⟨"§ 3, stk. 1", "A20190051529", "5", 1⟩, ⟨"§ 3, stk. 4", "A20190051529", "5", 2⟩, ⟨"§ 3, stk. 4", "A20190051529", "5", 3⟩, ⟨"§ 4, stk. 1", "A20190051529", "3", 1⟩]
def expectedExtFaults_A20190051529_0 : List ParaFault := []
theorem ext_verified_A20190051529_0 : checkExtParaRefsTo DkLaw.D.A20190051529.law extRefs_A20190051529_0 = expectedExtFaults_A20190051529_0 := by decide +kernel

end DkLaw.C.B20110117105
