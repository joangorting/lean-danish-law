import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260097629

namespace DkLaw.C.A20260064429
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260066729", "9", 0⟩, ⟨"§ 7, stk. 3", "A20260066729", "9", 0⟩, ⟨"§ 29, stk. 1", "A20260066729", "25", 1⟩, ⟨"§ 30, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 30, stk. 3", "A20260066729", "55", 0⟩, ⟨"§ 32, stk. 3", "A20260066729", "55", 0⟩, ⟨"§ 33, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 33, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 43, stk. 2", "A20260066729", "55", 0⟩, ⟨"§ 52, stk. 6", "A20260066729", "48", 6⟩, ⟨"§ 52, stk. 6", "A20260066729", "55", 0⟩, ⟨"§ 53, stk. 8", "A20260066729", "55", 0⟩, ⟨"§ 55", "A20260066729", "51", 0⟩, ⟨"§ 62, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 64, stk. 1", "A20260066729", "55", 0⟩, ⟨"§ 65", "A20260066729", "60", 1⟩, ⟨"§ 71", "A20260066729", "55", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 50", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20260064429
