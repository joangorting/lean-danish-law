import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729
import DkLaw.D.A20230040730
import DkLaw.D.B20230171105
import DkLaw.D.B20240094405

namespace DkLaw.C.B20230142605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 37, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 37, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 38, stk. 1", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 25", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_B20230171105_0 : List ExtParaRef := [⟨"§ 19, stk. 4", "B20230171105", "7", 0⟩]
def expectedExtFaults_B20230171105_0 : List ParaFault := []
theorem ext_verified_B20230171105_0 : checkExtParaRefsTo DkLaw.D.B20230171105.law extRefs_B20230171105_0 = expectedExtFaults_B20230171105_0 := by decide +kernel

def extRefs_B20240094405_0 : List ExtParaRef := [⟨"§ 2", "B20240094405", "4", 0⟩, ⟨"§ 2", "B20240094405", "18", 0⟩, ⟨"§ 2", "B20240094405", "13", 0⟩, ⟨"§ 2", "B20240094405", "14", 1⟩, ⟨"§ 5, stk. 3", "B20240094405", "14", 1⟩, ⟨"§ 19, stk. 3", "B20240094405", "14", 1⟩, ⟨"§ 20, stk. 1", "B20240094405", "14", 1⟩, ⟨"§ 20, stk. 2", "B20240094405", "14", 1⟩, ⟨"§ 25", "B20240094405", "6", 0⟩, ⟨"§ 25", "B20240094405", "14", 1⟩, ⟨"§ 26", "B20240094405", "14", 1⟩]
def expectedExtFaults_B20240094405_0 : List ParaFault := []
theorem ext_verified_B20240094405_0 : checkExtParaRefsTo DkLaw.D.B20240094405.law extRefs_B20240094405_0 = expectedExtFaults_B20240094405_0 := by decide +kernel

end DkLaw.C.B20230142605
