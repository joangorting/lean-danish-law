import DkLaw.Basic
import DkLaw.D.A20230040730

namespace DkLaw.C.B20250152805
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20230040730", "8", 0⟩, ⟨"§ 24, stk. 1", "A20230040730", "15", 1⟩, ⟨"§ 24, stk. 1", "A20230040730", "15", 2⟩, ⟨"§ 24, stk. 1", "A20230040730", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

end DkLaw.C.B20250152805
