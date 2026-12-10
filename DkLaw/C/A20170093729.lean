import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.A20170093729
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 3", "A20170051029", "27", 0⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.A20170093729
