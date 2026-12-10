import DkLaw.Basic
import DkLaw.D.A20250005230
import DkLaw.D.A20250020629

namespace DkLaw.C.B20260075605
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250005230", "35", 3⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 3", "A20250020629", "3 b", 0⟩, ⟨"§ 3", "A20250020629", "11", 1⟩, ⟨"§ 3", "A20250020629", "9", 3⟩, ⟨"§ 3", "A20250020629", "18", 3⟩, ⟨"§ 3", "A20250020629", "10", 3⟩, ⟨"§ 3", "A20250020629", "10 a", 2⟩, ⟨"§ 3", "A20250020629", "19", 2⟩, ⟨"§ 9", "A20250020629", "51", 3⟩, ⟨"Indledning (hjemmel)", "A20250020629", "33", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := [⟨"§ 3", "A20250020629 § 18, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

end DkLaw.C.B20260075605
