import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20170139505
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250125029", "16 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "16 c", 4⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20260089629", "18", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20170139505
