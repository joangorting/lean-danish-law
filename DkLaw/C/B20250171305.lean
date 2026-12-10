import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B20260060905

namespace DkLaw.C.B20250171305
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1", "A20260044229", "59", 0⟩, ⟨"§ 35", "A20260044229", "60", 1⟩, ⟨"§ 47", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "60", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "60", 5⟩, ⟨"Indledning (hjemmel)", "A20260044229", "60", 6⟩, ⟨"Indledning (hjemmel)", "A20260044229", "61", 5⟩, ⟨"Indledning (hjemmel)", "A20260044229", "62", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "62 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 5", "B20260060905", "4", 0⟩, ⟨"§ 5", "B20260060905", "6", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

end DkLaw.C.B20250171305
