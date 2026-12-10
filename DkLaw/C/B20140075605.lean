import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140075605
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 11", "A20260043229", "101", 3⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260044529", "4", 4⟩, ⟨"§ 2, stk. 2", "A20260044529", "154", 1⟩, ⟨"§ 3", "A20260044529", "48", 2⟩, ⟨"§ 3", "A20260044529", "160", 3⟩, ⟨"§ 7", "A20260044529", "99", 2⟩, ⟨"§ 15", "A20260044529", "99", 2⟩, ⟨"§ 17, stk. 1", "A20260044529", "99", 0⟩, ⟨"§ 17, stk. 2", "A20260044529", "99", 0⟩, ⟨"§ 17, stk. 3", "A20260044529", "99", 0⟩, ⟨"§ 19, stk. 1", "A20260044529", "12", 2⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140075605
