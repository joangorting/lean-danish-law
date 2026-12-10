import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.B20190153605

namespace DkLaw.C.B20240122105
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20190153605_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20190153605", "3", 1⟩, ⟨"§ 6, stk. 3", "B20190153605", "4", 0⟩]
def expectedExtFaults_B20190153605_0 : List ParaFault := []
theorem ext_verified_B20190153605_0 : checkExtParaRefsTo DkLaw.D.B20190153605.law extRefs_B20190153605_0 = expectedExtFaults_B20190153605_0 := by decide +kernel

end DkLaw.C.B20240122105
