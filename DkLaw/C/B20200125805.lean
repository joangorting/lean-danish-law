import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20260080529

namespace DkLaw.C.B20200125805
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20210068629", "5", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080529", "12", 6⟩, ⟨"§ 1, stk. 2", "A20260080529", "12", 1⟩, ⟨"§ 2, stk. 1", "A20260080529", "12", 1⟩, ⟨"§ 2, stk. 2", "A20260080529", "12", 1⟩, ⟨"§ 2, stk. 3", "A20260080529", "12", 6⟩, ⟨"§ 3, stk. 1", "A20260080529", "12", 2⟩, ⟨"§ 3, stk. 1", "A20260080529", "12", 3⟩, ⟨"§ 3, stk. 1", "A20260080529", "12", 4⟩, ⟨"§ 4, stk. 2", "A20260080529", "12 a", 0⟩, ⟨"§ 4, stk. 3", "A20260080529", "12", 2⟩, ⟨"§ 4, stk. 3", "A20260080529", "12", 3⟩, ⟨"§ 4, stk. 3", "A20260080529", "12", 4⟩, ⟨"§ 5, stk. 5", "A20260080529", "12", 8⟩, ⟨"§ 6, stk. 1", "A20260080529", "12", 1⟩, ⟨"§ 7, stk. 1", "A20260080529", "12", 7⟩, ⟨"§ 7, stk. 8", "A20260080529", "12", 8⟩, ⟨"§ 8, stk. 1", "A20260080529", "2", 0⟩, ⟨"§ 8, stk. 1", "A20260080529", "12", 7⟩, ⟨"§ 11, stk. 1", "A20260080529", "12", 2⟩, ⟨"§ 11, stk. 1", "A20260080529", "12", 4⟩, ⟨"§ 11, stk. 2", "A20260080529", "12", 10⟩, ⟨"§ 11, stk. 3", "A20260080529", "12", 11⟩, ⟨"§ 11, stk. 4", "A20260080529", "12", 12⟩, ⟨"§ 11, stk. 4", "A20260080529", "12", 1⟩, ⟨"§ 16, stk. 2", "A20260080529", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20260080529", "12 b", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20200125805
