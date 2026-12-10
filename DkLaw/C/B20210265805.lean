import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210265805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20140045929", "5", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "22", 8⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210265805
