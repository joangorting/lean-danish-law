import DkLaw.Basic
import DkLaw.D.B20220112805

namespace DkLaw.C.B20140123105
open DkLaw

def extRefs_B20220112805_0 : List ExtParaRef := [⟨"§ 13", "B20220112805", "1", 0⟩, ⟨"§ 13", "B20220112805", "14", 0⟩, ⟨"§ 13", "B20220112805", "15", 0⟩, ⟨"§ 13", "B20220112805", "16", 0⟩, ⟨"§ 13", "B20220112805", "19", 0⟩]
def expectedExtFaults_B20220112805_0 : List ParaFault := []
theorem ext_verified_B20220112805_0 : checkExtParaRefsTo DkLaw.D.B20220112805.law extRefs_B20220112805_0 = expectedExtFaults_B20220112805_0 := by decide +kernel

end DkLaw.C.B20140123105
