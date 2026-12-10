import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20260040229

namespace DkLaw.C.B20250044905
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250005230", "3", 0⟩, ⟨"§ 2, stk. 1", "A20250005230", "4", 0⟩, ⟨"§ 3, stk. 1", "A20250005230", "4", 0⟩, ⟨"§ 3, stk. 2", "A20250005230", "9", 0⟩, ⟨"§ 3, stk. 4", "A20250005230", "5", 0⟩, ⟨"§ 3, stk. 5", "A20250005230", "9", 0⟩, ⟨"§ 5, stk. 2", "A20250005230", "67", 0⟩, ⟨"§ 6, stk. 2", "A20250005230", "5", 0⟩, ⟨"§ 6, stk. 3", "A20250005230", "11", 0⟩, ⟨"§ 6, stk. 3", "A20250005230", "19", 0⟩, ⟨"§ 6, stk. 3", "A20250005230", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20250005230", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20250005230", "65", 2⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260040229", "135 c", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20250044905
