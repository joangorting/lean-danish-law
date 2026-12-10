import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730
import DkLaw.D.A20230069029

namespace DkLaw.C.B20240026505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20230040730", "8", 0⟩, ⟨"§ 30, stk. 1", "A20230040730", "15", 1⟩, ⟨"§ 30, stk. 1", "A20230040730", "15", 2⟩, ⟨"§ 30, stk. 1", "A20230040730", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "20", 1⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20230069029", "4", 0⟩, ⟨"§ 13", "A20230069029", "39", 0⟩, ⟨"§ 15, stk. 1", "A20230069029", "3", 0⟩, ⟨"§ 15, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 15, stk. 3", "A20230069029", "4", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20240026505
