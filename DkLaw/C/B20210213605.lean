import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210213605
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240103129", "5", 1⟩, ⟨"§ 3, stk. 1", "A20240103129", "6", 0⟩, ⟨"§ 3, stk. 1", "A20240103129", "12", 0⟩, ⟨"§ 3, stk. 1", "A20240103129", "54", 0⟩, ⟨"§ 4, stk. 5", "A20240103129", "51", 2⟩, ⟨"§ 5, stk. 5", "A20240103129", "51", 2⟩, ⟨"§ 6, stk. 5", "A20240103129", "51", 2⟩, ⟨"§ 7, stk. 5", "A20240103129", "51", 2⟩, ⟨"§ 8, stk. 5", "A20240103129", "51", 2⟩, ⟨"§ 13, stk. 2", "A20240103129", "35 c", 0⟩, ⟨"§ 13, stk. 4", "A20240103129", "6", 0⟩, ⟨"§ 13, stk. 4", "A20240103129", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 c", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 c", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "35 c", 6⟩, ⟨"Indledning (hjemmel)", "A20240103129", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20240103129", "55", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "68", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260054429", "85 a", 2⟩, ⟨"§ 13, stk. 4", "A20260054429", "85 a", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210213605
