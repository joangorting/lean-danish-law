import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20150042205
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260098229", "38", 1⟩, ⟨"§ 6", "A20260098229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "37", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "42", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20150042205
