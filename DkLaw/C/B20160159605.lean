import DkLaw.Basic
import DkLaw.D.A20230039529
import DkLaw.D.A20240069129

namespace DkLaw.C.B20160159605
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20230039529", "8", 1⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"§ 1", "A20240069129", "4", 0⟩, ⟨"§ 1", "A20240069129", "5", 0⟩, ⟨"§ 1", "A20240069129", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240069129", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20240069129", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20240069129", "24", 0⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

end DkLaw.C.B20160159605
