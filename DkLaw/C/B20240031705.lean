import DkLaw.Basic
import DkLaw.D.A20190077229

namespace DkLaw.C.B20240031705
open DkLaw

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20190077229", "33", 2⟩, ⟨"§ 11, stk. 2", "A20190077229", "33", 2⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

end DkLaw.C.B20240031705
