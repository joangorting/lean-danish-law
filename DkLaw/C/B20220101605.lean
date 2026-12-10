import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220101605
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20250129829", "777", 0⟩, ⟨"§ 33, stk. 1", "A20250129829", "777", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "38", 1⟩, ⟨"§ 1, stk. 2", "A20260098229", "38", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "38", 1⟩, ⟨"§ 1, stk. 4", "A20260098229", "110", 1⟩, ⟨"§ 1, stk. 4", "A20260098229", "110", 2⟩, ⟨"§ 16, stk. 4", "A20260098229", "67", 0⟩, ⟨"§ 17", "A20260098229", "42", 3⟩, ⟨"§ 19, stk. 1", "A20260098229", "63", 1⟩, ⟨"§ 19, stk. 2", "A20260098229", "63", 1⟩, ⟨"§ 20, stk. 3", "A20260098229", "110", 1⟩, ⟨"§ 20, stk. 3", "A20260098229", "110", 2⟩, ⟨"§ 22, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 23, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 26, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 30", "A20260098229", "39", 0⟩, ⟨"§ 30", "A20260098229", "42", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "38", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "42", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220101605
