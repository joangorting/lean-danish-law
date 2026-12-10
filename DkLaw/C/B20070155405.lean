import DkLaw.Basic
import DkLaw.D.A20210134729

namespace DkLaw.C.B20070155405
open DkLaw

def extRefs_A20210134729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210134729", "23", 2⟩, ⟨"§ 1, stk. 1", "A20210134729", "23", 3⟩, ⟨"§ 1, stk. 1", "A20210134729", "23", 4⟩, ⟨"§ 1, stk. 1", "A20210134729", "23", 5⟩, ⟨"§ 1, stk. 1", "A20210134729", "23", 6⟩, ⟨"Indledning (hjemmel)", "A20210134729", "22", 6⟩]
def expectedExtFaults_A20210134729_0 : List ParaFault := []
theorem ext_verified_A20210134729_0 : checkExtParaRefsTo DkLaw.D.A20210134729.law extRefs_A20210134729_0 = expectedExtFaults_A20210134729_0 := by decide +kernel

end DkLaw.C.B20070155405
