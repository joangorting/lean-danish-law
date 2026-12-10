import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.B20160156705

namespace DkLaw.C.B20210134905
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "35", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20160156705_0 : List ExtParaRef := [⟨"§ 2", "B20160156705", "13", 0⟩]
def expectedExtFaults_B20160156705_0 : List ParaFault := []
theorem ext_verified_B20160156705_0 : checkExtParaRefsTo DkLaw.D.B20160156705.law extRefs_B20160156705_0 = expectedExtFaults_B20160156705_0 := by decide +kernel

end DkLaw.C.B20210134905
