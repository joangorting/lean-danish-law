import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20260089405
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20230027129", "17", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240103129", "23", 1⟩, ⟨"§ 4, stk. 3", "A20240103129", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "61", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "65", 3⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "12 b", 0⟩, ⟨"§ 9, stk. 4", "A20260054429", "73 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20260089405
