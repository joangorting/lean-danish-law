import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250033129
import DkLaw.D.A20260054429

namespace DkLaw.C.B20230140005
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2", "A20230027129", "2", 2⟩, ⟨"§ 2", "A20230027129", "2", 3⟩, ⟨"§ 4, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 13, stk. 1", "A20230027129", "2", 2⟩, ⟨"§ 27", "A20230027129", "2", 2⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20250033129", "135", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260054429", "71", 1⟩, ⟨"§ 18, stk. 5", "A20260054429", "71", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71 b", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20230140005
