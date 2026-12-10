import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20190121729
import DkLaw.D.A20230040730
import DkLaw.D.B20260110605

namespace DkLaw.C.B20260109305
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

def extRefs_B20260110605_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "B20260110605", "26", 0⟩, ⟨"§ 22, stk. 1", "B20260110605", "27", 0⟩, ⟨"§ 22, stk. 2", "B20260110605", "26", 0⟩, ⟨"§ 22, stk. 2", "B20260110605", "27", 0⟩]
def expectedExtFaults_B20260110605_0 : List ParaFault := []
theorem ext_verified_B20260110605_0 : checkExtParaRefsTo DkLaw.D.B20260110605.law extRefs_B20260110605_0 = expectedExtFaults_B20260110605_0 := by decide +kernel

end DkLaw.C.B20260109305
