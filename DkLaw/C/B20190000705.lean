import DkLaw.Basic
import DkLaw.D.A20260042729

namespace DkLaw.C.B20190000705
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260042729", "2", 0⟩, ⟨"§ 5, stk. 3", "A20260042729", "33", 2⟩, ⟨"§ 6, stk. 7", "A20260042729", "41", 2⟩, ⟨"§ 7, stk. 4", "A20260042729", "29", 1⟩, ⟨"§ 9, stk. 9", "A20260042729", "31", 2⟩, ⟨"§ 9, stk. 9", "A20260042729", "120", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20190000705
