import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260064129
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240003305
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20250113529", "67", 4⟩, ⟨"Indledning (hjemmel)", "A20250113529", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 h", 12⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260064129", "83", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260080529", "54", 2⟩, ⟨"§ 3, stk. 1", "A20260080529", "62", 1⟩, ⟨"§ 3, stk. 1", "A20260080529", "100", 6⟩, ⟨"§ 3, stk. 2", "A20260080529", "54", 2⟩, ⟨"§ 10, stk. 1", "A20260080529", "30", 0⟩, ⟨"§ 19, stk. 3", "A20260080529", "61", 4⟩, ⟨"§ 19, stk. 3", "A20260080529", "100", 1⟩, ⟨"Indledning (hjemmel)", "A20260080529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260080529", "100", 7⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240003305
