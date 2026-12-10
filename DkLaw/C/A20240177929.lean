import DkLaw.Basic
import DkLaw.D.A20240091529
import DkLaw.D.A20250000529

namespace DkLaw.C.A20240177929
open DkLaw

def extRefs_A20240091529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240091529", "1", 0⟩, ⟨"§ 1, stk. 2", "A20240091529", "1 a", 1⟩, ⟨"§ 1, stk. 2", "A20240091529", "3 a", 0⟩, ⟨"§ 1, stk. 2", "A20240091529", "3 c", 0⟩, ⟨"§ 1, stk. 2", "A20240091529", "4", 0⟩]
def expectedExtFaults_A20240091529_0 : List ParaFault := []
theorem ext_verified_A20240091529_0 : checkExtParaRefsTo DkLaw.D.A20240091529.law extRefs_A20240091529_0 = expectedExtFaults_A20240091529_0 := by decide +kernel

def extRefs_A20250000529_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250000529", "2", 0⟩, ⟨"§ 1, stk. 2", "A20250000529", "2 a", 0⟩, ⟨"§ 1, stk. 2", "A20250000529", "2 b", 0⟩, ⟨"§ 1, stk. 4", "A20250000529", "2", 0⟩, ⟨"§ 1, stk. 4", "A20250000529", "2 b", 0⟩]
def expectedExtFaults_A20250000529_0 : List ParaFault := []
theorem ext_verified_A20250000529_0 : checkExtParaRefsTo DkLaw.D.A20250000529.law extRefs_A20250000529_0 = expectedExtFaults_A20250000529_0 := by decide +kernel

end DkLaw.C.A20240177929
