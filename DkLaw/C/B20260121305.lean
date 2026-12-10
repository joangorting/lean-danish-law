import DkLaw.Basic
import DkLaw.D.A20260033829
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260121305
open DkLaw

def extRefs_A20260033829_0 : List ExtParaRef := [⟨"§ 1", "A20260033829", "17", 1⟩, ⟨"§ 12, stk. 1", "A20260033829", "17", 1⟩, ⟨"§ 13, stk. 1", "A20260033829", "17", 1⟩, ⟨"§ 14, stk. 3", "A20260033829", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20260033829", "17", 3⟩]
def expectedExtFaults_A20260033829_0 : List ParaFault := []
theorem ext_verified_A20260033829_0 : checkExtParaRefsTo DkLaw.D.A20260033829.law extRefs_A20260033829_0 = expectedExtFaults_A20260033829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260095329", "9 f", 6⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260121305
