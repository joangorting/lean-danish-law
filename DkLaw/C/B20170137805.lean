import DkLaw.Basic
import DkLaw.D.A20240033529

namespace DkLaw.C.B20170137805
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240033529", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240033529", "49", 0⟩, ⟨"§ 3", "A20240033529", "19", 2⟩, ⟨"§ 3", "A20240033529", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "61", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20170137805
