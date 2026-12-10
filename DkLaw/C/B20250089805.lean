import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250089805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "43", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "40 a", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "63", 0⟩, ⟨"§ 8, stk. 1", "A20250129429", "86", 3⟩, ⟨"§ 8, stk. 2", "A20250129429", "86", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20250129829", "998", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260098229", "48", 2⟩, ⟨"§ 1, stk. 2", "A20260098229", "50 a", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "82", 1⟩, ⟨"§ 2, stk. 3", "A20260098229", "95", 1⟩, ⟨"§ 6, stk. 1", "A20260098229", "82", 2⟩, ⟨"§ 6, stk. 1", "A20260098229", "95", 2⟩, ⟨"§ 9", "A20260098229", "101", 4⟩, ⟨"§ 9", "A20260098229", "101", 2⟩, ⟨"§ 12, stk. 1", "A20260098229", "101", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "85", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "98", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "102", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250089805
