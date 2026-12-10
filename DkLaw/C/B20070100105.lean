import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20070100105
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "33", 4⟩, ⟨"§ 2, stk. 2", "A20260095329", "42 a", 5⟩, ⟨"§ 3", "A20260095329", "7", 0⟩, ⟨"§ 3", "A20260095329", "48 e", 1⟩, ⟨"§ 5", "A20260095329", "10", 0⟩, ⟨"§ 15, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 15, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 15, stk. 1", "A20260095329", "33", 7⟩, ⟨"§ 15, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 15, stk. 2", "A20260095329", "9 b", 0⟩, ⟨"§ 15, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 15, stk. 3", "A20260095329", "9 b", 0⟩, ⟨"§ 16, stk. 1", "A20260095329", "33", 0⟩, ⟨"§ 18", "A20260095329", "9 c", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20070100105
