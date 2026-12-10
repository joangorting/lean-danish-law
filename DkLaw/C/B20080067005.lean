import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20080067005
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250154129", "8", 1⟩, ⟨"§ 3, stk. 3", "A20250154129", "8", 2⟩, ⟨"§ 3, stk. 4", "A20250154129", "8", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260043229", "152 c", 1⟩, ⟨"§ 3, stk. 2", "A20260043229", "152 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "152 h", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20080067005
