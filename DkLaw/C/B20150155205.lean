import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20150155205
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20230020529", "24", 0⟩, ⟨"§ 8, stk. 1", "A20230020529", "74", 0⟩, ⟨"§ 8, stk. 2", "A20230020529", "24", 0⟩, ⟨"§ 8, stk. 2", "A20230020529", "74", 0⟩, ⟨"§ 15, stk. 2", "A20230020529", "123", 2⟩, ⟨"§ 17, stk. 1", "A20230020529", "24", 0⟩, ⟨"§ 17, stk. 1", "A20230020529", "74", 0⟩, ⟨"§ 17, stk. 1", "A20230020529", "11", 0⟩, ⟨"§ 18, stk. 1", "A20230020529", "11", 0⟩, ⟨"§ 21", "A20230020529", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "82", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20150155205
