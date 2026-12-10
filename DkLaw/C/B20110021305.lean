import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260028529

namespace DkLaw.C.B20110021305
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 17", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260028529", "44", 1⟩, ⟨"§ 3, stk. 2", "A20260028529", "14", 4⟩, ⟨"§ 9, stk. 1", "A20260028529", "47 c", 0⟩, ⟨"§ 9, stk. 1", "A20260028529", "47 d", 0⟩, ⟨"§ 11, stk. 1", "A20260028529", "47 c", 0⟩, ⟨"§ 11, stk. 1", "A20260028529", "47 d", 0⟩, ⟨"§ 11, stk. 1", "A20260028529", "9", 0⟩, ⟨"§ 11, stk. 1", "A20260028529", "47 e", 1⟩, ⟨"§ 11, stk. 2", "A20260028529", "47 c", 0⟩, ⟨"§ 11, stk. 2", "A20260028529", "47 c", 3⟩, ⟨"§ 13, stk. 4", "A20260028529", "47 c", 0⟩, ⟨"§ 13, stk. 5", "A20260028529", "47 d", 0⟩, ⟨"§ 14, stk. 2", "A20260028529", "47", 8⟩, ⟨"§ 14, stk. 2", "A20260028529", "42 a", 0⟩, ⟨"§ 15, stk. 1", "A20260028529", "47", 9⟩, ⟨"§ 15, stk. 1", "A20260028529", "47 e", 4⟩, ⟨"§ 15, stk. 1", "A20260028529", "42 g", 2⟩, ⟨"§ 15, stk. 2", "A20260028529", "47 b", 2⟩, ⟨"§ 15, stk. 2", "A20260028529", "47 c", 0⟩, ⟨"§ 15, stk. 2", "A20260028529", "47 d", 0⟩, ⟨"§ 16", "A20260028529", "47", 0⟩, ⟨"§ 16", "A20260028529", "47 b", 2⟩, ⟨"§ 16", "A20260028529", "47 c", 3⟩, ⟨"§ 16", "A20260028529", "47 d", 0⟩, ⟨"§ 16", "A20260028529", "43", 2⟩, ⟨"§ 18", "A20260028529", "47 c", 0⟩, ⟨"§ 18", "A20260028529", "47 d", 0⟩, ⟨"§ 23, stk. 2", "A20260028529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20260028529", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 f", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20110021305
