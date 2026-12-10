import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240103629

namespace DkLaw.C.B20260011405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20240103629", "14", 0⟩, ⟨"§ 22, stk. 2", "A20240103629", "9", 2⟩, ⟨"§ 27, stk. 2", "A20240103629", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "18 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

end DkLaw.C.B20260011405
