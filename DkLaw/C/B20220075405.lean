import DkLaw.Basic
import DkLaw.D.A20220034230

namespace DkLaw.C.B20220075405
open DkLaw

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20220034230", "55", 0⟩, ⟨"Indledning (hjemmel)", "A20220034230", "55", 5⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

end DkLaw.C.B20220075405
