import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240110605
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "13", 0⟩, ⟨"§ 1", "A20240114929", "13 c", 0⟩, ⟨"§ 4", "A20240114929", "12", 0⟩, ⟨"§ 6, stk. 2", "A20240114929", "13 b", 0⟩, ⟨"§ 9", "A20240114929", "13 d", 0⟩, ⟨"§ 11", "A20240114929", "13 d", 0⟩, ⟨"§ 11", "A20240114929", "13", 0⟩, ⟨"§ 11", "A20240114929", "13 a", 0⟩, ⟨"§ 13, stk. 3", "A20240114929", "13 b", 6⟩, ⟨"§ 13, stk. 3", "A20240114929", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "16", 4⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"§ 13, stk. 3", "A20240114929 § 4, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260084229", "26 a", 0⟩, ⟨"§ 7, stk. 2", "A20260084229", "26 a", 0⟩, ⟨"§ 9", "A20260084229", "26 a", 0⟩, ⟨"§ 9", "A20260084229", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "26 a", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240110605
