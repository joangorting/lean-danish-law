import DkLaw.Basic
import DkLaw.D.A20230027129

namespace DkLaw.C.B20140082205
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 1", "A20230027129", "2", 2⟩, ⟨"§ 1", "A20230027129", "2", 3⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

end DkLaw.C.B20140082205
