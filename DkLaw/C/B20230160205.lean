import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260064229

namespace DkLaw.C.B20230160205
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2", "A20250129429", "156", 0⟩, ⟨"§ 2", "A20250129429", "157", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "133", 1⟩, ⟨"§ 1, stk. 2", "A20260064229", "32", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "46", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "133", 3⟩, ⟨"Indledning (hjemmel)", "A20260064229", "210 a", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20230160205
