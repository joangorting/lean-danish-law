import DkLaw.Basic
import DkLaw.D.A20150158129

namespace DkLaw.C.B19850031105
open DkLaw

def extRefs_A20150158129_0 : List ExtParaRef := [⟨"§ 3", "A20150158129", "3", 2⟩, ⟨"§ 3", "A20150158129", "9", 2⟩, ⟨"§ 3", "A20150158129", "9", 3⟩, ⟨"§ 3", "A20150158129", "9", 4⟩, ⟨"§ 3", "A20150158129", "9", 5⟩]
def expectedExtFaults_A20150158129_0 : List ParaFault := []
theorem ext_verified_A20150158129_0 : checkExtParaRefsTo DkLaw.D.A20150158129.law extRefs_A20150158129_0 = expectedExtFaults_A20150158129_0 := by decide +kernel

end DkLaw.C.B19850031105
