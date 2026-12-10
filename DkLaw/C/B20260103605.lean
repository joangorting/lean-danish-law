import DkLaw.Basic
import DkLaw.D.A20250068129
import DkLaw.D.A20260011929

namespace DkLaw.C.B20260103605
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 1, stk. 7", "A20250068129", "2", 0⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260011929", "13", 1⟩, ⟨"§ 1, stk. 3", "A20260011929", "7 a", 0⟩, ⟨"§ 1, stk. 4", "A20260011929", "10", 3⟩, ⟨"§ 1, stk. 4", "A20260011929", "11", 3⟩, ⟨"§ 1, stk. 4", "A20260011929", "12", 3⟩, ⟨"§ 1, stk. 5", "A20260011929", "7", 1⟩, ⟨"§ 1, stk. 5", "A20260011929", "10", 4⟩, ⟨"§ 1, stk. 5", "A20260011929", "11", 4⟩, ⟨"§ 1, stk. 5", "A20260011929", "12", 4⟩, ⟨"§ 1, stk. 6", "A20260011929", "10", 4⟩, ⟨"§ 1, stk. 6", "A20260011929", "11", 4⟩, ⟨"§ 1, stk. 6", "A20260011929", "12", 4⟩, ⟨"§ 1, stk. 8", "A20260011929", "4", 0⟩, ⟨"§ 4, stk. 1", "A20260011929", "7", 1⟩, ⟨"§ 4, stk. 1", "A20260011929", "12", 4⟩, ⟨"§ 4, stk. 2", "A20260011929", "4", 0⟩, ⟨"§ 4, stk. 3", "A20260011929", "12", 4⟩, ⟨"§ 4, stk. 3", "A20260011929", "7", 6⟩, ⟨"§ 4, stk. 4", "A20260011929", "7", 1⟩, ⟨"§ 4, stk. 4", "A20260011929", "12", 4⟩, ⟨"§ 4, stk. 4", "A20260011929", "7", 6⟩, ⟨"§ 4, stk. 5", "A20260011929", "7", 1⟩, ⟨"§ 4, stk. 5", "A20260011929", "10", 4⟩, ⟨"§ 4, stk. 5", "A20260011929", "11", 4⟩, ⟨"§ 4, stk. 5", "A20260011929", "12", 4⟩, ⟨"§ 4, stk. 6", "A20260011929", "7", 1⟩, ⟨"§ 4, stk. 6", "A20260011929", "10", 4⟩, ⟨"§ 4, stk. 6", "A20260011929", "11", 4⟩, ⟨"§ 4, stk. 6", "A20260011929", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20260011929", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20260011929", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "54", 2⟩, ⟨"Indledning (hjemmel)", "A20260011929", "58", 6⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20260103605
