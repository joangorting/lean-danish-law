import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260106105
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20140045929", "3", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "48 a", 1⟩, ⟨"§ 3", "A20260084229", "48 a", 3⟩, ⟨"§ 4", "A20260084229", "49 c", 1⟩, ⟨"§ 5", "A20260084229", "49 g", 1⟩, ⟨"§ 5", "A20260084229", "49 g", 2⟩, ⟨"§ 7", "A20260084229", "48 d", 0⟩, ⟨"§ 7", "A20260084229", "45 f", 0⟩, ⟨"§ 7", "A20260084229", "45 g", 0⟩, ⟨"§ 9", "A20260084229", "49 c", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "48 g", 4⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260106105
