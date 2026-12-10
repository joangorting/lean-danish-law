import DkLaw.Basic
import DkLaw.D.A20250118429
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230034005
open DkLaw

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250118429", "8", 0⟩, ⟨"§ 3, stk. 4", "A20250118429", "25", 2⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250128629", "7 a", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230034005
