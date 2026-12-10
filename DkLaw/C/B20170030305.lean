import DkLaw.Basic
import DkLaw.D.A20170028730

namespace DkLaw.C.B20170030305
open DkLaw

def extRefs_A20170028730_0 : List ExtParaRef := [⟨"§ 2", "A20170028730", "2", 0⟩, ⟨"§ 2", "A20170028730", "3", 0⟩, ⟨"§ 5", "A20170028730", "10", 3⟩, ⟨"§ 5", "A20170028730", "11", 0⟩, ⟨"§ 12, stk. 4", "A20170028730", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170028730", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20170028730", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20170028730", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20170028730", "20", 4⟩]
def expectedExtFaults_A20170028730_0 : List ParaFault := []
theorem ext_verified_A20170028730_0 : checkExtParaRefsTo DkLaw.D.A20170028730.law extRefs_A20170028730_0 = expectedExtFaults_A20170028730_0 := by decide +kernel

end DkLaw.C.B20170030305
