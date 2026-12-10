import DkLaw.Basic
import DkLaw.D.A20160040930

namespace DkLaw.C.B20210111605
open DkLaw

def extRefs_A20160040930_0 : List ExtParaRef := [⟨"§ 3", "A20160040930", "11", 1⟩, ⟨"§ 3", "A20160040930", "11", 2⟩, ⟨"§ 8, stk. 1", "A20160040930", "10", 0⟩, ⟨"§ 10, stk. 1", "A20160040930", "11", 1⟩, ⟨"§ 10, stk. 1", "A20160040930", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20160040930", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20160040930", "10", 4⟩, ⟨"Indledning (hjemmel)", "A20160040930", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20160040930", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20160040930", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20160040930", "21", 3⟩]
def expectedExtFaults_A20160040930_0 : List ParaFault := []
theorem ext_verified_A20160040930_0 : checkExtParaRefsTo DkLaw.D.A20160040930.law extRefs_A20160040930_0 = expectedExtFaults_A20160040930_0 := by decide +kernel

end DkLaw.C.B20210111605
