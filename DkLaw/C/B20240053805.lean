import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529

namespace DkLaw.C.B20240053805
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2", "A20240114929", "3", 3⟩, ⟨"§ 3", "A20240114929", "53", 1⟩, ⟨"§ 4", "A20240114929", "55", 2⟩, ⟨"§ 9", "A20240114929", "65", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "52 c", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "52 c", 5⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 7, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 7, stk. 1", "A20250026529", "5", 3⟩, ⟨"§ 10, stk. 1", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

end DkLaw.C.B20240053805
