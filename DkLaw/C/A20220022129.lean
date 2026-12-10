import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20250129429

namespace DkLaw.C.A20220022129
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20190112129", "10", 2⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 29 e, stk. 4", "A20250129429", "78", 3⟩, ⟨"§ 32, stk. 4", "A20250129429", "58", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20220022129
