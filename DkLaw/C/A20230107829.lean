import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260066229

namespace DkLaw.C.A20230107829
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 16", "A20250129829", "456 r", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20260066229", "3", 2⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.A20230107829
