import DkLaw.Basic
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20200169905
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046529", "28 a", 2⟩, ⟨"§ 27, stk. 6", "A20260046529", "21", 4⟩, ⟨"§ 27, stk. 7", "A20260046529", "21", 4⟩, ⟨"§ 35, stk. 3", "A20260046529", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 c", 4⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 c", 5⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 b", 9⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260054429", "19", 2⟩, ⟨"§ 26, stk. 3", "A20260054429", "22", 8⟩, ⟨"§ 30", "A20260054429", "84", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "22", 11⟩, ⟨"Indledning (hjemmel)", "A20260054429", "51 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20200169905
