import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260036429

namespace DkLaw.C.B20230180705
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 9, stk. 5", "A20250150029", "9 c", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260036429", "21", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

end DkLaw.C.B20230180705
