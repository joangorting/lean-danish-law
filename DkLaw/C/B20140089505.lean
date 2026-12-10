import DkLaw.Basic
import DkLaw.D.A20260086729

namespace DkLaw.C.B20140089505
open DkLaw

def extRefs_A20260086729_0 : List ExtParaRef := [⟨"§ 4", "A20260086729", "3", 1⟩, ⟨"§ 4", "A20260086729", "4", 1⟩, ⟨"§ 4", "A20260086729", "5", 2⟩, ⟨"§ 4", "A20260086729", "6", 2⟩, ⟨"§ 5, stk. 1", "A20260086729", "4", 1⟩, ⟨"§ 6", "A20260086729", "5", 2⟩, ⟨"§ 6", "A20260086729", "6", 2⟩, ⟨"§ 6", "A20260086729", "8", 0⟩, ⟨"§ 9, stk. 2", "A20260086729", "14", 1⟩, ⟨"§ 9, stk. 2", "A20260086729", "5", 2⟩, ⟨"§ 9, stk. 2", "A20260086729", "6", 2⟩, ⟨"§ 18", "A20260086729", "14", 2⟩]
def expectedExtFaults_A20260086729_0 : List ParaFault := []
theorem ext_verified_A20260086729_0 : checkExtParaRefsTo DkLaw.D.A20260086729.law extRefs_A20260086729_0 = expectedExtFaults_A20260086729_0 := by decide +kernel

end DkLaw.C.B20140089505
