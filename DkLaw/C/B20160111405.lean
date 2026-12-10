import DkLaw.Basic
import DkLaw.D.A20260005729

namespace DkLaw.C.B20160111405
open DkLaw

def extRefs_A20260005729_0 : List ExtParaRef := [⟨"§ 3", "A20260005729", "3", 0⟩, ⟨"§ 4", "A20260005729", "3", 0⟩, ⟨"§ 5", "A20260005729", "3", 0⟩, ⟨"§ 6", "A20260005729", "3", 0⟩, ⟨"§ 7, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 8, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 9, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 9, stk. 2", "A20260005729", "3", 0⟩, ⟨"§ 10, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 10, stk. 2", "A20260005729", "3", 0⟩, ⟨"§ 11, stk. 1", "A20260005729", "3", 0⟩, ⟨"§ 11, stk. 2", "A20260005729", "3", 0⟩, ⟨"§ 14", "A20260005729", "3", 0⟩]
def expectedExtFaults_A20260005729_0 : List ParaFault := []
theorem ext_verified_A20260005729_0 : checkExtParaRefsTo DkLaw.D.A20260005729.law extRefs_A20260005729_0 = expectedExtFaults_A20260005729_0 := by decide +kernel

end DkLaw.C.B20160111405
