import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260064129
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240149405
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20250113529", "67", 4⟩, ⟨"Indledning (hjemmel)", "A20250113529", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 h", 12⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064129", "192", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 2", "A20260064129", "108", 1⟩, ⟨"§ 1, stk. 2", "A20260064129", "184", 1⟩, ⟨"§ 1, stk. 2", "A20260064129", "83", 1⟩, ⟨"§ 1, stk. 2", "A20260064129", "83", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 3", "A20260080529", "62", 1⟩, ⟨"§ 3", "A20260080529", "100", 6⟩, ⟨"§ 4, stk. 1", "A20260080529", "30", 0⟩, ⟨"§ 15, stk. 3", "A20260080529", "61", 4⟩, ⟨"§ 15, stk. 3", "A20260080529", "100", 1⟩, ⟨"Indledning (hjemmel)", "A20260080529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260080529", "100", 7⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240149405
