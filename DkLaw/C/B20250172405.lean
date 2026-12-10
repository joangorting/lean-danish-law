import DkLaw.Basic
import DkLaw.D.A20260095329
import DkLaw.D.B20200145705

namespace DkLaw.C.B20250172405
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260095329", "17", 1⟩, ⟨"§ 1, stk. 3", "A20260095329", "17", 2⟩, ⟨"§ 1, stk. 3", "A20260095329", "17", 3⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20200145705_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "B20200145705", "31", 2⟩, ⟨"§ 1, stk. 3", "B20200145705", "31", 3⟩]
def expectedExtFaults_B20200145705_0 : List ParaFault := []
theorem ext_verified_B20200145705_0 : checkExtParaRefsTo DkLaw.D.B20200145705.law extRefs_B20200145705_0 = expectedExtFaults_B20200145705_0 := by decide +kernel

end DkLaw.C.B20250172405
