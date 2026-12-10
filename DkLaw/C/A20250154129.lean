import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20260028529
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250154129
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20240116229", "32", 0⟩, ⟨"§ 27, stk. 2", "A20240116229", "32", 0⟩, ⟨"§ 30", "A20240116229", "42", 0⟩, ⟨"§ 31", "A20240116229", "96", 0⟩, ⟨"§ 31", "A20240116229", "97", 0⟩, ⟨"§ 33 d, stk. 5", "A20240116229", "70", 0⟩, ⟨"§ 33 d, stk. 5", "A20240116229", "72", 0⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20260028529", "38", 0⟩, ⟨"§ 11, stk. 4", "A20260028529", "37", 1⟩, ⟨"§ 11, stk. 4", "A20260028529", "37 a", 1⟩, ⟨"§ 11, stk. 5", "A20260028529", "37", 0⟩, ⟨"§ 11, stk. 5", "A20260028529", "38", 0⟩, ⟨"§ 11, stk. 5", "A20260028529", "47", 0⟩, ⟨"§ 11, stk. 5", "A20260028529", "47 b", 2⟩, ⟨"§ 11, stk. 6", "A20260028529", "38", 0⟩, ⟨"§ 33 c, stk. 4", "A20260028529", "38", 0⟩, ⟨"§ 33 c, stk. 6", "A20260028529", "37 a", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260043229", "7", 2⟩, ⟨"§ 4, stk. 5", "A20260043229", "152 g", 3⟩, ⟨"§ 33 a, stk. 1", "A20260043229", "16 a", 1⟩, ⟨"§ 33 b, stk. 1", "A20260043229", "16 a", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250154129
