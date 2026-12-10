import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260060905
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 28", "A20260044229", "81", 0⟩, ⟨"§ 30", "A20260044229", "84", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260060905
