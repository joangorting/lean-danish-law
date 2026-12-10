import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20220034705
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 4", "A20240103129", "45 b", 1⟩, ⟨"§ 5, stk. 2", "A20240103129", "45 a", 0⟩, ⟨"§ 10", "A20240103129", "45 b", 1⟩, ⟨"§ 17, stk. 2", "A20240103129", "45 b", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20220034705
