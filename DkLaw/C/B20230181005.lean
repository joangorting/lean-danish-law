import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20230181005
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1", "A20240100829", "54", 6⟩, ⟨"§ 1", "A20240100829", "54 a", 2⟩, ⟨"§ 1", "A20240100829", "55", 5⟩, ⟨"§ 1", "A20240100829", "83", 2⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20230181005
