import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B20260060905

namespace DkLaw.C.B20260058105
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260044229", "2", 2⟩, ⟨"§ 6, stk. 3", "A20260044229", "15", 0⟩, ⟨"§ 28", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "B20260060905", "4", 0⟩, ⟨"§ 5, stk. 2", "B20260060905", "16", 0⟩, ⟨"§ 22", "B20260060905", "22", 0⟩, ⟨"§ 23, stk. 1", "B20260060905", "18", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

end DkLaw.C.B20260058105
