import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730
import DkLaw.D.A20240092729

namespace DkLaw.C.B20240129605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 32", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 8", "A20240092729", "3", 0⟩, ⟨"§ 8", "A20240092729", "4", 0⟩, ⟨"§ 12, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 12, stk. 1", "A20240092729", "4", 0⟩, ⟨"§ 13, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 13, stk. 1", "A20240092729", "4", 0⟩, ⟨"§ 16, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 16, stk. 1", "A20240092729", "4", 0⟩, ⟨"§ 16, stk. 2", "A20240092729", "3", 0⟩, ⟨"§ 17, stk. 3", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20240129605
