import DkLaw.Basic
import DkLaw.D.A20250128629
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260063105
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 3", "A20250128629", "10 b", 0⟩, ⟨"§ 9, stk. 1", "A20250128629", "10 b", 0⟩, ⟨"§ 9, stk. 2", "A20250128629", "10 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "10 c", 8⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3", "A20260054429", "19 a", 0⟩, ⟨"§ 9, stk. 1", "A20260054429", "19 a", 0⟩, ⟨"§ 9, stk. 2", "A20260054429", "19 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "19 d", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260063105
