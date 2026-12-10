import DkLaw.Basic
import DkLaw.D.A20260033829
import DkLaw.D.A20260095329

namespace DkLaw.C.B20180022805
open DkLaw

def extRefs_A20260033829_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20260033829", "17", 1⟩]
def expectedExtFaults_A20260033829_0 : List ParaFault := []
theorem ext_verified_A20260033829_0 : checkExtParaRefsTo DkLaw.D.A20260033829.law extRefs_A20260033829_0 = expectedExtFaults_A20260033829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "9 f", 1⟩, ⟨"§ 1", "A20260095329", "9 f", 6⟩, ⟨"§ 2", "A20260095329", "9 f", 1⟩, ⟨"§ 8, stk. 1", "A20260095329", "9 f", 1⟩, ⟨"§ 15, stk. 3", "A20260095329", "9 f", 1⟩, ⟨"§ 16", "A20260095329", "9 f", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 f", 10⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20180022805
