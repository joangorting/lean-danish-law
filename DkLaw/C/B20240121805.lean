import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240121805
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2", "A20230027129", "2", 2⟩, ⟨"§ 2", "A20230027129", "4", 3⟩, ⟨"§ 4, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 14, stk. 1", "A20230027129", "2", 2⟩, ⟨"§ 28", "A20230027129", "2", 2⟩, ⟨"§ 28", "A20230027129", "13", 0⟩, ⟨"§ 28", "A20230027129", "17", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20250033129", "135", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 27, stk. 2", "A20260040229", "99", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "5", 0⟩, ⟨"§ 2", "A20260054429", "71 a", 0⟩, ⟨"§ 3, stk. 1", "A20260054429", "71", 1⟩, ⟨"§ 13, stk. 1", "A20260054429", "71 a", 0⟩, ⟨"§ 20, stk. 5", "A20260054429", "71", 1⟩, ⟨"§ 36", "A20260054429", "71 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71", 4⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260054429", "71 b", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240121805
