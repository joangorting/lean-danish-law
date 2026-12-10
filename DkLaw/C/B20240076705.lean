import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20240076705
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240103129", "25", 0⟩, ⟨"§ 1, stk. 2", "A20240103129", "25", 0⟩, ⟨"§ 1, stk. 2", "A20240103129", "29", 0⟩, ⟨"§ 4, stk. 1", "A20240103129", "25", 0⟩, ⟨"§ 4, stk. 4", "A20240103129", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "29 a", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20240076705
