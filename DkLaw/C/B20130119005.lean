import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20250101729

namespace DkLaw.C.B20130119005
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250101729", "29 a", 1⟩, ⟨"§ 1, stk. 2", "A20250101729", "29 a", 1⟩, ⟨"§ 1, stk. 5", "A20250101729", "29 a", 1⟩, ⟨"§ 2, stk. 1", "A20250101729", "29 a", 1⟩, ⟨"§ 3, stk. 3", "A20250101729", "29 a", 1⟩, ⟨"§ 3, stk. 4", "A20250101729", "29 a", 1⟩, ⟨"§ 3, stk. 6", "A20250101729", "29 a", 1⟩, ⟨"§ 5, stk. 2", "A20250101729", "29 a", 1⟩, ⟨"§ 7", "A20250101729", "29 j", 2⟩, ⟨"§ 9, stk. 1", "A20250101729", "29 a", 1⟩, ⟨"§ 9, stk. 2", "A20250101729", "29 a", 1⟩, ⟨"§ 9, stk. 4", "A20250101729", "29 a", 1⟩, ⟨"§ 9, stk. 4", "A20250101729", "29 v", 5⟩, ⟨"§ 10, stk. 1", "A20250101729", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 l", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 t", 3⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 v", 7⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20250101729", "40 a", 3⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20130119005
