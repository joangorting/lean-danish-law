import DkLaw.Basic
import DkLaw.D.A20230027129

namespace DkLaw.C.B20220160605
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 1", "A20230027129", "8", 0⟩, ⟨"§ 4", "A20230027129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20230027129", "8", 5⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

end DkLaw.C.B20220160605
