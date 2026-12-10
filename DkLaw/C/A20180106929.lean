import DkLaw.Basic
import DkLaw.D.A20230151029
import DkLaw.D.A20240092729
import DkLaw.D.A20240103129
import DkLaw.D.A20260054429

namespace DkLaw.C.A20180106929
open DkLaw

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 15, stk. 6", "A20230151029", "17", 0⟩, ⟨"§ 15, stk. 6", "A20230151029", "20", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240092729", "3", 0⟩, ⟨"§ 23, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 23, stk. 1", "A20240092729", "65", 2⟩, ⟨"§ 23, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 23, stk. 1", "A20240092729", "17", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 15, stk. 7", "A20240103129", "9", 4⟩, ⟨"§ 15, stk. 7", "A20240103129", "9", 7⟩, ⟨"§ 15, stk. 7", "A20240103129", "7", 0⟩, ⟨"§ 18, stk. 1", "A20240103129", "6", 0⟩, ⟨"§ 18, stk. 1", "A20240103129", "12", 0⟩, ⟨"§ 18, stk. 3", "A20240103129", "7", 0⟩, ⟨"§ 19, stk. 1", "A20240103129", "9", 1⟩, ⟨"§ 19, stk. 2", "A20240103129", "9", 3⟩, ⟨"§ 19, stk. 2", "A20240103129", "10", 0⟩, ⟨"§ 20, stk. 3", "A20240103129", "54", 0⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20260054429", "10", 0⟩, ⟨"§ 23, stk. 3", "A20260054429", "11", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.A20180106929
