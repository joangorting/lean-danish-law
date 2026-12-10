import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20260098429

namespace DkLaw.C.B20180129905
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240001229", "29", 0⟩, ⟨"§ 9, stk. 2", "A20240001229", "35", 0⟩, ⟨"§ 9, stk. 2", "A20240001229", "29", 4⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "31", 0⟩, ⟨"§ 1, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 3, stk. 1", "A20260098429", "31", 6⟩, ⟨"§ 4, stk. 1", "A20260098429", "31", 6⟩, ⟨"§ 6, stk. 1", "A20260098429", "31 c", 0⟩, ⟨"§ 7, stk. 4", "A20260098429", "12", 0⟩, ⟨"§ 8", "A20260098429", "31 a", 0⟩, ⟨"§ 10, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 11", "A20260098429", "31 a", 7⟩, ⟨"§ 11", "A20260098429", "31 a", 8⟩, ⟨"§ 11", "A20260098429", "31 a", 9⟩, ⟨"§ 13", "A20260098429", "31 a", 10⟩, ⟨"§ 13", "A20260098429", "31 a", 11⟩, ⟨"§ 15", "A20260098429", "31 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260098429", "31 b", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20180129905
