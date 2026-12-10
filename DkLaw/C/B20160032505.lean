import DkLaw.Basic
import DkLaw.D.A20250015829
import DkLaw.D.A20260044529

namespace DkLaw.C.B20160032505
open DkLaw

def extRefs_A20250015829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250015829", "1", 1⟩, ⟨"§ 2, stk. 1", "A20250015829", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20250015829", "7", 2⟩]
def expectedExtFaults_A20250015829_0 : List ParaFault := []
theorem ext_verified_A20250015829_0 : checkExtParaRefsTo DkLaw.D.A20250015829.law extRefs_A20250015829_0 = expectedExtFaults_A20250015829_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 5", "A20260044529", "147", 1⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20160032505
