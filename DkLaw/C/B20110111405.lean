import DkLaw.Basic
import DkLaw.D.A20230069029
import DkLaw.D.A20230069229

namespace DkLaw.C.B20110111405
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069029", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "16", 4⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069229", "45", 3⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := []
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

end DkLaw.C.B20110111405
