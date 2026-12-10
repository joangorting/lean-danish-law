import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260003705
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "2", 1⟩, ⟨"§ 1, stk. 2", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260084229", "32", 2⟩, ⟨"§ 2", "A20260084229", "32", 2⟩, ⟨"§ 3, stk. 1", "A20260084229", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "32 b", 8⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260003705
