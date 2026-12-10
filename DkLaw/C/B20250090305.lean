import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250090305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "33 a", 0⟩, ⟨"§ 3, stk. 1", "A20260098229", "33", 2⟩, ⟨"§ 4, stk. 1", "A20260098229", "33 a", 1⟩, ⟨"§ 4, stk. 2", "A20260098229", "33 a", 1⟩, ⟨"§ 4, stk. 2", "A20260098229", "33 a", 4⟩, ⟨"§ 4, stk. 3", "A20260098229", "33 a", 4⟩, ⟨"§ 4, stk. 4", "A20260098229", "33 a", 1⟩, ⟨"§ 4, stk. 4", "A20260098229", "33 a", 5⟩, ⟨"§ 5", "A20260098229", "63", 0⟩, ⟨"§ 15, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 15, stk. 2", "A20260098229", "29", 3⟩, ⟨"§ 17, stk. 3", "A20260098229", "63", 0⟩, ⟨"§ 18", "A20260098229", "43", 3⟩, ⟨"§ 18", "A20260098229", "29", 3⟩, ⟨"§ 20, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 20, stk. 1", "A20260098229", "33", 1⟩, ⟨"§ 20, stk. 2", "A20260098229", "33 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20260098229", "33 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 15, stk. 2", "A20260098229 § 29, stk. 3", "stk_out_of_range"⟩, ⟨"§ 18", "A20260098229 § 29, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250090305
