import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250139305
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240103129", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "70", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3", "A20260054429", "10", 0⟩, ⟨"§ 4, stk. 2", "A20260054429", "10", 0⟩, ⟨"§ 13, stk. 3", "A20260054429", "12", 0⟩, ⟨"§ 36, stk. 6", "A20260054429", "50", 3⟩, ⟨"§ 40", "A20260054429", "12", 0⟩, ⟨"§ 44, stk. 1", "A20260054429", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "10", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "10", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "20", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "26", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "27 d", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250139305
