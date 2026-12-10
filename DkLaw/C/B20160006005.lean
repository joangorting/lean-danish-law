import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029

namespace DkLaw.C.B20160006005
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240043529", "17", 1⟩, ⟨"§ 2, stk. 2", "A20240043529", "124", 3⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240105029", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20240105029", "25", 2⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.B20160006005
