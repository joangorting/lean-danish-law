import DkLaw.Basic
import DkLaw.D.A20260046429

namespace DkLaw.C.B20210121405
open DkLaw

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 2", "A20260046429", "24", 0⟩, ⟨"§ 2", "A20260046429", "25", 0⟩, ⟨"§ 2", "A20260046429", "26", 1⟩, ⟨"§ 2", "A20260046429", "26", 3⟩, ⟨"§ 2", "A20260046429", "27", 1⟩, ⟨"§ 2", "A20260046429", "27", 3⟩, ⟨"§ 2", "A20260046429", "38", 0⟩, ⟨"§ 2", "A20260046429", "40", 0⟩, ⟨"§ 2", "A20260046429", "30", 0⟩, ⟨"§ 2", "A20260046429", "38", 1⟩, ⟨"§ 2", "A20260046429", "39", 1⟩, ⟨"§ 2", "A20260046429", "40", 1⟩, ⟨"§ 2", "A20260046429", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "257", 1⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20210121405
