import DkLaw.Basic
import DkLaw.D.A20260036429
import DkLaw.D.A20260042029

namespace DkLaw.C.A20260038329
open DkLaw

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20260036429", "13 a", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 8 b", "A20260042029", "23", 0⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

end DkLaw.C.A20260038329
