import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20210128905
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1", "A20230020529", "14", 1⟩, ⟨"§ 1", "A20230020529", "14", 4⟩, ⟨"§ 1", "A20230020529", "14", 5⟩, ⟨"§ 2", "A20230020529", "14", 1⟩, ⟨"§ 3, stk. 1", "A20230020529", "14", 2⟩, ⟨"§ 3, stk. 2", "A20230020529", "16", 0⟩, ⟨"§ 8, stk. 1", "A20230020529", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20230020529", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20230020529", "20", 0⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20210128905
