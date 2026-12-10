import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260089305
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 7, stk. 6", "A20240103129", "23", 1⟩, ⟨"§ 7, stk. 6", "A20240103129", "22", 3⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260054429", "23", 1⟩, ⟨"§ 20, stk. 2", "A20260054429", "84", 1⟩, ⟨"§ 20, stk. 3", "A20260054429", "85 d", 1⟩, ⟨"§ 21", "A20260054429", "89", 0⟩, ⟨"§ 22", "A20260054429", "84", 10⟩, ⟨"§ 23, stk. 1", "A20260054429", "87", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "67", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260089305
