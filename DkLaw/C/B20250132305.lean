import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20250132305
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "333", 0⟩, ⟨"§ 3, stk. 2", "A20260043229", "199", 6⟩, ⟨"§ 20", "A20260043229", "74", 1⟩, ⟨"§ 20", "A20260043229", "74", 2⟩, ⟨"§ 20", "A20260043229", "74", 3⟩, ⟨"§ 22", "A20260043229", "117", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "333 p", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046429", "180 h", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "255", 1⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20250132305
