import DkLaw.Basic
import DkLaw.D.A19220014930

namespace DkLaw.C.A19260011630
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 1", "A19220014930", "38", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

end DkLaw.C.A19260011630
