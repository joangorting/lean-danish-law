import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140101305
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260043229", "106", 0⟩, ⟨"§ 2, stk. 4", "A20260043229", "107", 0⟩, ⟨"§ 3", "A20260043229", "106", 3⟩, ⟨"§ 11", "A20260043229", "106", 4⟩, ⟨"§ 14", "A20260043229", "106", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "106", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260043229 § 106, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 3", "A20260044529", "22", 1⟩, ⟨"§ 3", "A20260044529", "23", 1⟩, ⟨"§ 3", "A20260044529", "24", 0⟩, ⟨"§ 11", "A20260044529", "4", 4⟩, ⟨"§ 13, stk. 1", "A20260044529", "4", 4⟩, ⟨"§ 13, stk. 2", "A20260044529", "4", 5⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140101305
