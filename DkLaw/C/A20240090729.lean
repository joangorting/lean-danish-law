import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20240015229
import DkLaw.D.A20240046029
import DkLaw.D.A20240124429
import DkLaw.D.A20250105429
import DkLaw.D.A20260068029

namespace DkLaw.C.A20240090729
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20150123829", "4", 0⟩, ⟨"§ 16", "A20150123829", "4", 0⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240015229", "48", 2⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 17 a, stk. 5", "A20240046029", "43", 0⟩, ⟨"§ 17 a, stk. 5", "A20240046029", "49 b", 0⟩, ⟨"§ 28, stk. 5", "A20240046029", "43", 0⟩, ⟨"§ 28, stk. 5", "A20240046029", "49 b", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 17 a, stk. 6", "A20240124429", "8 b", 0⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20260068029", "59 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20240090729
