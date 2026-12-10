import DkLaw.Basic
import DkLaw.D.A20230040730

namespace DkLaw.C.B20250065405
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"§ 32", "A20230040730", "8", 0⟩, ⟨"§ 32", "A20230040730", "15", 1⟩, ⟨"§ 32", "A20230040730", "15", 2⟩, ⟨"§ 32", "A20230040730", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "19", 5⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

end DkLaw.C.B20250065405
