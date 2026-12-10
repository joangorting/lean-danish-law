import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20240072405
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "49 i", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 o", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 p", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20240072405
