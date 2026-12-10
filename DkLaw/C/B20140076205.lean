import DkLaw.Basic
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140076205
open DkLaw

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 10", "A20260044529", "147", 1⟩, ⟨"§ 10", "A20260044529", "148", 1⟩, ⟨"§ 21, stk. 2", "A20260044529", "143", 0⟩, ⟨"§ 22, stk. 2", "A20260044529", "147", 0⟩, ⟨"§ 24, stk. 1", "A20260044529", "147", 0⟩, ⟨"§ 24, stk. 1", "A20260044529", "148", 1⟩, ⟨"§ 24, stk. 1", "A20260044529", "149", 0⟩, ⟨"§ 28", "A20260044529", "147", 0⟩, ⟨"§ 28", "A20260044529", "156", 0⟩, ⟨"§ 28", "A20260044529", "158", 0⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140076205
