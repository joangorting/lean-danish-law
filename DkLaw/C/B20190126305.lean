import DkLaw.Basic
import DkLaw.D.A20260065829
import DkLaw.D.A20260066729

namespace DkLaw.C.B20190126305
open DkLaw

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 3", "A20260065829", "42", 4⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := []
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2", "A20260066729", "5", 0⟩, ⟨"§ 2", "A20260066729", "7", 0⟩, ⟨"§ 3", "A20260066729", "11", 0⟩, ⟨"§ 4", "A20260066729", "48", 0⟩, ⟨"§ 4", "A20260066729", "49", 0⟩, ⟨"§ 5, stk. 2", "A20260066729", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "3", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20190126305
