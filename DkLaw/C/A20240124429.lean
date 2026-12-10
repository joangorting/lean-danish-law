import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20240020929
import DkLaw.D.A20240046029
import DkLaw.D.A20240090729
import DkLaw.D.A20240116229
import DkLaw.D.A20240124329
import DkLaw.D.A20250105429
import DkLaw.D.A20260097629

namespace DkLaw.C.A20240124429
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 9, stk. 8", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240020929", "46", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "73", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20240046029 § 73", "repealed_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20240090729", "2", 0⟩, ⟨"§ 4 a, stk. 3", "A20240090729", "3", 6⟩, ⟨"§ 8 a, stk. 2", "A20240090729", "7", 0⟩, ⟨"§ 8 a, stk. 2", "A20240090729", "3", 5⟩, ⟨"§ 8 a, stk. 2", "A20240090729", "10", 0⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240116229", "63", 2⟩, ⟨"§ 2, stk. 2", "A20240116229", "95", 1⟩, ⟨"§ 2, stk. 2", "A20240116229", "94", 0⟩, ⟨"§ 2, stk. 3", "A20240116229", "95", 1⟩, ⟨"§ 2, stk. 3", "A20240116229", "95", 2⟩, ⟨"§ 2 a, stk. 2", "A20240116229", "12", 1⟩, ⟨"§ 2 a, stk. 2", "A20240116229", "94", 0⟩, ⟨"§ 2 a, stk. 3", "A20240116229", "95", 1⟩, ⟨"§ 3, stk. 1", "A20240116229", "94", 0⟩, ⟨"§ 3, stk. 1", "A20240116229", "95", 1⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 8 a, stk. 2", "A20240124329", "14 b", 2⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 9, stk. 6", "A20260097629", "15", 1⟩, ⟨"§ 9, stk. 10", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20240124429
