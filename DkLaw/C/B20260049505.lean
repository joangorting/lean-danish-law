import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20260049505
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20250129429", "191", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260089629", "142", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20260049505
