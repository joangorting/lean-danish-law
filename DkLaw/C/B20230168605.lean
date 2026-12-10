import DkLaw.Basic
import DkLaw.D.A20200011529
import DkLaw.D.A20230105029

namespace DkLaw.C.B20230168605
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011529", "5", 0⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "13", 1⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

end DkLaw.C.B20230168605
