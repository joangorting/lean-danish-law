import DkLaw.Basic
import DkLaw.D.A20170100229

namespace DkLaw.C.A19870028930
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 6, stk. 8", "A20170100229", "2", 0⟩, ⟨"§ 6, stk. 7", "A20170100229", "2", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

end DkLaw.C.A19870028930
