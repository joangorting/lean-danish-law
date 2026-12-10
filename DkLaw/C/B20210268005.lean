import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260045329

namespace DkLaw.C.B20210268005
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260001329", "16 a", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 2", "A20260045329", "43", 2⟩, ⟨"§ 7", "A20260045329", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260045329", "43", 4⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.B20210268005
