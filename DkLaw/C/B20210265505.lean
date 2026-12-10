import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210265505
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240103129", "30", 0⟩, ⟨"§ 1, stk. 2", "A20240103129", "30", 0⟩, ⟨"§ 2", "A20240103129", "5", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "67", 0⟩, ⟨"§ 1, stk. 2", "A20260054429", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "6 e", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210265505
