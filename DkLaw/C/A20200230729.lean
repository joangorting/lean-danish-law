import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260066929

namespace DkLaw.C.A20200230729
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 8 b, stk. 2", "A20250129429", "11", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 2 a, stk. 3", "A20260066929", "28", 2⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.A20200230729
