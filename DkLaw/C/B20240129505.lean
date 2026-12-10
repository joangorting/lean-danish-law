import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729
import DkLaw.D.A20230040730
import DkLaw.D.B20240129705
import DkLaw.D.B20250102405

namespace DkLaw.C.B20240129505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 56", "A20140043329", "19", 0⟩, ⟨"§ 57, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 25", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_B20240129705_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "B20240129705", "26", 0⟩, ⟨"§ 22, stk. 1", "B20240129705", "27", 0⟩, ⟨"§ 22, stk. 2", "B20240129705", "26", 0⟩, ⟨"§ 22, stk. 2", "B20240129705", "27", 0⟩]
def expectedExtFaults_B20240129705_0 : List ParaFault := []
theorem ext_verified_B20240129705_0 : checkExtParaRefsTo DkLaw.D.B20240129705.law extRefs_B20240129705_0 = expectedExtFaults_B20240129705_0 := by decide +kernel

def extRefs_B20250102405_0 : List ExtParaRef := [⟨"§ 4", "B20250102405", "4", 0⟩, ⟨"§ 4", "B20250102405", "21", 0⟩, ⟨"§ 14, stk. 3", "B20250102405", "14", 0⟩, ⟨"§ 14, stk. 3", "B20250102405", "17", 1⟩, ⟨"§ 25", "B20250102405", "6", 0⟩, ⟨"§ 25", "B20250102405", "17", 1⟩]
def expectedExtFaults_B20250102405_0 : List ParaFault := []
theorem ext_verified_B20250102405_0 : checkExtParaRefsTo DkLaw.D.B20250102405.law extRefs_B20250102405_0 = expectedExtFaults_B20250102405_0 := by decide +kernel

end DkLaw.C.B20240129505
