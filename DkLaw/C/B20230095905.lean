import DkLaw.Basic
import DkLaw.D.A20230125629
import DkLaw.D.A20250129429

namespace DkLaw.C.B20230095905
open DkLaw

def extRefs_A20230125629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230125629", "30", 0⟩]
def expectedExtFaults_A20230125629_0 : List ParaFault := []
theorem ext_verified_A20230125629_0 : checkExtParaRefsTo DkLaw.D.A20230125629.law extRefs_A20230125629_0 = expectedExtFaults_A20230125629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20230095905
