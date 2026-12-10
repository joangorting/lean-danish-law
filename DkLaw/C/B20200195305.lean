import DkLaw.Basic
import DkLaw.D.A20250045729

namespace DkLaw.C.B20200195305
open DkLaw

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "120", 0⟩, ⟨"Indledning (hjemmel)", "A20250045729", "123", 0⟩, ⟨"Indledning (hjemmel)", "A20250045729", "126", 7⟩, ⟨"Indledning (hjemmel)", "A20250045729", "235", 1⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

end DkLaw.C.B20200195305
