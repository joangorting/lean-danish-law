import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20190081729
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 57, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 57, stk. 3", "A20250129429", "131", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20250129829", "509", 1⟩, ⟨"§ 36, stk. 3", "A20250129829", "515", 2⟩, ⟨"§ 45, stk. 2", "A20250129829", "235", 0⟩, ⟨"§ 45, stk. 2", "A20250129829", "236", 0⟩, ⟨"§ 45, stk. 2", "A20250129829", "487", 1⟩, ⟨"§ 45, stk. 2", "A20250129829", "247", 0⟩, ⟨"§ 45, stk. 3", "A20250129829", "494", 1⟩, ⟨"§ 45, stk. 3", "A20250129829", "494", 2⟩, ⟨"§ 45, stk. 3", "A20250129829", "494", 3⟩, ⟨"§ 45, stk. 3", "A20250129829", "497", 0⟩, ⟨"§ 45, stk. 3", "A20250129829", "500", 0⟩, ⟨"§ 52", "A20250129829", "235", 0⟩, ⟨"§ 52", "A20250129829", "236", 0⟩, ⟨"§ 52", "A20250129829", "238", 0⟩, ⟨"§ 52", "A20250129829", "240", 0⟩, ⟨"§ 52", "A20250129829", "237", 0⟩, ⟨"§ 52", "A20250129829", "487", 1⟩, ⟨"§ 52", "A20250129829", "247", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20190081729
