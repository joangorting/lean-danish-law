import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20260084229
import DkLaw.D.B20250144605

namespace DkLaw.C.B20200227605
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260084229", "32 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32 b", 6⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20250144605_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20250144605", "5", 4⟩]
def expectedExtFaults_B20250144605_0 : List ParaFault := [⟨"§ 6, stk. 1", "B20250144605 § 5, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_B20250144605_0 : checkExtParaRefsTo DkLaw.D.B20250144605.law extRefs_B20250144605_0 = expectedExtFaults_B20250144605_0 := by decide +kernel

end DkLaw.C.B20200227605
