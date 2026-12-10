import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20250118429
import DkLaw.D.B20090137205

namespace DkLaw.C.A20260072330
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 6", "A20090038430", "3", 1⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20250118429_0 : List ExtParaRef := [⟨"§ 6", "A20250118429", "8", 1⟩, ⟨"§ 6", "A20250118429", "17", 1⟩]
def expectedExtFaults_A20250118429_0 : List ParaFault := []
theorem ext_verified_A20250118429_0 : checkExtParaRefsTo DkLaw.D.A20250118429.law extRefs_A20250118429_0 = expectedExtFaults_A20250118429_0 := by decide +kernel

def extRefs_B20090137205_0 : List ExtParaRef := [⟨"§ 6", "B20090137205", "3", 1⟩, ⟨"§ 6", "B20090137205", "4", 2⟩]
def expectedExtFaults_B20090137205_0 : List ParaFault := []
theorem ext_verified_B20090137205_0 : checkExtParaRefsTo DkLaw.D.B20090137205.law extRefs_B20090137205_0 = expectedExtFaults_B20090137205_0 := by decide +kernel

end DkLaw.C.A20260072330
