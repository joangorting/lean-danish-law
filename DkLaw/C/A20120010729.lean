import DkLaw.Basic
import DkLaw.D.A20190009029

namespace DkLaw.C.A20120010729
open DkLaw

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"§ 5", "A20190009029", "19", 0⟩, ⟨"§ 5", "A20190009029", "23", 0⟩, ⟨"§ 6", "A20190009029", "26", 0⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := []
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

end DkLaw.C.A20120010729
