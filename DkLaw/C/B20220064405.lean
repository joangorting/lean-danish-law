import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20260098429

namespace DkLaw.C.B20220064405
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 7", "A20240001229", "14", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "32", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "32", 5⟩, ⟨"§ 6", "A20260098429", "32", 1⟩, ⟨"§ 6", "A20260098429", "32", 6⟩, ⟨"§ 6", "A20260098429", "8", 2⟩, ⟨"§ 6", "A20260098429", "32", 3⟩, ⟨"§ 9, stk. 1", "A20260098429", "32", 5⟩, ⟨"§ 10, stk. 1", "A20260098429", "32", 5⟩, ⟨"Indledning (hjemmel)", "A20260098429", "32", 5⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20220064405
