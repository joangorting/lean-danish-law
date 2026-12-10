import DkLaw.Basic
import DkLaw.D.A20250069630
import DkLaw.D.A20260043329

namespace DkLaw.C.B20250079105
open DkLaw

def extRefs_A20250069630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250069630", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20250069630", "24", 4⟩]
def expectedExtFaults_A20250069630_0 : List ParaFault := []
theorem ext_verified_A20250069630_0 : checkExtParaRefsTo DkLaw.D.A20250069630.law extRefs_A20250069630_0 = expectedExtFaults_A20250069630_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20260043329", "48", 1⟩, ⟨"§ 8, stk. 3", "A20260043329", "48", 1⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20250079105
