import DkLaw.Basic
import DkLaw.D.A20190092829
import DkLaw.D.A20250099529
import DkLaw.D.A20260064129

namespace DkLaw.C.B20130071805
open DkLaw

def extRefs_A20190092829_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20190092829", "90", 2⟩]
def expectedExtFaults_A20190092829_0 : List ParaFault := []
theorem ext_verified_A20190092829_0 : checkExtParaRefsTo DkLaw.D.A20190092829.law extRefs_A20190092829_0 = expectedExtFaults_A20190092829_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250099529", "42 a", 0⟩, ⟨"§ 6, stk. 2", "A20250099529", "46", 0⟩, ⟨"§ 6, stk. 3", "A20250099529", "47", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 2", "A20260064129", "107", 0⟩, ⟨"§ 2", "A20260064129", "110", 0⟩, ⟨"§ 7", "A20260064129", "164", 0⟩, ⟨"§ 7", "A20260064129", "165", 0⟩, ⟨"§ 9", "A20260064129", "166", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "163 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20130071805
