import DkLaw.Basic
import DkLaw.D.A20160117829

namespace DkLaw.C.B19890053605
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20160117829", "22", 1⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

end DkLaw.C.B19890053605
