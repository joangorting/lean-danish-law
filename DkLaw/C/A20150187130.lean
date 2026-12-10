import DkLaw.Basic
import DkLaw.D.A20140057929

namespace DkLaw.C.A20150187130
open DkLaw

def extRefs_A20140057929_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20140057929", "11", 0⟩]
def expectedExtFaults_A20140057929_0 : List ParaFault := []
theorem ext_verified_A20140057929_0 : checkExtParaRefsTo DkLaw.D.A20140057929.law extRefs_A20140057929_0 = expectedExtFaults_A20140057929_0 := by decide +kernel

end DkLaw.C.A20150187130
