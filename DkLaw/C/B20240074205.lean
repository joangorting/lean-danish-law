import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240074205
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "13 f", 1⟩, ⟨"§ 2", "A20240114929", "11 a", 1⟩, ⟨"§ 2", "A20240114929", "13 e", 1⟩, ⟨"§ 2", "A20240114929", "13 f", 1⟩, ⟨"§ 3, stk. 3", "A20240114929", "52 a", 1⟩, ⟨"§ 5, stk. 2", "A20240114929", "11 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "13 f", 4⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "24 a", 1⟩, ⟨"§ 2", "A20260084229", "24 a", 1⟩, ⟨"§ 5, stk. 1", "A20260084229", "24 a", 1⟩, ⟨"§ 5, stk. 2", "A20260084229", "24 a", 1⟩, ⟨"§ 5, stk. 4", "A20260084229", "24 a", 0⟩, ⟨"§ 6", "A20260084229", "24 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "24 a", 5⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240074205
