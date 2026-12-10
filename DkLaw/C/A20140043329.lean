import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260098229

namespace DkLaw.C.A20140043329
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 27, stk. 1", "A20250129429", "152 c", 0⟩, ⟨"§ 27, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 27, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 27, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 27, stk. 2", "A20250129429", "152 f", 0⟩, ⟨"§ 27, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 27, stk. 3", "A20250129429", "152 c", 0⟩, ⟨"§ 27, stk. 3", "A20250129429", "152 f", 0⟩, ⟨"§ 27, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 27, stk. 4", "A20250129429", "152 c", 0⟩, ⟨"§ 27, stk. 4", "A20250129429", "152 f", 0⟩, ⟨"§ 27, stk. 7", "A20250129429", "152", 0⟩, ⟨"§ 27, stk. 7", "A20250129429", "152 c", 0⟩, ⟨"§ 27, stk. 7", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260098229", "10", 0⟩, ⟨"§ 11, stk. 2", "A20260098229", "12", 1⟩, ⟨"§ 11, stk. 2", "A20260098229", "78 a", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20140043329
