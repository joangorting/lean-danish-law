import DkLaw.Basic
import DkLaw.D.A20190093529
import DkLaw.D.A20210006329

namespace DkLaw.C.B20250093605
open DkLaw

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20190093529", "15", 0⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := []
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20210006329", "24", 3⟩, ⟨"§ 1, stk. 3", "A20210006329", "24", 2⟩, ⟨"§ 2, stk. 2", "A20210006329", "24", 3⟩, ⟨"§ 2, stk. 2", "A20210006329", "24", 2⟩, ⟨"§ 3, stk. 2", "A20210006329", "13", 0⟩, ⟨"§ 4, stk. 1", "A20210006329", "24", 3⟩, ⟨"§ 5, stk. 2", "A20210006329", "24", 3⟩, ⟨"§ 5, stk. 2", "A20210006329", "24", 2⟩, ⟨"§ 6, stk. 1", "A20210006329", "3", 0⟩, ⟨"§ 6, stk. 1", "A20210006329", "4", 0⟩, ⟨"§ 6, stk. 3", "A20210006329", "28", 0⟩, ⟨"§ 9", "A20210006329", "21", 2⟩, ⟨"§ 10", "A20210006329", "20", 2⟩, ⟨"§ 12, stk. 1", "A20210006329", "24", 3⟩, ⟨"§ 13, stk. 2", "A20210006329", "24", 1⟩, ⟨"§ 14", "A20210006329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20210006329", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20210006329", "23 c", 3⟩, ⟨"Indledning (hjemmel)", "A20210006329", "24", 6⟩, ⟨"Indledning (hjemmel)", "A20210006329", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20210006329", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20210006329", "26", 4⟩, ⟨"Indledning (hjemmel)", "A20210006329", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20210006329", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20210006329", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20210006329", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20210006329", "35", 1⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210006329 § 26, stk. 2", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20210006329 § 26, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20210006329 § 26, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

end DkLaw.C.B20250093605
