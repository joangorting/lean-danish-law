import DkLaw.Basic
import DkLaw.D.A20250070030

namespace DkLaw.C.B20250088005
open DkLaw

def extRefs_A20250070030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250070030", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250070030", "14", 2⟩]
def expectedExtFaults_A20250070030_0 : List ParaFault := []
theorem ext_verified_A20250070030_0 : checkExtParaRefsTo DkLaw.D.A20250070030.law extRefs_A20250070030_0 = expectedExtFaults_A20250070030_0 := by decide +kernel

end DkLaw.C.B20250088005
