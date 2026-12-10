import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.A19700010530
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 3", "A20170051029", "27", 1⟩, ⟨"§ 3", "A20170051029", "27", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.A19700010530
