import DkLaw.Basic
import DkLaw.D.A20230042429
import DkLaw.D.A20260067529

namespace DkLaw.C.A20070060829
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20230042429", "17 a", 1⟩, ⟨"§ 10, stk. 2", "A20230042429", "17 e", 1⟩, ⟨"§ 10, stk. 4", "A20230042429", "23 a", 0⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20260067529", "10", 2⟩, ⟨"§ 10, stk. 2", "A20260067529", "10", 5⟩, ⟨"§ 10, stk. 2", "A20260067529", "10", 6⟩, ⟨"§ 10, stk. 2", "A20260067529", "10", 10⟩, ⟨"§ 10, stk. 2", "A20260067529", "10", 11⟩, ⟨"§ 10, stk. 2", "A20260067529", "21", 3⟩, ⟨"§ 10, stk. 2", "A20260067529", "27", 5⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := [⟨"§ 10, stk. 2", "A20260067529 § 10, stk. 10", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "A20260067529 § 10, stk. 11", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "A20260067529 § 21, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A20070060829
