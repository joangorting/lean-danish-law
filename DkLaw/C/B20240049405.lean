import DkLaw.Basic
import DkLaw.D.A20260064429
import DkLaw.D.A20260066729

namespace DkLaw.C.B20240049405
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260064429", "52", 6⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066729", "48", 6⟩, ⟨"§ 1, stk. 1", "A20260066729", "52", 1⟩, ⟨"§ 1, stk. 2", "A20260066729", "88", 0⟩, ⟨"§ 2, stk. 1", "A20260066729", "18 e", 3⟩, ⟨"§ 2, stk. 1", "A20260066729", "48", 5⟩, ⟨"§ 2, stk. 2", "A20260066729", "18 e", 3⟩, ⟨"§ 2, stk. 3", "A20260066729", "18 e", 3⟩, ⟨"§ 2, stk. 4", "A20260066729", "48", 6⟩, ⟨"§ 2, stk. 4", "A20260066729", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "48", 6⟩, ⟨"Indledning (hjemmel)", "A20260066729", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "60", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "88", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20240049405
