import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20150123829
import DkLaw.D.A20250105429
import DkLaw.D.A20250150029
import DkLaw.D.A20260095329

namespace DkLaw.C.A20240015229
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 35, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20150123829_0 : List ExtParaRef := [⟨"§ 31, stk. 3", "A20150123829", "23", 2⟩]
def expectedExtFaults_A20150123829_0 : List ParaFault := []
theorem ext_verified_A20150123829_0 : checkExtParaRefsTo DkLaw.D.A20150123829.law extRefs_A20150123829_0 = expectedExtFaults_A20150123829_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 37, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20250150029", "7 n", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 43, stk. 2", "A20260095329", "9 j", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20240015229
