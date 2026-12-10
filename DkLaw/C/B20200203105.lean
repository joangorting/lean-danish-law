import DkLaw.Basic
import DkLaw.D.A20250045729
import DkLaw.D.A20250129429

namespace DkLaw.C.B20200203105
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "136", 1⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129429", "278", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "283", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "289", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "304", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20200203105
