import DkLaw.Basic
import DkLaw.D.A20190013229
import DkLaw.D.A20250122829

namespace DkLaw.C.B20120025605
open DkLaw

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 1", "A20190013229", "6 a", 2⟩, ⟨"§ 2, stk. 3", "A20190013229", "6 a", 2⟩, ⟨"§ 3", "A20190013229", "6 a", 0⟩, ⟨"§ 3", "A20190013229", "6 c", 0⟩, ⟨"Indledning (hjemmel)", "A20190013229", "6 a", 6⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20120025605
