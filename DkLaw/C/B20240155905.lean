import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250128629
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240155905
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2", "A20230027129", "2", 2⟩, ⟨"§ 2", "A20230027129", "2", 3⟩, ⟨"§ 7, stk. 3", "A20230027129", "13", 1⟩, ⟨"§ 9, stk. 3", "A20230027129", "11", 0⟩, ⟨"§ 10", "A20230027129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20230027129", "12", 4⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20250128629", "37 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "54", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260054429", "71", 0⟩, ⟨"§ 12, stk. 2", "A20260054429", "71", 0⟩, ⟨"§ 12, stk. 2", "A20260054429", "71 b", 0⟩, ⟨"§ 12, stk. 2", "A20260054429", "76", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240155905
