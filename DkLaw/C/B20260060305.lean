import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260044229
import DkLaw.D.B20260060705
import DkLaw.D.B20260060905

namespace DkLaw.C.B20260060305
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044229", "2", 2⟩, ⟨"§ 22", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260044229", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20260060705_0 : List ExtParaRef := [⟨"§ 5", "B20260060705", "11", 1⟩]
def expectedExtFaults_B20260060705_0 : List ParaFault := []
theorem ext_verified_B20260060705_0 : checkExtParaRefsTo DkLaw.D.B20260060705.law extRefs_B20260060705_0 = expectedExtFaults_B20260060705_0 := by decide +kernel

def extRefs_B20260060905_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20260060905", "4", 0⟩, ⟨"§ 3, stk. 1", "B20260060905", "6", 0⟩, ⟨"§ 9", "B20260060905", "23", 0⟩]
def expectedExtFaults_B20260060905_0 : List ParaFault := []
theorem ext_verified_B20260060905_0 : checkExtParaRefsTo DkLaw.D.B20260060905.law extRefs_B20260060905_0 = expectedExtFaults_B20260060905_0 := by decide +kernel

end DkLaw.C.B20260060305
