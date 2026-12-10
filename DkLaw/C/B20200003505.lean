import DkLaw.Basic
import DkLaw.D.B20200006605

namespace DkLaw.C.B20200003505
open DkLaw

def extRefs_B20200006605_0 : List ExtParaRef := [⟨"§ 4", "B20200006605", "3", 4⟩]
def expectedExtFaults_B20200006605_0 : List ParaFault := []
theorem ext_verified_B20200006605_0 : checkExtParaRefsTo DkLaw.D.B20200006605.law extRefs_B20200006605_0 = expectedExtFaults_B20200006605_0 := by decide +kernel

end DkLaw.C.B20200003505
