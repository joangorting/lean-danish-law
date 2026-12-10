import DkLaw.Basic
import DkLaw.D.A20200011529
import DkLaw.D.A20250122829

namespace DkLaw.C.B20170061305
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200011529", "24", 0⟩, ⟨"§ 5, stk. 4", "A20200011529", "1", 0⟩, ⟨"§ 6", "A20200011529", "4", 5⟩, ⟨"§ 6", "A20200011529", "4", 7⟩, ⟨"§ 8, stk. 1", "A20200011529", "29", 0⟩, ⟨"§ 27, stk. 1", "A20200011529", "25", 0⟩, ⟨"§ 27, stk. 2", "A20200011529", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 5⟩, ⟨"Indledning (hjemmel)", "A20200011529", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20200011529", "5 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "24", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "29", 0⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 9", "A20250122829", "11", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20170061305
