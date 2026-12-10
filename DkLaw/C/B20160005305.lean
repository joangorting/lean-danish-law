import DkLaw.Basic
import DkLaw.D.A20150187130

namespace DkLaw.C.B20160005305
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20150187130", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20150187130", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20150187130", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20150187130", "17", 2⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

end DkLaw.C.B20160005305
