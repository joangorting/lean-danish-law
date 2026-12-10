import DkLaw.Basic
import DkLaw.D.A20250174129

namespace DkLaw.C.B20070002505
open DkLaw

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 2", "A20250174129", "33", 1⟩, ⟨"§ 2", "A20250174129", "33", 2⟩, ⟨"§ 2", "A20250174129", "36", 2⟩, ⟨"§ 2", "A20250174129", "70", 4⟩, ⟨"§ 2", "A20250174129", "70", 5⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

end DkLaw.C.B20070002505
