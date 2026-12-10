import DkLaw.Basic
import DkLaw.D.A20200023729

namespace DkLaw.C.B20140094205
open DkLaw

def extRefs_A20200023729_0 : List ExtParaRef := [⟨"§ 1", "A20200023729", "2", 0⟩, ⟨"§ 2", "A20200023729", "3", 0⟩, ⟨"§ 3", "A20200023729", "4", 0⟩, ⟨"§ 4", "A20200023729", "5", 0⟩]
def expectedExtFaults_A20200023729_0 : List ParaFault := [⟨"§ 4", "A20200023729 § 5", "repealed_para"⟩]
theorem ext_verified_A20200023729_0 : checkExtParaRefsTo DkLaw.D.A20200023729.law extRefs_A20200023729_0 = expectedExtFaults_A20200023729_0 := by decide +kernel

end DkLaw.C.B20140094205
