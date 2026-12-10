import DkLaw.Basic
import DkLaw.D.A20260028529

namespace DkLaw.C.A20150165829
open DkLaw

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20260028529", "47 b", 2⟩, ⟨"§ 7, stk. 3", "A20260028529", "47 c", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20150165829
