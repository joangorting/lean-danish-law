import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240145030
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20210112229", "43", 1⟩, ⟨"§ 3, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 5, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 5, stk. 2", "A20210112229", "6", 0⟩, ⟨"§ 5, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 8, stk. 1", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240145030
