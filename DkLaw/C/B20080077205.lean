import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20220120329

namespace DkLaw.C.B20080077205
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 53, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20220120329", "4", 0⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

end DkLaw.C.B20080077205
