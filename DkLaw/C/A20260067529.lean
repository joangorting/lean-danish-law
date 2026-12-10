import DkLaw.Basic
import DkLaw.D.A20200001229
import DkLaw.D.A20230042429

namespace DkLaw.C.A20260067529
open DkLaw

def extRefs_A20200001229_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20200001229", "3", 0⟩, ⟨"§ 44 d, stk. 1", "A20200001229", "3", 0⟩]
def expectedExtFaults_A20200001229_0 : List ParaFault := []
theorem ext_verified_A20200001229_0 : checkExtParaRefsTo DkLaw.D.A20200001229.law extRefs_A20200001229_0 = expectedExtFaults_A20200001229_0 := by decide +kernel

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 42 a, stk. 1", "A20230042429", "2", 0⟩, ⟨"§ 42 a, stk. 1", "A20230042429", "1", 2⟩, ⟨"§ 43, stk. 1", "A20230042429", "1", 2⟩, ⟨"§ 43 a", "A20230042429", "5", 7⟩, ⟨"§ 43 a", "A20230042429", "5", 9⟩, ⟨"§ 43 a", "A20230042429", "17 g", 4⟩, ⟨"§ 44 c, stk. 1", "A20230042429", "5", 8⟩, ⟨"§ 44 c, stk. 2", "A20230042429", "5", 8⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.A20260067529
