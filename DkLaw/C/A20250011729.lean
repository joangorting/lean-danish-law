import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.A20140045929
import DkLaw.D.A20240020929
import DkLaw.D.A20250105429
import DkLaw.D.A20260080829
import DkLaw.D.A20260097629

namespace DkLaw.C.A20250011729
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 18 e, stk. 3", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 13, stk. 18", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 13, stk. 12", "A20240020929", "46", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20250105429", "3", 1⟩, ⟨"§ 13, stk. 8", "A20250105429", "3", 1⟩, ⟨"§ 13, stk. 9", "A20250105429", "3", 1⟩, ⟨"§ 18, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260080829", "47", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260097629", "2 a", 0⟩, ⟨"§ 13, stk. 16", "A20260097629", "15", 1⟩, ⟨"§ 14, stk. 5", "A20260097629", "28", 0⟩, ⟨"§ 19, stk. 1", "A20260097629", "28", 0⟩, ⟨"§ 19, stk. 2", "A20260097629", "28", 0⟩, ⟨"§ 19, stk. 3", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20250011729
