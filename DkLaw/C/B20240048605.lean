import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.A20260066729

namespace DkLaw.C.B20240048605
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 2", "A20260044229", "75", 1⟩, ⟨"§ 2", "A20260044229", "75", 4⟩, ⟨"§ 9, stk. 2", "A20260044229", "75", 6⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "86", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := [⟨"§ 9, stk. 2", "A20260044229 § 75, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2", "A20260066729", "7", 0⟩, ⟨"§ 7", "A20260066729", "35", 6⟩, ⟨"§ 9, stk. 2", "A20260066729", "35", 5⟩, ⟨"Indledning (hjemmel)", "A20260066729", "35", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20240048605
