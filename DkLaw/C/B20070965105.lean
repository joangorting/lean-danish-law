import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B20070965105
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20160117829", "11", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B20070965105
