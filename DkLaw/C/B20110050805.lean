import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029

namespace DkLaw.C.B20110050805
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240043529", "23", 0⟩, ⟨"§ 10, stk. 1", "A20240043529", "113", 2⟩, ⟨"§ 10, stk. 3", "A20240043529", "113", 3⟩, ⟨"Indledning (hjemmel)", "A20240043529", "109", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "113", 2⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := [⟨"§ 10, stk. 1", "A20240043529 § 113, stk. 2", "stk_out_of_range"⟩, ⟨"§ 10, stk. 3", "A20240043529 § 113, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20240043529 § 113, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240105029", "43", 0⟩, ⟨"§ 7, stk. 3", "A20240105029", "48", 0⟩, ⟨"§ 10, stk. 2", "A20240105029", "67", 2⟩, ⟨"§ 10, stk. 3", "A20240105029", "67", 3⟩, ⟨"Indledning (hjemmel)", "A20240105029", "66 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240105029", "67", 2⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := [⟨"§ 10, stk. 3", "A20240105029 § 67, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.B20110050805
