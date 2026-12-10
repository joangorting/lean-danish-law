import DkLaw.Basic
import DkLaw.D.A20260044829
import DkLaw.D.A20260045329

namespace DkLaw.C.B20240175905
open DkLaw

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044829", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260044829", "9", 4⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260045329", "20 d", 4⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20240175905
