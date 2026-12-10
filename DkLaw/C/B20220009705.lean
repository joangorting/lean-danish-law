import DkLaw.Basic
import DkLaw.D.B20260083005

namespace DkLaw.C.B20220009705
open DkLaw

def extRefs_B20260083005_0 : List ExtParaRef := [⟨"§ 5", "B20260083005", "2", 1⟩]
def expectedExtFaults_B20260083005_0 : List ParaFault := []
theorem ext_verified_B20260083005_0 : checkExtParaRefsTo DkLaw.D.B20260083005.law extRefs_B20260083005_0 = expectedExtFaults_B20260083005_0 := by decide +kernel

end DkLaw.C.B20220009705
