import DkLaw.Basic
import DkLaw.D.A20200128129

namespace DkLaw.C.B20180097805
open DkLaw

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200128129", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20200128129", "5", 15⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

end DkLaw.C.B20180097805
