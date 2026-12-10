import DkLaw.Basic
import DkLaw.D.A20060022529
import DkLaw.D.A20060022629

namespace DkLaw.C.B20080099505
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20060022529", "4 a", 0⟩, ⟨"§ 13, stk. 3", "A20060022529", "4 b", 1⟩, ⟨"Indledning (hjemmel)", "A20060022529", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20060022529", "4 b", 1⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

def extRefs_A20060022629_0 : List ExtParaRef := [⟨"§ 1", "A20060022629", "1", 0⟩, ⟨"§ 1", "A20060022629", "3", 0⟩, ⟨"§ 14, stk. 1", "A20060022629", "3", 1⟩, ⟨"§ 14, stk. 2", "A20060022629", "1", 0⟩, ⟨"§ 14, stk. 2", "A20060022629", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20060022629", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20060022629", "3 a", 0⟩, ⟨"Indledning (hjemmel)", "A20060022629", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20060022629", "7", 1⟩]
def expectedExtFaults_A20060022629_0 : List ParaFault := []
theorem ext_verified_A20060022629_0 : checkExtParaRefsTo DkLaw.D.A20060022629.law extRefs_A20060022629_0 = expectedExtFaults_A20060022629_0 := by decide +kernel

end DkLaw.C.B20080099505
