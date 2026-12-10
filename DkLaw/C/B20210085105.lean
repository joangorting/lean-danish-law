import DkLaw.Basic
import DkLaw.D.A20200218730

namespace DkLaw.C.B20210085105
open DkLaw

def extRefs_A20200218730_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20200218730", "2", 1⟩, ⟨"§ 9, stk. 1", "A20200218730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200218730", "2", 5⟩]
def expectedExtFaults_A20200218730_0 : List ParaFault := []
theorem ext_verified_A20200218730_0 : checkExtParaRefsTo DkLaw.D.A20200218730.law extRefs_A20200218730_0 = expectedExtFaults_A20200218730_0 := by decide +kernel

end DkLaw.C.B20210085105
