import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.B20260089105

namespace DkLaw.C.B20240045105
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20140045929", "5", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_B20260089105_0 : List ExtParaRef := [⟨"§ 3", "B20260089105", "2", 0⟩]
def expectedExtFaults_B20260089105_0 : List ParaFault := []
theorem ext_verified_B20260089105_0 : checkExtParaRefsTo DkLaw.D.B20260089105.law extRefs_B20260089105_0 = expectedExtFaults_B20260089105_0 := by decide +kernel

end DkLaw.C.B20240045105
