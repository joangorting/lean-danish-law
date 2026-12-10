import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529

namespace DkLaw.C.B20250127205
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240114929", "62", 4⟩, ⟨"§ 10", "A20240114929", "59 b", 1⟩, ⟨"§ 10", "A20240114929", "59 b", 2⟩, ⟨"§ 11, stk. 1", "A20240114929", "59 b", 1⟩, ⟨"§ 12, stk. 1", "A20240114929", "59 b", 2⟩, ⟨"§ 13", "A20240114929", "59 b", 1⟩, ⟨"§ 16, stk. 3", "A20240114929", "62", 4⟩, ⟨"§ 20, stk. 3", "A20240114929", "10 a", 1⟩, ⟨"§ 24, stk. 2", "A20240114929", "62", 6⟩, ⟨"§ 24, stk. 2", "A20240114929", "62", 7⟩, ⟨"§ 24, stk. 3", "A20240114929", "62", 0⟩, ⟨"§ 24, stk. 4", "A20240114929", "62", 0⟩, ⟨"§ 25, stk. 1", "A20240114929", "62", 0⟩, ⟨"§ 30, stk. 1", "A20240114929", "20", 0⟩, ⟨"§ 30, stk. 2", "A20240114929", "20", 1⟩, ⟨"§ 39, stk. 1", "A20240114929", "62", 6⟩, ⟨"§ 41, stk. 1", "A20240114929", "59 b", 1⟩, ⟨"§ 41, stk. 1", "A20240114929", "59 b", 2⟩, ⟨"§ 42, stk. 1", "A20240114929", "62", 1⟩, ⟨"§ 42, stk. 1", "A20240114929", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "52 c", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "52 c", 4⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "56 e", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "57", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "58", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "58", 4⟩, ⟨"Indledning (hjemmel)", "A20240114929", "59", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "59", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "59 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "59 b", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "62 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "69 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "71 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 45", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

end DkLaw.C.B20250127205
