import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20210229805
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 41, stk. 1", "A20230020529", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 d", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10 h", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "37", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "117", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20210229805
