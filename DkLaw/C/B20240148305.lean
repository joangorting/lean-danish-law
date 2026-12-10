import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20240148305
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20230020529", "36 d", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36 d", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36 e", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36 e", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20240148305
