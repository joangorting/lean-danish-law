import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.B20180063205
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 2", "A20260040229", "137", 3⟩, ⟨"§ 3, stk. 1", "A20260040229", "7", 0⟩, ⟨"§ 5, stk. 1", "A20260040229", "32", 0⟩, ⟨"§ 7, stk. 2", "A20260040229", "41", 3⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20180063205
