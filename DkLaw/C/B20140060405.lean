import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20140060405
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240100829", "27", 0⟩, ⟨"§ 2, stk. 1", "A20240100829", "29", 0⟩, ⟨"§ 2, stk. 2", "A20240100829", "27", 0⟩, ⟨"§ 2, stk. 2", "A20240100829", "29", 0⟩, ⟨"§ 3", "A20240100829", "33", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20140060405
