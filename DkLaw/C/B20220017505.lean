import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220017505
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "65", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "65 a", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "66", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "65", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "65 a", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "66", 0⟩, ⟨"§ 3, stk. 1", "A20260098229", "65", 3⟩, ⟨"§ 3, stk. 1", "A20260098229", "65 a", 3⟩, ⟨"§ 3, stk. 1", "A20260098229", "66", 5⟩, ⟨"§ 3, stk. 1", "A20260098229", "66", 6⟩, ⟨"§ 3, stk. 2", "A20260098229", "66", 6⟩, ⟨"§ 3, stk. 2", "A20260098229", "65", 3⟩, ⟨"§ 6, stk. 1", "A20260098229", "66", 0⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 1⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 4⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 5⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 6⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 7⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 8⟩, ⟨"§ 6, stk. 2", "A20260098229", "60", 9⟩, ⟨"§ 14, stk. 1", "A20260098229", "65 a", 2⟩, ⟨"§ 14, stk. 3", "A20260098229", "65 a", 1⟩, ⟨"§ 14, stk. 3", "A20260098229", "65 a", 2⟩, ⟨"§ 17, stk. 1", "A20260098229", "65", 0⟩, ⟨"§ 17, stk. 1", "A20260098229", "65 a", 2⟩, ⟨"§ 17, stk. 1", "A20260098229", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "65", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "65 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "66", 7⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220017505
