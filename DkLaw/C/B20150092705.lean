import DkLaw.Basic
import DkLaw.D.B20220112805

namespace DkLaw.C.B20150092705
open DkLaw

def extRefs_B20220112805_0 : List ExtParaRef := [⟨"§ 10", "B20220112805", "1", 0⟩, ⟨"§ 10", "B20220112805", "15", 0⟩, ⟨"§ 10", "B20220112805", "16", 0⟩, ⟨"§ 10", "B20220112805", "17", 0⟩, ⟨"§ 10", "B20220112805", "20", 0⟩]
def expectedExtFaults_B20220112805_0 : List ParaFault := []
theorem ext_verified_B20220112805_0 : checkExtParaRefsTo DkLaw.D.B20220112805.law extRefs_B20220112805_0 = expectedExtFaults_B20220112805_0 := by decide +kernel

end DkLaw.C.B20150092705
