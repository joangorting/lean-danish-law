import DkLaw.Basic
import DkLaw.D.A20240094229
import DkLaw.D.A20250000529

namespace DkLaw.C.B20250006705
open DkLaw

def extRefs_A20240094229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240094229", "6", 0⟩, ⟨"§ 4, stk. 1", "A20240094229", "6", 0⟩]
def expectedExtFaults_A20240094229_0 : List ParaFault := []
theorem ext_verified_A20240094229_0 : checkExtParaRefsTo DkLaw.D.A20240094229.law extRefs_A20240094229_0 = expectedExtFaults_A20240094229_0 := by decide +kernel

def extRefs_A20250000529_0 : List ExtParaRef := [⟨"§ 1", "A20250000529", "3", 1⟩, ⟨"§ 3, stk. 2", "A20250000529", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20250000529", "3", 2⟩]
def expectedExtFaults_A20250000529_0 : List ParaFault := []
theorem ext_verified_A20250000529_0 : checkExtParaRefsTo DkLaw.D.A20250000529.law extRefs_A20250000529_0 = expectedExtFaults_A20250000529_0 := by decide +kernel

end DkLaw.C.B20250006705
