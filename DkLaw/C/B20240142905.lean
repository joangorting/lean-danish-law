import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20240142905
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 2", "A20230020529", "24", 0⟩, ⟨"§ 2", "A20230020529", "25", 0⟩, ⟨"§ 2", "A20230020529", "27", 2⟩, ⟨"§ 3, stk. 1", "A20230020529", "54", 0⟩, ⟨"§ 3, stk. 2", "A20230020529", "54", 1⟩, ⟨"§ 3, stk. 2", "A20230020529", "54", 3⟩, ⟨"§ 3, stk. 2", "A20230020529", "55", 1⟩, ⟨"§ 3, stk. 2", "A20230020529", "55", 2⟩, ⟨"§ 3, stk. 2", "A20230020529", "55", 3⟩, ⟨"§ 4", "A20230020529", "54", 2⟩, ⟨"§ 5, stk. 1", "A20230020529", "54", 2⟩, ⟨"§ 5, stk. 2", "A20230020529", "55", 1⟩, ⟨"§ 5, stk. 2", "A20230020529", "55", 2⟩, ⟨"§ 6, stk. 1", "A20230020529", "56", 2⟩, ⟨"§ 7, stk. 1", "A20230020529", "56", 2⟩, ⟨"§ 11, stk. 1", "A20230020529", "60", 0⟩, ⟨"§ 39, stk. 3", "A20230020529", "64", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "50", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "56", 5⟩, ⟨"Indledning (hjemmel)", "A20230020529", "56", 6⟩, ⟨"Indledning (hjemmel)", "A20230020529", "63", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "64", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "109", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "112 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "117 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20240142905
