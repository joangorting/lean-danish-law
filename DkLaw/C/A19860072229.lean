import DkLaw.Basic
import DkLaw.D.A20210185329

namespace DkLaw.C.A19860072229
open DkLaw

def extRefs_A20210185329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20210185329", "4 a", 0⟩]
def expectedExtFaults_A20210185329_0 : List ParaFault := []
theorem ext_verified_A20210185329_0 : checkExtParaRefsTo DkLaw.D.A20210185329.law extRefs_A20210185329_0 = expectedExtFaults_A20210185329_0 := by decide +kernel

end DkLaw.C.A19860072229
