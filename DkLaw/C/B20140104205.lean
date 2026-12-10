import DkLaw.Basic
import DkLaw.D.A20250064929

namespace DkLaw.C.B20140104205
open DkLaw

def extRefs_A20250064929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250064929", "1", 2⟩, ⟨"§ 1, stk. 2", "A20250064929", "6", 7⟩, ⟨"§ 10, stk. 1", "A20250064929", "21", 3⟩, ⟨"§ 10, stk. 2", "A20250064929", "21", 4⟩, ⟨"§ 10, stk. 2", "A20250064929", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250064929", "6", 8⟩]
def expectedExtFaults_A20250064929_0 : List ParaFault := []
theorem ext_verified_A20250064929_0 : checkExtParaRefsTo DkLaw.D.A20250064929.law extRefs_A20250064929_0 = expectedExtFaults_A20250064929_0 := by decide +kernel

end DkLaw.C.B20140104205
