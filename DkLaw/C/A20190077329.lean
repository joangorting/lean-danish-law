import DkLaw.Basic
import DkLaw.D.A20190077229

namespace DkLaw.C.A20190077329
open DkLaw

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20190077229", "27", 0⟩, ⟨"§ 19, stk. 2", "A20190077229", "27 a", 0⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

end DkLaw.C.A20190077329
