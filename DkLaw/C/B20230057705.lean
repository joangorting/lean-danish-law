import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230027129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20230057705
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 22, stk. 5", "A20140045929", "5", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2", "A20230027129", "2", 2⟩, ⟨"§ 2", "A20230027129", "2", 3⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "10", 0⟩, ⟨"§ 2", "A20250128629", "9", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "37 a", 1⟩, ⟨"§ 4, stk. 1", "A20250128629", "37 a", 7⟩, ⟨"§ 4, stk. 2", "A20250128629", "10", 0⟩, ⟨"§ 5", "A20250128629", "30 a", 2⟩, ⟨"§ 5", "A20250128629", "44", 1⟩, ⟨"§ 6, stk. 1", "A20250128629", "37 a", 7⟩, ⟨"§ 7, stk. 4", "A20250128629", "37 a", 7⟩, ⟨"§ 8, stk. 3", "A20250128629", "14", 1⟩, ⟨"§ 8, stk. 5", "A20250128629", "37 a", 7⟩, ⟨"§ 9, stk. 6", "A20250128629", "30 a", 2⟩, ⟨"§ 9, stk. 6", "A20250128629", "44", 1⟩, ⟨"§ 11, stk. 3", "A20250128629", "30 a", 2⟩, ⟨"§ 11, stk. 3", "A20250128629", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "37 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "41 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20230057705
