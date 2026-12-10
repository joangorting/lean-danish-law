import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260060005
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 8", "A20260044229", "21", 0⟩, ⟨"§ 12", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6 d", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "6 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "7 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260060005
