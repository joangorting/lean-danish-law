import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20240016905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 9", "A20260043229", "361", 8⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044529", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 6⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20240016905
