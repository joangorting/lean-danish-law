import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250105429
import DkLaw.D.A20260097029
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230144805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097029", "33 g", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "33 b", 0⟩, ⟨"§ 3, stk. 2", "A20260097029", "13", 0⟩, ⟨"§ 6, stk. 3", "A20260097029", "33 g", 0⟩, ⟨"§ 7, stk. 3", "A20260097029", "33 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260097029", "33 h", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 1", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230144805
