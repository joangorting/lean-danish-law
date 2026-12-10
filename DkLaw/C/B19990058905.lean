import DkLaw.Basic
import DkLaw.D.A20170051129

namespace DkLaw.C.B19990058905
open DkLaw

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 6", "A20170051129", "5", 3⟩, ⟨"§ 6", "A20170051129", "5", 4⟩, ⟨"§ 6", "A20170051129", "5", 5⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

end DkLaw.C.B19990058905
