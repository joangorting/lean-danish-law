import DkLaw.Basic
import DkLaw.D.A20180170530
import DkLaw.D.A20260066729

namespace DkLaw.C.B20220119505
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 1", "A20180170530", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20180170530", "12", 2⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260066729", "15", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20220119505
