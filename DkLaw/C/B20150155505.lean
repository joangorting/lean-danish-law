import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20150155505
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20230020529", "86", 0⟩, ⟨"§ 1, stk. 4", "A20230020529", "89", 3⟩, ⟨"§ 2, stk. 1", "A20230020529", "88", 0⟩, ⟨"§ 2, stk. 1", "A20230020529", "89", 0⟩, ⟨"§ 3, stk. 1", "A20230020529", "90", 0⟩, ⟨"§ 6, stk. 1", "A20230020529", "92", 0⟩, ⟨"§ 6, stk. 4", "A20230020529", "92", 4⟩, ⟨"§ 7, stk. 1", "A20230020529", "93", 0⟩, ⟨"§ 7, stk. 1", "A20230020529", "94", 0⟩, ⟨"§ 8, stk. 1", "A20230020529", "95", 0⟩, ⟨"§ 8, stk. 5", "A20230020529", "96", 0⟩, ⟨"§ 9, stk. 1", "A20230020529", "97", 0⟩, ⟨"§ 10", "A20230020529", "97", 4⟩, ⟨"§ 20, stk. 2", "A20230020529", "130", 1⟩, ⟨"§ 20, stk. 2", "A20230020529", "121", 1⟩, ⟨"§ 24, stk. 3", "A20230020529", "120", 2⟩, ⟨"§ 24, stk. 4", "A20230020529", "99", 2⟩, ⟨"§ 27", "A20230020529", "95", 0⟩, ⟨"§ 27", "A20230020529", "96", 0⟩, ⟨"§ 29, stk. 1", "A20230020529", "130", 0⟩, ⟨"§ 29, stk. 1", "A20230020529", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "91", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "93", 4⟩, ⟨"Indledning (hjemmel)", "A20230020529", "99", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "101", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "121", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "121", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20150155505
