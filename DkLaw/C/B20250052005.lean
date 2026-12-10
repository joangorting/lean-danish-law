import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250052005
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240103129", "41", 2⟩, ⟨"§ 9, stk. 1", "A20240103129", "41", 3⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 1⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 2⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 3⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 4⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 5⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 6⟩, ⟨"§ 9, stk. 1", "A20240103129", "47", 9⟩, ⟨"Indledning (hjemmel)", "A20240103129", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "56", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "84", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "85 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250052005
