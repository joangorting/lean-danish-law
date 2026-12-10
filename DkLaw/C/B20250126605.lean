import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20250020629

namespace DkLaw.C.B20250126605
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 7", "A20250005230", "44", 5⟩, ⟨"Indledning (hjemmel)", "A20250005230", "48", 2⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "44", 4⟩, ⟨"§ 1, stk. 1", "A20250020629", "44", 5⟩, ⟨"§ 7", "A20250020629", "44", 5⟩, ⟨"Indledning (hjemmel)", "A20250020629", "47", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20250126605
