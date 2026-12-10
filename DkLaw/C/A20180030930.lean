import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20180030930
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 6, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 18, stk. 1", "A20250129429", "299 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7", "A20250129829", "339 a", 0⟩, ⟨"§ 8, stk. 4", "A20250129829", "426", 2⟩, ⟨"§ 9, stk. 2", "A20250129829", "423", 1⟩, ⟨"§ 11", "A20250129829", "428", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20180030930
