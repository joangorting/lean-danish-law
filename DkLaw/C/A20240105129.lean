import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429

namespace DkLaw.C.A20240105129
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 3, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 5, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 5, stk. 3", "A20210112229", "7", 0⟩, ⟨"§ 7, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 7, stk. 2", "A20210112229", "7", 0⟩, ⟨"§ 18, stk. 3", "A20210112229", "5", 0⟩, ⟨"§ 18, stk. 3", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 5, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 7, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 12, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 13, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 14, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 16, stk. 2", "A20250129429", "78", 3⟩, ⟨"§ 17, stk. 2", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20240105129
