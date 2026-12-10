import DkLaw.Basic
import DkLaw.D.A20200014529

namespace DkLaw.C.A20210071930
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20200014529", "13", 0⟩, ⟨"§ 16, stk. 1", "A20200014529", "15", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

end DkLaw.C.A20210071930
