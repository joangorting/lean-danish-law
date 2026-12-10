import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B19940051805
import DkLaw.D.B20260058105
import DkLaw.D.B20260060705
import DkLaw.D.B20260060905
import DkLaw.D.B20260061805

namespace DkLaw.C.B20260058205
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260044229", "2", 2⟩, ⟨"§ 49", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260044229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "40", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B19940051805_0 : List ExtParaRef := [⟨"§ 29", "B19940051805", "4", 2⟩]
def expectedExtFaults_B19940051805_0 : List ParaFault := []
theorem ext_verified_B19940051805_0 : checkExtParaRefsTo DkLaw.D.B19940051805.law extRefs_B19940051805_0 = expectedExtFaults_B19940051805_0 := by decide +kernel

def extRefs_B20260058105_0 : List ExtParaRef := [⟨"§ 7", "B20260058105", "13", 0⟩, ⟨"§ 7", "B20260058105", "14", 0⟩]
def expectedExtFaults_B20260058105_0 : List ParaFault := []
theorem ext_verified_B20260058105_0 : checkExtParaRefsTo DkLaw.D.B20260058105.law extRefs_B20260058105_0 = expectedExtFaults_B20260058105_0 := by decide +kernel

def extRefs_B20260060705_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "B20260060705", "26", 0⟩]
def expectedExtFaults_B20260060705_0 : List ParaFault := []
theorem ext_verified_B20260060705_0 : checkExtParaRefsTo DkLaw.D.B20260060705.law extRefs_B20260060705_0 = expectedExtFaults_B20260060705_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "B20260060905", "18", 0⟩, ⟨"§ 21", "B20260060905", "16", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

def extRefs_B20260061805_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "B20260061805", "27", 0⟩]
def expectedExtFaults_B20260061805_0 : List ParaFault := [⟨"§ 25, stk. 2", "B20260061805 § 27", "missing_para"⟩]
theorem ext_verified_B20260061805_0 : checkExtParaRefsTo DkLaw.D.B20260061805.law extRefs_B20260061805_0 = expectedExtFaults_B20260061805_0 := by decide +kernel

end DkLaw.C.B20260058205
