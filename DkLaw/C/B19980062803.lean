import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260095329

namespace DkLaw.C.B19980062803
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250129429", "110 c", 2⟩, ⟨"§ 5", "A20250129429", "75", 1⟩, ⟨"§ 5", "A20250129429", "76", 1⟩, ⟨"§ 5", "A20250129429", "76", 3⟩, ⟨"§ 5", "A20250129429", "76", 4⟩, ⟨"§ 5", "A20250129429", "76", 5⟩, ⟨"§ 5", "A20250129429", "77", 1⟩, ⟨"§ 5", "A20250129429", "77", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260095329", "19", 2⟩, ⟨"§ 3, stk. 1", "A20260095329", "19", 5⟩, ⟨"§ 3, stk. 1", "A20260095329", "26", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B19980062803
