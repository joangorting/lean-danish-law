import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240103629
import DkLaw.D.B20230054905

namespace DkLaw.C.B20250014305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20240103629", "19", 0⟩, ⟨"§ 27, stk. 2", "A20240103629", "9", 2⟩, ⟨"§ 33, stk. 2", "A20240103629", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "18 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_B20230054905_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "B20230054905", "7", 0⟩]
def expectedExtFaults_B20230054905_0 : List ParaFault := []
theorem ext_verified_B20230054905_0 : checkExtParaRefsTo DkLaw.D.B20230054905.law extRefs_B20230054905_0 = expectedExtFaults_B20230054905_0 := by decide +kernel

end DkLaw.C.B20250014305
