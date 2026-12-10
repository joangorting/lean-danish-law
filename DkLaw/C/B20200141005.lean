import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B19650018105
import DkLaw.D.B19930030205
import DkLaw.D.B20260060505
import DkLaw.D.B20260060705
import DkLaw.D.B20260060905
import DkLaw.D.B20260061805

namespace DkLaw.C.B20200141005
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "72 b", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B19650018105_0 : List ExtParaRef := [⟨"§ 2", "B19650018105", "22", 0⟩]
def expectedExtFaults_B19650018105_0 : List ParaFault := [⟨"§ 2", "B19650018105 § 22", "missing_para"⟩]
theorem ext_verified_B19650018105_0 : checkExtParaRefsTo DkLaw.D.B19650018105.law extRefs_B19650018105_0 = expectedExtFaults_B19650018105_0 := by decide +kernel

def extRefs_B19930030205_0 : List ExtParaRef := [⟨"§ 2", "B19930030205", "19", 0⟩]
def expectedExtFaults_B19930030205_0 : List ParaFault := []
theorem ext_verified_B19930030205_0 : checkExtParaRefsTo DkLaw.D.B19930030205.law extRefs_B19930030205_0 = expectedExtFaults_B19930030205_0 := by decide +kernel

def extRefs_B20260060505_0 : List ExtParaRef := [⟨"§ 2", "B20260060505", "5", 0⟩, ⟨"§ 2", "B20260060505", "8", 1⟩, ⟨"§ 2", "B20260060505", "13", 0⟩, ⟨"§ 2", "B20260060505", "16", 0⟩, ⟨"§ 2", "B20260060505", "19", 0⟩, ⟨"§ 2", "B20260060505", "22", 0⟩]
def expectedExtFaults_B20260060505_0 : List ParaFault := []
theorem ext_verified_B20260060505_0 : checkExtParaRefsTo DkLaw.D.B20260060505.law extRefs_B20260060505_0 = expectedExtFaults_B20260060505_0 := by decide +kernel

def extRefs_B20260060705_0 : List ExtParaRef := [⟨"§ 2", "B20260060705", "43", 0⟩, ⟨"§ 2", "B20260060705", "58", 0⟩]
def expectedExtFaults_B20260060705_0 : List ParaFault := []
theorem ext_verified_B20260060705_0 : checkExtParaRefsTo DkLaw.D.B20260060705.law extRefs_B20260060705_0 = expectedExtFaults_B20260060705_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 2", "B20260060905", "4", 1⟩, ⟨"§ 2", "B20260060905", "7", 1⟩, ⟨"§ 2", "B20260060905", "9", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

def extRefs_B20260061805_0 : List ExtParaRef := [⟨"§ 2", "B20260061805", "10", 0⟩, ⟨"§ 2", "B20260061805", "12", 0⟩]
def expectedExtFaults_B20260061805_0 : List ParaFault := []
theorem ext_verified_B20260061805_0 : checkExtParaRefsTo DkLaw.D.B20260061805.law extRefs_B20260061805_0 = expectedExtFaults_B20260061805_0 := by decide +kernel

end DkLaw.C.B20200141005
