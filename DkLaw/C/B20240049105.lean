import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.B20240049605

namespace DkLaw.C.B20240049105
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "45 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240049605_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "B20240049605", "28", 0⟩, ⟨"§ 7, stk. 3", "B20240049605", "35", 0⟩]
def expectedExtFaults_B20240049605_0 : List ParaFault := []
theorem ext_verified_B20240049605_0 : checkExtParaRefsTo DkLaw.D.B20240049605.law extRefs_B20240049605_0 = expectedExtFaults_B20240049605_0 := by decide +kernel

end DkLaw.C.B20240049105
