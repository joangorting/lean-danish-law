import DkLaw.Basic
import DkLaw.D.A20210143630
import DkLaw.D.A20240014729
import DkLaw.D.A20250105429
import DkLaw.D.A20250129429

namespace DkLaw.C.A20260079429
open DkLaw

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 63 a, stk. 4", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20240014729", "34 a", 3⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 62, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 63 a, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 63 a, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 63 a, stk. 1", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20260079429
