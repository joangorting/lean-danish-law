import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.A20220070030
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 6", "A20260040229", "3", 1⟩, ⟨"§ 16, stk. 1", "A20260040229", "3", 1⟩, ⟨"§ 23, stk. 1", "A20260040229", "138", 1⟩, ⟨"§ 23, stk. 1", "A20260040229", "135", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.A20220070030
