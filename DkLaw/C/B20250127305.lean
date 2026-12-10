import DkLaw.Basic
import DkLaw.D.A20170012629
import DkLaw.D.A20170074629
import DkLaw.D.A20240114929

namespace DkLaw.C.B20250127305
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 2", "A20170012629", "2", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

def extRefs_A20170074629_0 : List ExtParaRef := [⟨"§ 6", "A20170074629", "2", 0⟩]
def expectedExtFaults_A20170074629_0 : List ParaFault := []
theorem ext_verified_A20170074629_0 : checkExtParaRefsTo DkLaw.D.A20170074629.law extRefs_A20170074629_0 = expectedExtFaults_A20170074629_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1", "A20240114929", "10 a", 1⟩, ⟨"§ 2", "A20240114929", "10", 2⟩, ⟨"§ 3, stk. 1", "A20240114929", "10 a", 1⟩, ⟨"§ 3, stk. 3", "A20240114929", "10", 0⟩, ⟨"§ 5, stk. 1", "A20240114929", "10 a", 1⟩, ⟨"§ 5, stk. 3", "A20240114929", "10", 0⟩, ⟨"§ 6", "A20240114929", "10 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "10 a", 3⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

end DkLaw.C.B20250127305
