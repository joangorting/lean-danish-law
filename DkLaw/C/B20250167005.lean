import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20240114929
import DkLaw.D.B20250166905

namespace DkLaw.C.B20250167005
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20170012629", "9", 0⟩, ⟨"§ 4, stk. 4", "A20170012629", "15", 1⟩, ⟨"§ 5", "A20170012629", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20170012629", "32", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240114929", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "10", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_B20250166905_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "B20250166905", "8", 0⟩]
def expectedExtFaults_B20250166905_0 : List ParaFault := []
theorem ext_verified_B20250166905_0 : checkExtParaRefsTo DkLaw.D.B20250166905.law extRefs_B20250166905_0 = expectedExtFaults_B20250166905_0 := by decide +kernel

end DkLaw.C.B20250167005
