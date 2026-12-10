import DkLaw.Basic
import DkLaw.D.A20210006429

namespace DkLaw.C.B20160082305
open DkLaw

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210006429", "4", 4⟩, ⟨"§ 6, stk. 1", "A20210006429", "7", 0⟩, ⟨"§ 7, stk. 1", "A20210006429", "7", 4⟩, ⟨"§ 7, stk. 2", "A20210006429", "7", 4⟩, ⟨"§ 9, stk. 2", "A20210006429", "3", 4⟩, ⟨"§ 10", "A20210006429", "23 b", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20210006429", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20210006429", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "23 b", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

end DkLaw.C.B20160082305
