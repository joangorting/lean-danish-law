import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20220098905
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240115029", "18 d", 4⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20220098905
