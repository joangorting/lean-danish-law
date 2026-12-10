import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20200028005
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1", "A20230020529", "102", 1⟩, ⟨"§ 1", "A20230020529", "102", 2⟩, ⟨"§ 2, stk. 1", "A20230020529", "103", 0⟩, ⟨"§ 2, stk. 2", "A20230020529", "103", 0⟩, ⟨"§ 5, stk. 5", "A20230020529", "103", 0⟩, ⟨"§ 24, stk. 2", "A20230020529", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "103", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "106", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20200028005
