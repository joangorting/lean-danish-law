import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20250129429

namespace DkLaw.C.B20150014605
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160117829", "22", 6⟩, ⟨"Indledning (hjemmel)", "A20160117829", "30", 2⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20250129429", "4", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20150014605
