import DkLaw.Basic
import DkLaw.D.A20210216629

namespace DkLaw.C.B20210132105
open DkLaw

def extRefs_A20210216629_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20210216629", "11", 1⟩, ⟨"§ 15, stk. 3", "A20210216629", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20210216629", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20210216629", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20210216629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20210216629", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20210216629", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20210216629", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20210216629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20210216629", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20210216629", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20210216629", "14", 8⟩, ⟨"Indledning (hjemmel)", "A20210216629", "14", 9⟩, ⟨"Indledning (hjemmel)", "A20210216629", "15", 2⟩]
def expectedExtFaults_A20210216629_0 : List ParaFault := []
theorem ext_verified_A20210216629_0 : checkExtParaRefsTo DkLaw.D.A20210216629.law extRefs_A20210216629_0 = expectedExtFaults_A20210216629_0 := by decide +kernel

end DkLaw.C.B20210132105
