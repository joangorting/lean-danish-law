import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20240015229

namespace DkLaw.C.B20160014005
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20170100229", "2", 9⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20240015229", "23", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

end DkLaw.C.B20160014005
