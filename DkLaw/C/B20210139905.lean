import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B20210210705
import DkLaw.D.B20260058105
import DkLaw.D.B20260060905

namespace DkLaw.C.B20210139905
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044229", "2", 2⟩, ⟨"§ 33", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20210210705_0 : List ExtParaRef := [⟨"§ 15", "B20210210705", "31", 0⟩]
def expectedExtFaults_B20210210705_0 : List ParaFault := []
theorem ext_verified_B20210210705_0 : checkExtParaRefsTo DkLaw.D.B20210210705.law extRefs_B20210210705_0 = expectedExtFaults_B20210210705_0 := by decide +kernel

def extRefs_B20260058105_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20260058105", "8", 0⟩]
def expectedExtFaults_B20260058105_0 : List ParaFault := []
theorem ext_verified_B20260058105_0 : checkExtParaRefsTo DkLaw.D.B20260058105.law extRefs_B20260058105_0 = expectedExtFaults_B20260058105_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "B20260060905", "16", 0⟩, ⟨"§ 23, stk. 1", "B20260060905", "18", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

end DkLaw.C.B20210139905
