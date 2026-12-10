import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730
import DkLaw.D.A20260028529
import DkLaw.D.A20260038129

namespace DkLaw.C.B20240055905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 17", "A20140043329", "19", 0⟩, ⟨"§ 18", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20260028529", "10", 4⟩, ⟨"§ 8, stk. 2", "A20260028529", "25", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260038129", "66 y", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

end DkLaw.C.B20240055905
