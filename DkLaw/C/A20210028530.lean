import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.A20210028530
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 55, stk. 3", "A20240100829", "1", 3⟩, ⟨"§ 55, stk. 3", "A20240100829", "74", 0⟩, ⟨"§ 55, stk. 3", "A20240100829", "74 a", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.A20210028530
