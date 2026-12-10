import DkLaw.Basic
import DkLaw.D.A20250118429
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250181005
open DkLaw

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20250118429", "36", 0⟩, ⟨"§ 23, stk. 1", "A20250118429", "4", 1⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260054429", "72 e", 3⟩, ⟨"§ 23, stk. 1", "A20260054429", "72 c", 6⟩, ⟨"§ 29, stk. 1", "A20260054429", "6", 1⟩, ⟨"§ 30, stk. 4", "A20260054429", "6 b", 1⟩, ⟨"§ 34, stk. 1", "A20260054429", "72 e", 3⟩, ⟨"§ 34, stk. 1", "A20260054429", "72 e", 0⟩, ⟨"§ 34, stk. 2", "A20260054429", "72 f", 0⟩, ⟨"§ 34, stk. 2", "A20260054429", "72 e", 6⟩, ⟨"§ 34, stk. 3", "A20260054429", "72 e", 6⟩, ⟨"§ 35", "A20260054429", "73", 1⟩, ⟨"§ 39, stk. 1", "A20260054429", "85 d", 1⟩, ⟨"§ 39, stk. 2", "A20260054429", "89", 0⟩, ⟨"§ 40, stk. 1", "A20260054429", "39", 1⟩, ⟨"§ 40, stk. 1", "A20260054429", "85 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "72 a", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250181005
