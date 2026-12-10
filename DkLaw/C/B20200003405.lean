import DkLaw.Basic
import DkLaw.D.B20200006605

namespace DkLaw.C.B20200003405
open DkLaw

def extRefs_B20200006605_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20200006605", "1", 0⟩, ⟨"§ 5, stk. 1", "B20200006605", "23", 1⟩, ⟨"§ 7", "B20200006605", "23", 1⟩]
def expectedExtFaults_B20200006605_0 : List ParaFault := []
theorem ext_verified_B20200006605_0 : checkExtParaRefsTo DkLaw.D.B20200006605.law extRefs_B20200006605_0 = expectedExtFaults_B20200006605_0 := by decide +kernel

end DkLaw.C.B20200003405
