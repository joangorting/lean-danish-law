import DkLaw.Basic
import DkLaw.D.A20250128629
import DkLaw.D.A20260054429

namespace DkLaw.C.A20230027129
open DkLaw

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 3", "A20250128629", "34", 0⟩, ⟨"§ 13, stk. 1", "A20250128629", "37 a", 5⟩, ⟨"§ 22, stk. 1", "A20250128629", "51", 0⟩, ⟨"§ 22, stk. 1", "A20250128629", "53", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := [⟨"§ 22, stk. 1", "A20250128629 § 53", "repealed_para"⟩]
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3", "A20260054429", "35", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20230027129
