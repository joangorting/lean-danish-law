import DkLaw.Basic
import DkLaw.D.A20120100429

namespace DkLaw.C.B20120069105
open DkLaw

def extRefs_A20120100429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20120100429", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20120100429", "9 a", 4⟩, ⟨"Indledning (hjemmel)", "A20120100429", "15", 3⟩]
def expectedExtFaults_A20120100429_0 : List ParaFault := []
theorem ext_verified_A20120100429_0 : checkExtParaRefsTo DkLaw.D.A20120100429.law extRefs_A20120100429_0 = expectedExtFaults_A20120100429_0 := by decide +kernel

end DkLaw.C.B20120069105
