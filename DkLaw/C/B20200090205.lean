import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20200090205
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 1, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 1, stk. 1", "A20260095329", "9", 34⟩, ⟨"§ 1, stk. 1", "A20260095329", "9", 36⟩, ⟨"§ 1, stk. 2", "A20260095329", "9", 1⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 c", 1⟩, ⟨"§ 1, stk. 2", "A20260095329", "9", 35⟩, ⟨"§ 1, stk. 2", "A20260095329", "9", 37⟩, ⟨"§ 8, stk. 1", "A20260095329", "9", 40⟩, ⟨"§ 8, stk. 1", "A20260095329", "9", 42⟩, ⟨"§ 9, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 9, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 10, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 10, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 12, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 12, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9", 42⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20200090205
