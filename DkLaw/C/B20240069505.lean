import DkLaw.Basic
import DkLaw.D.A20180030930
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240069505
open DkLaw

def extRefs_A20180030930_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20180030930", "2", 1⟩]
def expectedExtFaults_A20180030930_0 : List ParaFault := []
theorem ext_verified_A20180030930_0 : checkExtParaRefsTo DkLaw.D.A20180030930.law extRefs_A20180030930_0 = expectedExtFaults_A20180030930_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3", "A20260054429", "5", 0⟩, ⟨"§ 6", "A20260054429", "22", 3⟩, ⟨"§ 14, stk. 7", "A20260054429", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "22", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "87", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240069505
