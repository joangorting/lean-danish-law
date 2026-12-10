import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20090040005
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240103129", "19", 0⟩, ⟨"§ 6, stk. 1", "A20240103129", "66", 2⟩, ⟨"§ 6, stk. 2", "A20240103129", "18", 3⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20090040005
