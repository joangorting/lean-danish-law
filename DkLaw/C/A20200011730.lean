import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20200011730
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2", "A20250129429", "15", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 35, stk. 6", "A20250129829", "910", 0⟩, ⟨"§ 47, stk. 1", "A20250129829", "969", 1⟩, ⟨"§ 47, stk. 1", "A20250129829", "969", 2⟩, ⟨"§ 52, stk. 3", "A20250129829", "770", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20200011730
