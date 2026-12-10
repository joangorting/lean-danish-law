import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.A20050053230
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 20", "A20170051129", "20", 2⟩, ⟨"§ 20", "A20170051129", "20", 3⟩, ⟨"§ 20", "A20170051129", "21", 0⟩, ⟨"§ 20", "A20170051129", "24", 0⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.A20050053230
