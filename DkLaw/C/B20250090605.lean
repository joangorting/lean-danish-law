import DkLaw.Basic
import DkLaw.D.A20230042429
import DkLaw.D.A20260067529

namespace DkLaw.C.B20250090605
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "17 f", 0⟩, ⟨"Indledning (hjemmel)", "A20230042429", "17 g", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "23", 5⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260067529", "4", 0⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.B20250090605
