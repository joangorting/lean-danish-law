import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20150103805
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154129", "6", 1⟩, ⟨"§ 1, stk. 1", "A20250154129", "6", 2⟩, ⟨"§ 1, stk. 1", "A20250154129", "6", 3⟩, ⟨"§ 1, stk. 1", "A20250154129", "6", 4⟩, ⟨"§ 1, stk. 1", "A20250154129", "6", 5⟩, ⟨"§ 3, stk. 2", "A20250154129", "6", 5⟩, ⟨"§ 5, stk. 1", "A20250154129", "6", 1⟩, ⟨"§ 5, stk. 1", "A20250154129", "6", 2⟩, ⟨"§ 5, stk. 2", "A20250154129", "6", 1⟩, ⟨"§ 5, stk. 2", "A20250154129", "6", 2⟩, ⟨"§ 7", "A20250154129", "6", 0⟩, ⟨"§ 7", "A20250154129", "32", 6⟩, ⟨"Indledning (hjemmel)", "A20250154129", "6", 13⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260043229", "152 b", 4⟩, ⟨"§ 7", "A20260043229", "152 b", 4⟩, ⟨"§ 7", "A20260043229", "152 b", 5⟩, ⟨"§ 7", "A20260043229", "152 b", 6⟩, ⟨"§ 7", "A20260043229", "247 h", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 b", 9⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260043229 § 152 b, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20150103805
