import DkLaw.Basic
import DkLaw.D.A20190093529
import DkLaw.D.A20240046029

namespace DkLaw.C.B20070124905
open DkLaw

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190093529", "3", 5⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := []
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240046029", "64", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.B20070124905
