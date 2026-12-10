import DkLaw.Basic
import DkLaw.D.A20140095529

namespace DkLaw.C.B20130160005
open DkLaw

def extRefs_A20140095529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20140095529", "4", 0⟩, ⟨"§ 1, stk. 1", "A20140095529", "5", 0⟩, ⟨"§ 1, stk. 1", "A20140095529", "14", 1⟩, ⟨"§ 1, stk. 1", "A20140095529", "14", 2⟩, ⟨"§ 1, stk. 5", "A20140095529", "4", 0⟩, ⟨"§ 1, stk. 5", "A20140095529", "5", 0⟩]
def expectedExtFaults_A20140095529_0 : List ParaFault := []
theorem ext_verified_A20140095529_0 : checkExtParaRefsTo DkLaw.D.A20140095529.law extRefs_A20140095529_0 = expectedExtFaults_A20140095529_0 := by decide +kernel

end DkLaw.C.B20130160005
