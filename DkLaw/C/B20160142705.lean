import DkLaw.Basic
import DkLaw.D.A20160115629
import DkLaw.D.A20230042429

namespace DkLaw.C.B20160142705
open DkLaw

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160115629", "32", 0⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := []
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20230042429", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230042429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20230042429", "17 g", 2⟩, ⟨"Indledning (hjemmel)", "A20230042429", "21", 2⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B20160142705
