import DkLaw.Basic
import DkLaw.D.A20200011429

namespace DkLaw.C.B20210107605
open DkLaw

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20200011429", "10", 0⟩, ⟨"§ 38, stk. 1", "A20200011429", "9", 2⟩, ⟨"§ 38, stk. 1", "A20200011429", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

end DkLaw.C.B20210107605
