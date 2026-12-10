import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20200014529
import DkLaw.D.A20230040730
import DkLaw.D.A20250129429

namespace DkLaw.C.B20250094805
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 68, stk. 1", "A20200014529", "11", 0⟩, ⟨"§ 68, stk. 1", "A20200014529", "12", 0⟩, ⟨"§ 68, stk. 1", "A20200014529", "15", 0⟩, ⟨"§ 68, stk. 1", "A20200014529", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20200014529", "5", 3⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "24", 4⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 68, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 68, stk. 3", "A20250129429", "152 c", 0⟩, ⟨"§ 68, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20250094805
