import DkLaw.Basic
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229

namespace DkLaw.C.B20220076805
open DkLaw

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"§ 6", "A20250154229", "2 d", 3⟩, ⟨"§ 11, stk. 5", "A20250154229", "2 i", 1⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 6", "A20260043229", "152 a", 2⟩, ⟨"§ 11, stk. 5", "A20260043229", "152 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20220076805
