import DkLaw.Basic
import DkLaw.D.A20050143230
import DkLaw.D.A20250129429

namespace DkLaw.C.B20250129305
open DkLaw

def extRefs_A20050143230_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20050143230", "4", 1⟩, ⟨"§ 5, stk. 1", "A20050143230", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20050143230", "4", 5⟩]
def expectedExtFaults_A20050143230_0 : List ParaFault := []
theorem ext_verified_A20050143230_0 : checkExtParaRefsTo DkLaw.D.A20050143230.law extRefs_A20050143230_0 = expectedExtFaults_A20050143230_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10", "A20250129429", "152", 0⟩, ⟨"§ 10", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20250129305
