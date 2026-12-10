import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260025729

namespace DkLaw.C.B20180024005
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11", "A20250129429", "152", 0⟩, ⟨"§ 11", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260025729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260025729", "24", 1⟩, ⟨"§ 4, stk. 2", "A20260025729", "24", 2⟩, ⟨"§ 11", "A20260025729", "24", 1⟩, ⟨"§ 11", "A20260025729", "24", 2⟩, ⟨"§ 12, stk. 1", "A20260025729", "24", 1⟩, ⟨"§ 12, stk. 1", "A20260025729", "24", 2⟩, ⟨"§ 13, stk. 1", "A20260025729", "24", 1⟩, ⟨"§ 13, stk. 1", "A20260025729", "24", 2⟩, ⟨"§ 13, stk. 2", "A20260025729", "24", 1⟩, ⟨"§ 13, stk. 2", "A20260025729", "24", 2⟩, ⟨"§ 13, stk. 3", "A20260025729", "24", 1⟩, ⟨"§ 13, stk. 3", "A20260025729", "24", 2⟩, ⟨"§ 20", "A20260025729", "24", 0⟩, ⟨"§ 30, stk. 1", "A20260025729", "29", 1⟩, ⟨"§ 30, stk. 2", "A20260025729", "29", 1⟩]
def expectedExtFaults_A20260025729_0 : List ParaFault := []
theorem ext_verified_A20260025729_0 : checkExtParaRefsTo DkLaw.D.A20260025729.law extRefs_A20260025729_0 = expectedExtFaults_A20260025729_0 := by decide +kernel

end DkLaw.C.B20180024005
