import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429

namespace DkLaw.C.A20140101829
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 5, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 22, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 22, stk. 2", "A20210112229", "6", 0⟩, ⟨"§ 22, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 18", "A20250129429", "152 b", 0⟩, ⟨"§ 18", "A20250129429", "152 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20140101829
