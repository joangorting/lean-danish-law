import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20250154129
import DkLaw.D.A20260028529
import DkLaw.D.A20260043229
import DkLaw.D.B20170041505

namespace DkLaw.C.B20220080705
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 16", "A20220034130", "21", 0⟩, ⟨"§ 16", "A20220034130", "22", 0⟩, ⟨"§ 16", "A20220034130", "22", 2⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250154129", "18 a", 2⟩, ⟨"§ 3, stk. 1", "A20250154129", "33 a", 4⟩, ⟨"§ 3, stk. 1", "A20250154129", "33 b", 4⟩, ⟨"§ 3, stk. 2", "A20250154129", "18 a", 3⟩, ⟨"§ 3, stk. 2", "A20250154129", "33 a", 5⟩, ⟨"§ 3, stk. 2", "A20250154129", "33 b", 5⟩, ⟨"§ 25, stk. 1", "A20250154129", "14", 3⟩, ⟨"§ 32", "A20250154129", "14", 3⟩, ⟨"§ 33, stk. 2", "A20250154129", "33 d", 1⟩, ⟨"Indledning (hjemmel)", "A20250154129", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20250154129", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20250154129", "33 f", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260028529", "37", 0⟩, ⟨"§ 1, stk. 5", "A20260028529", "37 a", 0⟩, ⟨"§ 7, stk. 2", "A20260028529", "37", 0⟩, ⟨"§ 7, stk. 2", "A20260028529", "37 a", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260043229", "152 a", 2⟩, ⟨"§ 33, stk. 2", "A20260043229", "152 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_B20170041505_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "B20170041505", "2", 1⟩]
def expectedExtFaults_B20170041505_0 : List ParaFault := []
theorem ext_verified_B20170041505_0 : checkExtParaRefsTo DkLaw.D.B20170041505.law extRefs_B20170041505_0 = expectedExtFaults_B20170041505_0 := by decide +kernel

end DkLaw.C.B20220080705
