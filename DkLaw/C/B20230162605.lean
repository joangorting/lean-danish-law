import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029

namespace DkLaw.C.B20230162605
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240043529", "73", 1⟩, ⟨"§ 1, stk. 2", "A20240043529", "76", 0⟩, ⟨"§ 2", "A20240043529", "74", 1⟩, ⟨"§ 4", "A20240043529", "76", 2⟩, ⟨"§ 5, stk. 1", "A20240043529", "76", 1⟩, ⟨"§ 7", "A20240043529", "76", 4⟩, ⟨"Indledning (hjemmel)", "A20240043529", "73", 7⟩, ⟨"Indledning (hjemmel)", "A20240043529", "74", 4⟩, ⟨"Indledning (hjemmel)", "A20240043529", "76", 5⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240105029", "67", 1⟩, ⟨"§ 1, stk. 2", "A20240105029", "67", 2⟩, ⟨"§ 6, stk. 1", "A20240105029", "24 a", 1⟩, ⟨"§ 8, stk. 5", "A20240105029", "49", 0⟩, ⟨"§ 9, stk. 1", "A20240105029", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20240105029", "24 a", 7⟩, ⟨"Indledning (hjemmel)", "A20240105029", "67", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.B20230162605
