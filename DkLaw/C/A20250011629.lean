import DkLaw.Basic
import DkLaw.D.A20250044829
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250011629
open DkLaw

def extRefs_A20250044829_0 : List ExtParaRef := [⟨"§ 171, stk. 4", "A20250044829", "3", 0⟩, ⟨"§ 173", "A20250044829", "3", 1⟩, ⟨"§ 173", "A20250044829", "3", 2⟩, ⟨"§ 185, stk. 2", "A20250044829", "16", 0⟩, ⟨"§ 185, stk. 2", "A20250044829", "17", 0⟩, ⟨"§ 188, stk. 3", "A20250044829", "3", 1⟩, ⟨"§ 188, stk. 3", "A20250044829", "3", 2⟩]
def expectedExtFaults_A20250044829_0 : List ParaFault := []
theorem ext_verified_A20250044829_0 : checkExtParaRefsTo DkLaw.D.A20250044829.law extRefs_A20250044829_0 = expectedExtFaults_A20250044829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 135, stk. 1", "A20250129429", "262 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250011629
