import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B20260060905

namespace DkLaw.C.B20220042805
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260044229", "2", 0⟩, ⟨"§ 3, stk. 2", "A20260044229", "2", 3⟩, ⟨"§ 3, stk. 3", "A20260044229", "3", 0⟩, ⟨"§ 119", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 115", "B20260060905", "4", 0⟩, ⟨"§ 115", "B20260060905", "6", 0⟩, ⟨"§ 115", "B20260060905", "6 a", 0⟩, ⟨"§ 115", "B20260060905", "6 c", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := [⟨"§ 115", "B20260060905 § 6 a", "missing_para"⟩, ⟨"§ 115", "B20260060905 § 6 c", "missing_para"⟩]
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

end DkLaw.C.B20220042805
