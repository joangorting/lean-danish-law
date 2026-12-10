import DkLaw.Basic
import DkLaw.D.A20070141029

namespace DkLaw.C.B20150120805
open DkLaw

def extRefs_A20070141029_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20070141029", "9", 0⟩]
def expectedExtFaults_A20070141029_0 : List ParaFault := []
theorem ext_verified_A20070141029_0 : checkExtParaRefsTo DkLaw.D.A20070141029.law extRefs_A20070141029_0 = expectedExtFaults_A20070141029_0 := by decide +kernel

end DkLaw.C.B20150120805
