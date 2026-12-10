import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20250026529
import DkLaw.D.A20260084229

namespace DkLaw.C.A20250124329
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20240043529", "105", 0⟩, ⟨"§ 6, stk. 2", "A20240043529", "106", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 4", "A20250026529", "21", 0⟩, ⟨"§ 1, stk. 9", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 9", "A20250026529", "2", 3⟩, ⟨"§ 3, stk. 1", "A20250026529", "6", 0⟩, ⟨"§ 3, stk. 1", "A20250026529", "6 a", 0⟩, ⟨"§ 3 a, stk. 4", "A20250026529", "2", 1⟩, ⟨"§ 4 b, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 5, stk. 3", "A20250026529", "2", 1⟩, ⟨"§ 5, stk. 4", "A20250026529", "2", 1⟩, ⟨"§ 6, stk. 1", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260084229", "32 a", 0⟩, ⟨"§ 2, stk. 11", "A20260084229", "28", 4⟩, ⟨"§ 2, stk. 11", "A20260084229", "30", 1⟩, ⟨"§ 4, stk. 2", "A20260084229", "28", 4⟩, ⟨"§ 4, stk. 2", "A20260084229", "30", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20250124329
