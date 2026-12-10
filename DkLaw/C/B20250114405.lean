import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20250114405
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 2", "A20230020529", "86", 0⟩, ⟨"§ 8, stk. 3", "A20230020529", "120", 1⟩, ⟨"§ 12, stk. 2", "A20230020529", "120", 1⟩, ⟨"§ 22, stk. 1", "A20230020529", "120", 1⟩, ⟨"§ 23, stk. 1", "A20230020529", "120", 1⟩, ⟨"§ 23, stk. 1", "A20230020529", "86", 1⟩, ⟨"§ 23, stk. 2", "A20230020529", "120", 1⟩, ⟨"§ 24", "A20230020529", "120", 1⟩, ⟨"§ 25, stk. 1", "A20230020529", "8", 3⟩, ⟨"§ 25, stk. 1", "A20230020529", "12", 2⟩, ⟨"§ 25, stk. 1", "A20230020529", "22", 0⟩, ⟨"§ 25, stk. 1", "A20230020529", "24", 0⟩, ⟨"§ 25, stk. 1", "A20230020529", "130", 1⟩, ⟨"§ 25, stk. 1", "A20230020529", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "86", 4⟩, ⟨"Indledning (hjemmel)", "A20230020529", "99", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "121", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "124", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := [⟨"§ 25, stk. 1", "A20230020529 § 8", "repealed_para"⟩]
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20250114405
