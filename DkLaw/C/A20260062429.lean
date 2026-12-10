import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260042029
import DkLaw.D.A20260044029

namespace DkLaw.C.A20260062429
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 71 a, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 71 a, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20260042029", "13", 2⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 71 a, stk. 1", "A20260044029", "4 a", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.A20260062429
