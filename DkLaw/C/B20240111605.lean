import DkLaw.Basic
import DkLaw.D.A20180170530
import DkLaw.D.A20250129429

namespace DkLaw.C.B20240111605
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 2", "A20180170530", "50", 1⟩, ⟨"§ 13, stk. 1", "A20180170530", "50", 2⟩, ⟨"§ 15", "A20180170530", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20180170530", "52", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250129429", "57", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20240111605
