import DkLaw.Basic
import DkLaw.D.A20230068529

namespace DkLaw.C.B20160086605
open DkLaw

def extRefs_A20230068529_0 : List ExtParaRef := [⟨"§ 11", "A20230068529", "14", 1⟩, ⟨"§ 11", "A20230068529", "14", 2⟩, ⟨"§ 11", "A20230068529", "14", 3⟩, ⟨"§ 11", "A20230068529", "14", 4⟩, ⟨"§ 11", "A20230068529", "14", 5⟩, ⟨"§ 12, stk. 1", "A20230068529", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20230068529", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230068529", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20230068529", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20230068529", "29", 3⟩]
def expectedExtFaults_A20230068529_0 : List ParaFault := []
theorem ext_verified_A20230068529_0 : checkExtParaRefsTo DkLaw.D.A20230068529.law extRefs_A20230068529_0 = expectedExtFaults_A20230068529_0 := by decide +kernel

end DkLaw.C.B20160086605
