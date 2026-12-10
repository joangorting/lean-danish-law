import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20260089629

namespace DkLaw.C.B20090036605
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20230033929", "29", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "142", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20090036605
