import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250090405
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "60", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 3⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 4⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 5⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 6⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 7⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 8⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 9⟩, ⟨"§ 1, stk. 1", "A20260098229", "60", 10⟩, ⟨"§ 1, stk. 1", "A20260098229", "60 a", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "60 a", 2⟩, ⟨"§ 1, stk. 2", "A20260098229", "60", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "60 a", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "60", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "60 a", 0⟩, ⟨"§ 3", "A20260098229", "60 a", 0⟩, ⟨"§ 9, stk. 1", "A20260098229", "60", 0⟩, ⟨"§ 9, stk. 2", "A20260098229", "60 a", 0⟩, ⟨"§ 10, stk. 1", "A20260098229", "60", 3⟩, ⟨"§ 10, stk. 1", "A20260098229", "60", 10⟩, ⟨"§ 12, stk. 1", "A20260098229", "60", 1⟩, ⟨"§ 12, stk. 1", "A20260098229", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "60", 11⟩, ⟨"Indledning (hjemmel)", "A20260098229", "60 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250090405
