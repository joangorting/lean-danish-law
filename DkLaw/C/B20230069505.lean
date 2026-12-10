import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.B20250136805

namespace DkLaw.C.B20230069505
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1", "A20240092729", "3", 2⟩, ⟨"§ 2, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 2, stk. 2", "A20240092729", "3", 0⟩, ⟨"§ 2, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 2, stk. 4", "A20240092729", "3", 0⟩, ⟨"§ 3", "A20240092729", "3", 0⟩, ⟨"§ 4, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 5", "A20240092729", "65", 2⟩, ⟨"§ 6, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 6, stk. 2", "A20240092729", "22", 3⟩, ⟨"§ 7, stk. 1", "A20240092729", "3", 1⟩, ⟨"§ 7, stk. 2", "A20240092729", "3", 1⟩, ⟨"§ 7, stk. 3", "A20240092729", "31", 0⟩, ⟨"§ 8, stk. 1", "A20240092729", "3", 1⟩, ⟨"§ 10, stk. 3", "A20240092729", "3", 1⟩, ⟨"§ 11, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 11, stk. 3", "A20240092729", "3", 0⟩, ⟨"§ 11, stk. 3", "A20240092729", "87", 7⟩, ⟨"§ 12, stk. 1", "A20240092729", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "67", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 9⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20250136805_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20250136805", "2", 0⟩]
def expectedExtFaults_B20250136805_0 : List ParaFault := []
theorem ext_verified_B20250136805_0 : checkExtParaRefsTo DkLaw.D.B20250136805.law extRefs_B20250136805_0 = expectedExtFaults_B20250136805_0 := by decide +kernel

end DkLaw.C.B20230069505
