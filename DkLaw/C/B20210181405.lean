import DkLaw.Basic
import DkLaw.D.A20200011429

namespace DkLaw.C.B20210181405
open DkLaw

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 19", "A20200011429", "8", 0⟩, ⟨"§ 19", "A20200011429", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20200011429", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

end DkLaw.C.B20210181405
