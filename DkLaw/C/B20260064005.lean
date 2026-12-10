import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730
import DkLaw.D.A20230104129

namespace DkLaw.C.B20260064005
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 26, stk. 1", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 52", "A20230040730", "8", 0⟩, ⟨"§ 52", "A20230040730", "15", 1⟩, ⟨"§ 52", "A20230040730", "15", 2⟩, ⟨"§ 52", "A20230040730", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20230104129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230104129", "8", 0⟩]
def expectedExtFaults_A20230104129_0 : List ParaFault := []
theorem ext_verified_A20230104129_0 : checkExtParaRefsTo DkLaw.D.A20230104129.law extRefs_A20230104129_0 = expectedExtFaults_A20230104129_0 := by decide +kernel

end DkLaw.C.B20260064005
