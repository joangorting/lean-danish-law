import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230040730

namespace DkLaw.C.B20240013305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 36, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 36, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20230040730", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

end DkLaw.C.B20240013305
