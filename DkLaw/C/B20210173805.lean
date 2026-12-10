import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20260095329

namespace DkLaw.C.B20210173805
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240101429", "10", 6⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "42 a", 5⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20210173805
