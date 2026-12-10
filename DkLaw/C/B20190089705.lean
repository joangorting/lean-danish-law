import DkLaw.Basic
import DkLaw.D.A20260044529

namespace DkLaw.C.B20190089705
open DkLaw

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044529", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260044529", "74", 7⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 4⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20190089705
