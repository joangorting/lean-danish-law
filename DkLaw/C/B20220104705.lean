import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20220104705
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230027129", "2", 5⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260054429", "28 b", 0⟩, ⟨"§ 2, stk. 1", "A20260054429", "46", 0⟩, ⟨"§ 2, stk. 1", "A20260054429", "84", 8⟩, ⟨"§ 2, stk. 1", "A20260054429", "84 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "28 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20220104705
