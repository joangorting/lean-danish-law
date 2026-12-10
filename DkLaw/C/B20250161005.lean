import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.B20250158605

namespace DkLaw.C.B20250161005
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20230033929", "39", 1⟩, ⟨"§ 9, stk. 2", "A20230033929", "39", 1⟩, ⟨"§ 13, stk. 1", "A20230033929", "39", 1⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_B20250158605_0 : List ExtParaRef := [⟨"§ 2", "B20250158605", "4", 2⟩, ⟨"§ 6, stk. 1", "B20250158605", "4", 1⟩]
def expectedExtFaults_B20250158605_0 : List ParaFault := []
theorem ext_verified_B20250158605_0 : checkExtParaRefsTo DkLaw.D.B20250158605.law extRefs_B20250158605_0 = expectedExtFaults_B20250158605_0 := by decide +kernel

end DkLaw.C.B20250161005
