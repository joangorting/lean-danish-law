import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20150179405
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 17", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "73", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20150179405
