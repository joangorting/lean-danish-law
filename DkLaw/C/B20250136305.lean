import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729
import DkLaw.D.A20230040730
import DkLaw.D.B20250138105
import DkLaw.D.B20260058005

namespace DkLaw.C.B20250136305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 57", "A20140043329", "19", 0⟩, ⟨"§ 58, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 25", "A20190121729", "69", 1⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_B20250138105_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "B20250138105", "26", 0⟩, ⟨"§ 22, stk. 1", "B20250138105", "27", 0⟩, ⟨"§ 22, stk. 2", "B20250138105", "26", 0⟩, ⟨"§ 22, stk. 2", "B20250138105", "27", 0⟩]
def expectedExtFaults_B20250138105_0 : List ParaFault := []
theorem ext_verified_B20250138105_0 : checkExtParaRefsTo DkLaw.D.B20250138105.law extRefs_B20250138105_0 = expectedExtFaults_B20250138105_0 := by decide +kernel

def extRefs_B20260058005_0 : List ExtParaRef := [⟨"§ 4", "B20260058005", "4", 0⟩, ⟨"§ 4", "B20260058005", "21", 0⟩, ⟨"§ 14, stk. 3", "B20260058005", "14", 0⟩, ⟨"§ 14, stk. 3", "B20260058005", "17", 1⟩, ⟨"§ 25", "B20260058005", "6", 0⟩, ⟨"§ 25", "B20260058005", "17", 1⟩]
def expectedExtFaults_B20260058005_0 : List ParaFault := []
theorem ext_verified_B20260058005_0 : checkExtParaRefsTo DkLaw.D.B20260058005.law extRefs_B20260058005_0 = expectedExtFaults_B20260058005_0 := by decide +kernel

end DkLaw.C.B20250136305
