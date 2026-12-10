import DkLaw.Basic
import DkLaw.D.A20240061230

namespace DkLaw.C.B20240116905
open DkLaw

def extRefs_A20240061230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240061230", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20240061230", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20240061230", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20240061230", "32", 2⟩]
def expectedExtFaults_A20240061230_0 : List ParaFault := []
theorem ext_verified_A20240061230_0 : checkExtParaRefsTo DkLaw.D.A20240061230.law extRefs_A20240061230_0 = expectedExtFaults_A20240061230_0 := by decide +kernel

end DkLaw.C.B20240116905
