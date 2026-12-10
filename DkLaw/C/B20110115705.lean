import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230105229

namespace DkLaw.C.B20110115705
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230105229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105229", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20230105229", "11", 3⟩]
def expectedExtFaults_A20230105229_0 : List ParaFault := []
theorem ext_verified_A20230105229_0 : checkExtParaRefsTo DkLaw.D.A20230105229.law extRefs_A20230105229_0 = expectedExtFaults_A20230105229_0 := by decide +kernel

end DkLaw.C.B20110115705
