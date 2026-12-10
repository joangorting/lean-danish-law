import DkLaw.Basic
import DkLaw.D.A20260040229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20190096005
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260040229", "156", 3⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 1", "A20260046429", "1", 4⟩, ⟨"§ 1", "A20260046429", "213", 7⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20190096005
