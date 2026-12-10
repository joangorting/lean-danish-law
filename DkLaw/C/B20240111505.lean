import DkLaw.Basic
import DkLaw.D.A20180170530

namespace DkLaw.C.B20240111505
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20180170530", "28", 3⟩, ⟨"§ 3, stk. 2", "A20180170530", "49", 0⟩, ⟨"§ 4, stk. 2", "A20180170530", "48", 1⟩, ⟨"§ 5, stk. 2", "A20180170530", "12", 0⟩, ⟨"§ 8, stk. 2", "A20180170530", "49", 0⟩, ⟨"§ 23, stk. 1", "A20180170530", "20", 1⟩, ⟨"§ 23, stk. 2", "A20180170530", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20180170530", "52", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

end DkLaw.C.B20240111505
