import DkLaw.Basic
import DkLaw.D.A20170000929
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260060105
open DkLaw

def extRefs_A20170000929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170000929", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20170000929", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20170000929", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20170000929", "17 a", 1⟩, ⟨"Indledning (hjemmel)", "A20170000929", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170000929", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20170000929", "36", 4⟩]
def expectedExtFaults_A20170000929_0 : List ParaFault := []
theorem ext_verified_A20170000929_0 : checkExtParaRefsTo DkLaw.D.A20170000929.law extRefs_A20170000929_0 = expectedExtFaults_A20170000929_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 33", "A20260044229", "21", 0⟩, ⟨"§ 38", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "44", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260060105
