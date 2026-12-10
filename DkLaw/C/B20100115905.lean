import DkLaw.Basic
import DkLaw.D.A20230068529

namespace DkLaw.C.B20100115905
open DkLaw

def extRefs_A20230068529_0 : List ExtParaRef := [⟨"§ 8", "A20230068529", "14", 1⟩, ⟨"§ 8", "A20230068529", "14", 2⟩, ⟨"§ 8", "A20230068529", "14", 3⟩, ⟨"§ 8", "A20230068529", "14", 4⟩, ⟨"§ 8", "A20230068529", "14", 5⟩, ⟨"§ 9, stk. 1", "A20230068529", "14", 0⟩]
def expectedExtFaults_A20230068529_0 : List ParaFault := []
theorem ext_verified_A20230068529_0 : checkExtParaRefsTo DkLaw.D.A20230068529.law extRefs_A20230068529_0 = expectedExtFaults_A20230068529_0 := by decide +kernel

end DkLaw.C.B20100115905
