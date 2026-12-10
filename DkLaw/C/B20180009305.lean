import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260096529

namespace DkLaw.C.B20180009305
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 3, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 3, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260096529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096529", "6 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260096529", "9", 4⟩]
def expectedExtFaults_A20260096529_0 : List ParaFault := []
theorem ext_verified_A20260096529_0 : checkExtParaRefsTo DkLaw.D.A20260096529.law extRefs_A20260096529_0 = expectedExtFaults_A20260096529_0 := by decide +kernel

end DkLaw.C.B20180009305
