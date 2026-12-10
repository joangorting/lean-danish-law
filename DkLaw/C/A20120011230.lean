import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20120011230
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 8", "A20250129429", "210", 0⟩, ⟨"§ 8", "A20250129429", "213", 0⟩, ⟨"§ 8", "A20250129429", "266", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20250129829", "755", 0⟩, ⟨"§ 9, stk. 2", "A20250129829", "759", 0⟩, ⟨"§ 9, stk. 2", "A20250129829", "760", 1⟩, ⟨"§ 18, stk. 1", "A20250129829", "741", 0⟩, ⟨"§ 18, stk. 2", "A20250129829", "741 c", 0⟩, ⟨"§ 18, stk. 2", "A20250129829", "741 d", 0⟩, ⟨"§ 20, stk. 2", "A20250129829", "1018 h", 0⟩, ⟨"§ 20, stk. 2", "A20250129829", "1018 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20120011230
