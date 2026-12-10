import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A19990035930
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10", "A20250129429", "158", 0⟩, ⟨"§ 10", "A20250129429", "160", 0⟩, ⟨"§ 15, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 15, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 16, stk. 2", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20250129829", "178", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "169", 0⟩, ⟨"§ 8, stk. 2", "A20250129829", "170", 3⟩, ⟨"§ 19, stk. 2", "A20250129829", "737", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19990035930
