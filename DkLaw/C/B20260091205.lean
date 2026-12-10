import DkLaw.Basic
import DkLaw.D.A20260086729

namespace DkLaw.C.B20260091205
open DkLaw

def extRefs_A20260086729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260086729", "3", 0⟩, ⟨"§ 3, stk. 1", "A20260086729", "4", 0⟩, ⟨"§ 3, stk. 2", "A20260086729", "4", 1⟩, ⟨"§ 4, stk. 1", "A20260086729", "5", 3⟩, ⟨"§ 4, stk. 1", "A20260086729", "6", 2⟩, ⟨"§ 4, stk. 2", "A20260086729", "4", 1⟩, ⟨"§ 6, stk. 2", "A20260086729", "4", 1⟩, ⟨"§ 10, stk. 1", "A20260086729", "3", 0⟩, ⟨"§ 11, stk. 1", "A20260086729", "4", 0⟩, ⟨"§ 11, stk. 1", "A20260086729", "4", 5⟩, ⟨"§ 19, stk. 1", "A20260086729", "14", 1⟩, ⟨"§ 19, stk. 2", "A20260086729", "14", 1⟩, ⟨"§ 20, stk. 1", "A20260086729", "8", 1⟩, ⟨"§ 23, stk. 3", "A20260086729", "3", 0⟩, ⟨"§ 23, stk. 4", "A20260086729", "4", 0⟩, ⟨"§ 23, stk. 5", "A20260086729", "5", 3⟩, ⟨"§ 23, stk. 5", "A20260086729", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20260086729", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20260086729", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20260086729", "16", 3⟩]
def expectedExtFaults_A20260086729_0 : List ParaFault := []
theorem ext_verified_A20260086729_0 : checkExtParaRefsTo DkLaw.D.A20260086729.law extRefs_A20260086729_0 = expectedExtFaults_A20260086729_0 := by decide +kernel

end DkLaw.C.B20260091205
