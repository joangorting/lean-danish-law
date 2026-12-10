import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260002329

namespace DkLaw.C.B20210179805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 61, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 62, stk. 2", "A20250129429", "78", 3⟩, ⟨"§ 64, stk. 6", "A20250129429", "78", 3⟩, ⟨"§ 64, stk. 6", "A20250129429", "79", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260002329_0 : List ExtParaRef := [⟨"§ 2", "A20260002329", "6", 1⟩, ⟨"§ 7, stk. 1", "A20260002329", "1", 1⟩, ⟨"§ 11", "A20260002329", "6", 2⟩, ⟨"§ 16", "A20260002329", "6", 2⟩, ⟨"§ 22, stk. 1", "A20260002329", "2", 1⟩, ⟨"§ 23, stk. 1", "A20260002329", "2", 3⟩, ⟨"§ 31, stk. 1", "A20260002329", "2", 1⟩, ⟨"§ 32, stk. 1", "A20260002329", "2", 1⟩, ⟨"§ 41, stk. 1", "A20260002329", "2", 4⟩, ⟨"§ 61, stk. 1", "A20260002329", "2 a", 1⟩, ⟨"§ 61, stk. 1", "A20260002329", "2 a", 3⟩, ⟨"§ 62, stk. 2", "A20260002329", "2 a", 2⟩, ⟨"§ 63, stk. 1", "A20260002329", "2 a", 4⟩, ⟨"§ 63, stk. 2", "A20260002329", "2 a", 4⟩, ⟨"§ 64, stk. 1", "A20260002329", "2 a", 5⟩, ⟨"§ 65", "A20260002329", "3 a", 1⟩, ⟨"§ 66, stk. 1", "A20260002329", "3 a", 2⟩, ⟨"§ 67", "A20260002329", "4", 1⟩, ⟨"§ 68", "A20260002329", "4", 2⟩, ⟨"§ 70, stk. 1", "A20260002329", "3 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260002329", "3 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260002329", "3 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260002329", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20260002329", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20260002329", "11", 0⟩]
def expectedExtFaults_A20260002329_0 : List ParaFault := []
theorem ext_verified_A20260002329_0 : checkExtParaRefsTo DkLaw.D.A20260002329.law extRefs_A20260002329_0 = expectedExtFaults_A20260002329_0 := by decide +kernel

end DkLaw.C.B20210179805
