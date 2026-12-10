import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20260024629
import DkLaw.D.A20260036629
import DkLaw.D.A20260038329
import DkLaw.D.A20260044829
import DkLaw.D.A20260046629
import DkLaw.D.A20260095329

namespace DkLaw.C.B20230182505
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 18, stk. 6", "A20240025429", "32", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20260024629_0 : List ExtParaRef := [⟨"§ 3, stk. 6", "A20260024629", "18", 0⟩]
def expectedExtFaults_A20260024629_0 : List ParaFault := []
theorem ext_verified_A20260024629_0 : checkExtParaRefsTo DkLaw.D.A20260024629.law extRefs_A20260024629_0 = expectedExtFaults_A20260024629_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260036629", "47", 1⟩, ⟨"§ 17, stk. 1", "A20260036629", "48", 1⟩, ⟨"§ 17, stk. 1", "A20260036629", "48", 2⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20260038329", "8 a", 0⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260044829", "9", 0⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

def extRefs_A20260046629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260046629", "2", 0⟩, ⟨"§ 1, stk. 2", "A20260046629", "3", 0⟩, ⟨"§ 4", "A20260046629", "5", 0⟩, ⟨"§ 7, stk. 1", "A20260046629", "6", 1⟩, ⟨"§ 16, stk. 1", "A20260046629", "11", 0⟩]
def expectedExtFaults_A20260046629_0 : List ParaFault := []
theorem ext_verified_A20260046629_0 : checkExtParaRefsTo DkLaw.D.A20260046629.law extRefs_A20260046629_0 = expectedExtFaults_A20260046629_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20260095329", "44 a", 0⟩, ⟨"§ 18, stk. 5", "A20260095329", "44 a", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20230182505
