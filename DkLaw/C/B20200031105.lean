import DkLaw.Basic
import DkLaw.D.A20260043329
import DkLaw.D.A20260046329

namespace DkLaw.C.B20200031105
open DkLaw

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 2", "A20260043329", "11", 1⟩, ⟨"§ 2", "A20260043329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20260043329", "21", 2⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046329", "8", 0⟩, ⟨"§ 1, stk. 1", "A20260046329", "50", 0⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20200031105
