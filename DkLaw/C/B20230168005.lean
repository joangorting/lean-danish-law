import DkLaw.Basic
import DkLaw.D.A20240033529
import DkLaw.D.A20250105429
import DkLaw.D.A20260020629
import DkLaw.D.A20260068029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230168005
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20240033529", "45", 0⟩, ⟨"§ 17, stk. 2", "A20240033529", "16", 0⟩, ⟨"§ 17, stk. 2", "A20240033529", "47", 3⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 25, stk. 3", "A20260020629", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20260020629", "2", 5⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20260068029", "59 a", 5⟩, ⟨"§ 36, stk. 1", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20260097629", "2 a", 0⟩, ⟨"§ 23, stk. 2", "A20260097629", "15", 0⟩, ⟨"§ 26, stk. 1", "A20260097629", "17 s", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "2 c", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230168005
