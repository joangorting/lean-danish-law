import DkLaw.Basic
import DkLaw.D.A20260040229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20250148705
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260040229", "77 a", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "77 b", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "99 c", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "99 d", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "107 b", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "107 c", 0⟩, ⟨"§ 1, stk. 1", "A20260040229", "107 d", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "77 a", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "77 b", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "99 c", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "99 d", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "107 b", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "107 c", 0⟩, ⟨"§ 2, stk. 1", "A20260040229", "107 d", 0⟩, ⟨"§ 2, stk. 3", "A20260040229", "107 b", 0⟩, ⟨"§ 2, stk. 3", "A20260040229", "107 c", 0⟩, ⟨"§ 2, stk. 3", "A20260040229", "107 b", 1⟩, ⟨"§ 2, stk. 3", "A20260040229", "107 c", 1⟩, ⟨"§ 2, stk. 4", "A20260040229", "77 a", 0⟩, ⟨"§ 2, stk. 4", "A20260040229", "77 b", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "99 c", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "99 d", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "107 b", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "107 c", 0⟩, ⟨"§ 3, stk. 1", "A20260040229", "107 d", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "77 a", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "77 b", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "99 c", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "99 d", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "107 b", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "107 c", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "107 d", 0⟩, ⟨"§ 6", "A20260040229", "99 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260040229", "77 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260040229", "77 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 c", 9⟩, ⟨"Indledning (hjemmel)", "A20260040229", "99 d", 4⟩, ⟨"Indledning (hjemmel)", "A20260040229", "107 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260040229", "107 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260040229", "107 d", 7⟩, ⟨"Indledning (hjemmel)", "A20260040229", "164", 4⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260046429", "26", 4⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20250148705
