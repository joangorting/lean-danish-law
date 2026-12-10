import DkLaw.Basic
import DkLaw.D.A20230042429

namespace DkLaw.C.B19940053705
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20230042429", "4", 0⟩, ⟨"§ 2, stk. 4", "A20230042429", "5", 1⟩, ⟨"§ 2, stk. 4", "A20230042429", "5", 2⟩, ⟨"§ 2, stk. 4", "A20230042429", "6", 1⟩, ⟨"§ 2, stk. 4", "A20230042429", "7", 0⟩, ⟨"§ 2, stk. 4", "A20230042429", "1", 0⟩, ⟨"§ 2, stk. 4", "A20230042429", "3", 0⟩, ⟨"§ 2, stk. 4", "A20230042429", "1", 1⟩, ⟨"§ 2, stk. 4", "A20230042429", "2", 0⟩, ⟨"§ 2, stk. 4", "A20230042429", "6", 0⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := [⟨"§ 2, stk. 4", "A20230042429 § 4", "repealed_para"⟩]
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B19940053705
