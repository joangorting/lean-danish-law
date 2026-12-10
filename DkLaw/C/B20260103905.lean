import DkLaw.Basic
import DkLaw.D.A20250108029
import DkLaw.D.A20260066729
import DkLaw.D.A20260066829

namespace DkLaw.C.B20260103905
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250108029", "10", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260066729", "81", 1⟩, ⟨"Indledning (hjemmel)", "A20260066729", "59", 4⟩, ⟨"Indledning (hjemmel)", "A20260066729", "81", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 2", "A20260066829", "2", 1⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

end DkLaw.C.B20260103905
