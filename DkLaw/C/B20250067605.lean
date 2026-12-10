import DkLaw.Basic
import DkLaw.D.A20260042729

namespace DkLaw.C.B20250067605
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260042729", "36", 2⟩, ⟨"§ 6, stk. 1", "A20260042729", "43 h", 0⟩, ⟨"§ 13", "A20260042729", "43 h", 6⟩, ⟨"§ 14, stk. 1", "A20260042729", "43 h", 0⟩, ⟨"§ 14, stk. 2", "A20260042729", "43 h", 0⟩, ⟨"§ 14, stk. 5", "A20260042729", "43 h", 0⟩, ⟨"§ 15", "A20260042729", "43 h", 0⟩, ⟨"§ 16", "A20260042729", "43 h", 0⟩, ⟨"§ 18, stk. 1", "A20260042729", "43 h", 1⟩, ⟨"§ 20, stk. 2", "A20260042729", "43 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260042729", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 9⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20250067605
