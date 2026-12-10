import DkLaw.Basic
import DkLaw.D.A20150187130

namespace DkLaw.C.B20180139105
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20150187130", "10", 0⟩, ⟨"§ 6, stk. 5", "A20150187130", "12", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

end DkLaw.C.B20180139105
